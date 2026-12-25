import PyLean.ThreadingPrims.ShapeReach

/-!
Proofs of `CondNotifyExact`, `CondWakeup`, and `EventWakeup` (`threading.py:331-440, 625-666`).
Every atomic step either acts through `WCore` (waiter-safe lock/deque/event updates),
acquires/releases thread `t`'s own waiter lock, removes `t`'s waiter entry after a failed
`tryW`, or appends a fresh locked waiter via `waitBegin`.
-/

namespace PyLean.ThreadingPrims

/-- Condition whose `_waiters` deque may hold the waiter lock owned by this thread. -/
def ownCond : Ctl → Option Nat
  | .park _ (.wBlocked c _ :: _) => some c
  | .park _ (.wTried c _ :: _) => some c
  | .park _ (.wRestored c _ _ _ :: _) => some c
  | _ => none

/-- Full waiter-lock ownership invariant over every reachable world. -/
structure WaiterInv (nL nC nS nE nB : Nat) (w : World) : Prop where
  shape : ShapeInv nL nC nS nE nB w
  nodup : ∀ c, (w.cond c).waiters.Nodup
  locked : ∀ c, ∀ wl ∈ (w.cond c).waiters, (w.lock wl).locked = true
  owned : ∀ c, ∀ wl ∈ (w.cond c).waiters,
    ∃ t < w.ths.length, ownWl (w.th t).ctl = some wl ∧ ownCond (w.th t).ctl = some c
  blockedIff : ∀ t < w.ths.length, ∀ c wl k,
    (w.th t).ctl = .park (.acq wl) (.wBlocked c wl :: k) →
      ((w.lock wl).locked = true ↔ wl ∈ (w.cond c).waiters)
  restoredTrue : ∀ t < w.ths.length, ∀ c wl pend k l,
    (w.th t).ctl = .park (.acq l) (.wRestored c wl true pend :: k) →
      wl ∉ (w.cond c).waiters
  evClear : ∀ e < nE, (w.ev e).flag = true → (w.cond (nC + nS + e)).waiters = []

theorem waiter_bounds {nL nC nS nE nB : Nat} {w : World} (hW : WaiterInv nL nC nS nE nB w)
    {c wl : Nat} (hw : wl ∈ (w.cond c).waiters) :
    initLocksOf nL nS nE nB ≤ wl ∧ wl < w.locks.length := by
  rcases hW.owned c wl hw with ⟨t, ht, ho, _⟩
  exact ownWl_bounds (hW.shape.validTh t ht).1 ho

theorem waiter_cond_uniq {nL nC nS nE nB : Nat} {w : World} (hW : WaiterInv nL nC nS nE nB w)
    {c1 c2 wl : Nat} (h1 : wl ∈ (w.cond c1).waiters) (h2 : wl ∈ (w.cond c2).waiters) :
    c1 = c2 := by
  rcases hW.owned c1 wl h1 with ⟨t1, ht1, ho1, hc1⟩
  rcases hW.owned c2 wl h2 with ⟨t2, ht2, ho2, hc2⟩
  have he : t1 = t2 := hW.shape.ownUniq t1 ht1 t2 ht2 wl ho1 ho2
  subst he; rw [hc1] at hc2; exact Option.some.inj hc2

theorem waiter_cond_lt {nL nC nS nE nB : Nat} {w : World} (hW : WaiterInv nL nC nS nE nB w)
    {c wl : Nat} (hw : wl ∈ (w.cond c).waiters) : c < w.conds.length := by
  rcases hW.owned c wl hw with ⟨t, ht, _, hc⟩
  have hv := (hW.shape.validTh t ht).1
  have hcl := hW.shape.layout.condsLen
  unfold ValidCtl at hv; split at hv <;> simp_all [ownCond] <;> omega

theorem waiter_not_in_of_owner {nL nC nS nE nB t c wl : Nat} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (ht : t < w.ths.length)
    (ho : ownWl (w.th t).ctl = some wl) (hc : wl ∉ (w.cond c).waiters)
    (hoc : ownCond (w.th t).ctl = some c) :
    ∀ c', wl ∉ (w.cond c').waiters := fun c' hm => by
  rcases hW.owned c' wl hm with ⟨u, hu, hou, hcu⟩
  have he : u = t := hW.shape.ownUniq u hu t ht wl hou ho
  subst he; rw [hoc] at hcu; cases hcu; exact hc hm

theorem waiterInv_setCur {nL nC nS nE nB t : Nat} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) : WaiterInv nL nC nS nE nB { w with cur := t } :=
  ⟨shapeInv_setCur hW.shape, hW.nodup, hW.locked, hW.owned, hW.blockedIff, hW.restoredTrue, hW.evClear⟩

theorem waiterInv_setTh_next {nL nC nS nE nB t : Nat} {w : World} {op : Op} {rest : List Op}
    (ht : t < w.ths.length) (hr : (w.th t).rest = op :: rest)
    (hW : WaiterInv nL nC nS nE nB w) :
    WaiterInv nL nC nS nE nB (setTh t { w.th t with rest, op } w) := by
  let w1 := setTh t { w.th t with rest, op } w
  have hth_eq : ∀ u, (w1.th u).ctl = (w.th u).ctl := fun u => by
    unfold w1 World.th setTh
    by_cases h : u = t
    · subst h; rw [set_getD_eq _ _ _ ht]
    · rw [getD_set_ne _ _ _ _ (Ne.symm h)]
  have hlen : w1.ths.length = w.ths.length := by simp [w1, setTh]
  refine ⟨shapeInv_setTh_start ht hr hW.shape, hW.nodup, hW.locked, ?_, ?_, ?_, hW.evClear⟩
  · intro c wl hw
    rcases hW.owned c wl hw with ⟨u, hu, ho, hc⟩
    exact ⟨u, by rw [hlen]; exact hu, by rw [hth_eq u]; exact ho, by rw [hth_eq u]; exact hc⟩
  · intro u hu c wl k hpc
    rw [hth_eq u] at hpc; exact hW.blockedIff u (by rw [← hlen]; exact hu) c wl k hpc
  · intro u hu c wl pend k l hpc
    rw [hth_eq u] at hpc; exact hW.restoredTrue u (by rw [← hlen]; exact hu) c wl pend k l hpc

/-! ### `WCore`: waiter-safe state transition without changing threads -/

def WCore (nL nC nS nE nB : Nat) (w w' : World) : Prop :=
  PreservesBase w w' ∧
  (∀ c, (w'.cond c).waiters.Nodup) ∧
  (∀ c, ∀ wl ∈ (w'.cond c).waiters, (w'.lock wl).locked = true) ∧
  (∀ c, ∀ wl ∈ (w'.cond c).waiters, wl ∈ (w.cond c).waiters) ∧
  (∀ l, initLocksOf nL nS nE nB ≤ l → l < w.locks.length →
    (w'.lock l).locked = (w.lock l).locked ∨
    ∃ c, (w.lock l).locked = true ∧ l ∈ (w.cond c).waiters ∧ l ∉ (w'.cond c).waiters ∧ (w'.lock l).locked = false) ∧
  (∀ c, ∀ wl ∈ (w.cond c).waiters, wl ∉ (w'.cond c).waiters → (w'.lock wl).locked = false) ∧
  (∀ e < nE, (w'.ev e).flag = true → (w'.cond (nC + nS + e)).waiters = [])

/-- `WCore` preserves `WaiterInv` directly (no thread stack changes). -/
theorem waiterInv_wcore {nL nC nS nE nB : Nat} {w w' : World}
    (hW : WaiterInv nL nC nS nE nB w) (hC : WCore nL nC nS nE nB w w') :
    WaiterInv nL nC nS nE nB w' := by
  have ⟨hpb, hnd, hlk, hsub, hchg, hrem, hev⟩ := hC
  have hth_eq : ∀ u, w'.th u = w.th u := fun u => by unfold World.th; rw [hpb.thsEq]
  refine ⟨⟨hpb.layout hW.shape.layout,
      fun u hu => by
        rw [hpb.thsEq] at hu; rw [hth_eq u]
        exact ⟨(hW.shape.validTh u hu).1.mono_locks hpb.locksLe hpb.condLock hW.shape.layout,
          (hW.shape.validTh u hu).2⟩,
      fun t1 ht1 t2 ht2 wl h1 h2 => by
        rw [hpb.thsEq] at ht1 ht2; rw [hth_eq t1] at h1; rw [hth_eq t2] at h2
        exact hW.shape.ownUniq t1 ht1 t2 ht2 wl h1 h2⟩,
    hnd, hlk, ?_, ?_, ?_, hev⟩
  · intro c wl hw
    rcases hW.owned c wl (hsub c wl hw) with ⟨u, hu, ho, hc⟩
    exact ⟨u, by rw [hpb.thsEq]; exact hu, by rw [hth_eq u]; exact ho, by rw [hth_eq u]; exact hc⟩
  · intro u hu c wl k hpc; rw [hpb.thsEq] at hu; rw [hth_eq u] at hpc
    have hiff := hW.blockedIff u hu c wl k hpc
    have hbd := ownWl_bounds (hW.shape.validTh u hu).1 (by rw [hpc]; rfl)
    refine ⟨fun hT => ?_, fun hm => hlk c wl hm⟩
    rcases hchg wl hbd.1 hbd.2 with he | ⟨_, _, _, _, hF⟩
    · have hTw : (w.lock wl).locked = true := by rw [← he]; exact hT
      have hmw := hiff.mp hTw
      by_cases hmw' : wl ∈ (w'.cond c).waiters
      · exact hmw'
      · have hF := hrem c wl hmw hmw'; rw [hT] at hF; cases hF
    · rw [hT] at hF; cases hF
  · intro u hu c wl pend k l hpc; rw [hpb.thsEq] at hu; rw [hth_eq u] at hpc
    exact fun hm => hW.restoredTrue u hu c wl pend k l hpc (hsub c wl hm)

theorem wcore_refl {nL nC nS nE nB : Nat} {w : World} (hW : WaiterInv nL nC nS nE nB w) :
    WCore nL nC nS nE nB w w :=
  ⟨PreservesBase.pre.refl w, hW.nodup, hW.locked, fun _ _ h => h,
   fun _ _ _ => Or.inl rfl, fun _ _ h1 h2 => absurd h1 h2, hW.evClear⟩

theorem wcore_setCur {nL nC nS nE nB t : Nat} {w : World} (hW : WaiterInv nL nC nS nE nB w) :
    WCore nL nC nS nE nB w { w with cur := t } :=
  ⟨⟨rfl, fun _ _ => rfl, rfl, fun _ _ => rfl, rfl, fun _ _ => rfl, rfl, fun _ _ => rfl, Nat.le_refl _, rfl⟩,
   hW.nodup, hW.locked, fun _ _ h => h, fun _ _ _ => Or.inl rfl, fun _ _ h1 h2 => absurd h1 h2, hW.evClear⟩

theorem wcore_trans {nL nC nS nE nB : Nat} {w w1 w2 : World}
    (hW : WaiterInv nL nC nS nE nB w)
    (h1 : WCore nL nC nS nE nB w w1) (h2 : WCore nL nC nS nE nB w1 w2) :
    WCore nL nC nS nE nB w w2 := by
  rcases h1 with ⟨pb1, _, _, sub1, chg1, rem1, _⟩
  rcases h2 with ⟨pb2, nd2, lk2, sub2, chg2, rem2, ev2⟩
  refine ⟨PreservesBase.pre.trans pb1 pb2, nd2, lk2,
    fun c wl hm => sub1 c wl (sub2 c wl hm), ?_, ?_, ev2⟩
  · intro l hge hlt
    have hlt1 : l < w1.locks.length := Nat.lt_of_lt_of_le hlt pb1.locksLe
    rcases chg1 l hge hlt with e1 | ⟨c, hT, hm, hnm, hF⟩
    · rcases chg2 l hge hlt1 with e2 | ⟨c, hT, hm, hnm, hF⟩
      · exact Or.inl (e2.trans e1)
      · exact Or.inr ⟨c, by rw [← e1]; exact hT, sub1 c l hm, hnm, hF⟩
    · rcases chg2 l hge hlt1 with e2 | ⟨_, hT', _, _, _⟩
      · exact Or.inr ⟨c, hT, hm, fun hh => hnm (sub2 c l hh), e2.trans hF⟩
      · rw [hF] at hT'; cases hT'
  · intro c wl hm hnm
    by_cases hmid : wl ∈ (w1.cond c).waiters
    · exact rem2 c wl hmid hnm
    · have hF1 := rem1 c wl hm hmid
      have hbd := waiter_bounds hW hm
      have hlt1 : wl < w1.locks.length := Nat.lt_of_lt_of_le hbd.2 pb1.locksLe
      rcases chg2 wl hbd.1 hlt1 with e2 | ⟨_, hT', _, _, _⟩
      · exact e2.trans hF1
      · rw [hF1] at hT'; cases hT'

theorem wcore_low_lock {nL nC nS nE nB l : Nat} {x : LockSt} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hl : l < initLocksOf nL nS nE nB) :
    WCore nL nC nS nE nB w (setL l x w).1 := by
  have hlk_eq : ∀ l', initLocksOf nL nS nE nB ≤ l' → ((setL l x w).1.lock l').locked = (w.lock l').locked := fun l' hge => by
    show ((w.locks.set l x).getD l' default).locked = (w.locks.getD l' default).locked
    rw [getD_set_ne _ _ _ _ (by omega)]
  exact ⟨(pbase_setL l x).run w, hW.nodup,
    fun c wl hw => by rw [hlk_eq wl (waiter_bounds hW hw).1]; exact hW.locked c wl hw,
    fun _ _ h => h, fun l' hge _ => Or.inl (hlk_eq l' hge),
    fun _ _ h1 h2 => absurd h1 h2, hW.evClear⟩

theorem wcore_lockTry_low {nL nC nS nE nB l : Nat} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hl : l < initLocksOf nL nS nE nB) :
    WCore nL nC nS nE nB w (lockTry l w).1 := by
  cases h : (w.lock l).locked
  · rw [lockTry_of_unlocked h]; exact wcore_low_lock hW hl
  · rw [lockTry_of_locked h]; exact wcore_refl hW

theorem wcore_lockRelease_low {nL nC nS nE nB l : Nat} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hl : l < initLocksOf nL nS nE nB) :
    WCore nL nC nS nE nB w (lockRelease l w).1 := by
  unfold lockRelease; rw [m_bind_run, getL_run]; dsimp only
  cases (w.lock l).locked
  · exact wcore_refl hW
  · exact wcore_low_lock hW hl

theorem wcore_isOwned {nL nC nS nE nB c : Nat} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hc : c < w.conds.length) :
    WCore nL nC nS nE nB w (isOwned c w).1 := by
  have hl := hW.shape.layout.cond_lock_lt hc
  have hlt := Nat.lt_of_lt_of_le hl hW.shape.layout.locksGe
  cases h : (w.lock (w.cond c).lock).locked
  · rw [isOwned_of_unlocked h hlt]; exact wcore_low_lock hW hl
  · rw [isOwned_of_locked h]; exact wcore_refl hW

theorem wcore_notify {nL nC nS nE nB c : Nat} {n : Int} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hc : c < w.conds.length) :
    WCore nL nC nS nE nB w (notify c n w).1 ∧
    ((w.lock (w.cond c).lock).locked = true →
      ((notify c n w).1.cond c).waiters = (w.cond c).waiters.drop (min n.toNat (w.cond c).waiters.length)) := by
  have hl := hW.shape.layout.cond_lock_lt hc
  have hlt := Nat.lt_of_lt_of_le hl hW.shape.layout.locksGe
  cases hlk : (w.lock (w.cond c).lock).locked
  · refine ⟨?_, fun hT => by cases hT⟩
    unfold notify; rw [m_bind_run, isOwned_of_unlocked hlk hlt]
    dsimp only [Bool.not_false, ↓reduceIte, m_bind_run, m_throw_run]
    exact wcore_low_lock hW hl
  · have hnd := hW.nodup c
    have hwl : ∀ wl ∈ (w.cond c).waiters, initLocksOf nL nS nE nB ≤ wl ∧ wl < w.locks.length ∧ (w.lock wl).locked = true :=
      fun wl hw => ⟨(waiter_bounds hW hw).1, (waiter_bounds hW hw).2, hW.locked c wl hw⟩
    obtain ⟨w', hr', hc', hl', hlk', hlu', hs', he', hb', ht', _, _⟩ :=
      notifyLoop_exact (w.cond c).waiters.length n w (initLocksOf nL nS nE nB) hc hnd hwl (Nat.le_refl _)
    have hrun : notify c n w = (w', .ok ()) := by
      unfold notify; rw [m_bind_run, isOwned_of_locked hlk]
      simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, m_bind_run, getC_run]
      exact hr'
    have hwc_eq : ∀ c', (w'.cond c').waiters = if c' = c then (w.cond c).waiters.drop (min n.toNat (w.cond c).waiters.length) else (w.cond c').waiters := fun c' => by
      unfold World.cond; rw [hc']
      by_cases he : c' = c
      · subst he; simp only [↓reduceIte]; rw [set_getD_eq _ _ _ hc]; rfl
      · simp only [he, ↓reduceIte]; rw [getD_set_ne _ _ _ _ (Ne.symm he)]
    have hsub : ∀ c', ∀ wl ∈ (w'.cond c').waiters, wl ∈ (w.cond c').waiters := fun c' wl hw => by
      rw [hwc_eq c'] at hw
      by_cases he : c' = c
      · subst he; simp only [↓reduceIte] at hw; exact List.mem_of_mem_drop hw
      · simp only [he, ↓reduceIte] at hw; exact hw
    have hnodup_drop : ∀ (l : List Nat) (k : Nat), l.Nodup → (l.drop k).Nodup := fun l k h => by
      have := List.take_append_drop k l; rw [← this] at h; exact (List.nodup_append.mp h).2.1
    have hdisj : ∀ (l : List Nat) (k : Nat) (x : Nat), l.Nodup → x ∈ l.take k → x ∉ l.drop k := fun l k x h ht' hd => by
      have := List.take_append_drop k l; rw [← this] at h; exact (List.nodup_append.mp h).2.2 x ht' x hd rfl
    have hnot_take : ∀ {c' wl}, wl ∈ (w'.cond c').waiters → wl ∉ (w.cond c).waiters.take (min n.toNat (w.cond c).waiters.length) := by
      intro c' wl hw htk
      have hmc := List.mem_of_mem_take htk
      have hmw := hsub c' wl hw
      have heq := waiter_cond_uniq hW hmw hmc
      subst heq; rw [hwc_eq c'] at hw; simp only [↓reduceIte] at hw
      exact hdisj _ _ _ hnd htk hw
    have hpb : PreservesBase w w' :=
      { condsLen := by rw [hc']; simp
        condLock := fun c' _ => by
          unfold World.cond; rw [hc', getD_set']; split
          · rename_i hh; rw [← hh.1]; rfl
          · rfl
        semsLen := by rw [hs']
        semCond := fun s _ => by unfold World.sem; rw [hs']
        evsLen := by rw [he']
        evCond := fun e _ => by unfold World.ev; rw [he']
        barsLen := by rw [hb']
        barCond := fun b _ => by unfold World.bar; rw [hb']
        locksLe := Nat.le_of_eq hl'.symm
        thsEq := ht' }
    rw [hrun]
    refine ⟨⟨hpb,
      fun c' => by rw [hwc_eq c']; split; exact hnodup_drop _ _ hnd; exact hW.nodup c',
      fun c' wl hw => by rw [hlk' wl]; simp only [hnot_take hw, ↓reduceIte]; exact hW.locked c' wl (hsub c' wl hw),
      hsub,
      fun l _ _ => by
        rw [hlk' l]
        by_cases htk : l ∈ (w.cond c).waiters.take (min n.toNat (w.cond c).waiters.length)
        · simp only [htk, ↓reduceIte]
          have hm := List.mem_of_mem_take htk
          exact Or.inr ⟨c, hW.locked c l hm, hm, (by rw [hwc_eq c]; simp only [↓reduceIte]; exact hdisj (w.cond c).waiters (min n.toNat (w.cond c).waiters.length) l hnd htk), trivial⟩
        · simp only [htk, ↓reduceIte]; exact Or.inl trivial,
      fun c' wl hm hnm => by
        by_cases he : c' = c
        · subst he; rw [hwc_eq c'] at hnm; simp only [↓reduceIte] at hnm
          have htk : wl ∈ (w.cond c').waiters.take (min n.toNat (w.cond c').waiters.length) := by
            have := List.take_append_drop (min n.toNat (w.cond c').waiters.length) (w.cond c').waiters
            rw [← this] at hm; rcases List.mem_append.mp hm with h1 | h2
            · exact h1
            · exact absurd h2 hnm
          rw [hlk' wl]; simp [htk]
        · rw [hwc_eq c'] at hnm; simp only [he, ↓reduceIte] at hnm; exact absurd hm hnm,
      fun e he hf => by
        have hfe : (w.ev e).flag = true := by
          unfold World.ev at hf ⊢; rw [he'] at hf; exact hf
        have hnil := hW.evClear e he hfe
        rw [hwc_eq (nC + nS + e)]; split
        · rename_i heq; rw [← heq, hnil]; simp
        · exact hnil⟩,
      fun _ => by rw [hwc_eq c]; simp⟩

theorem wcore_notifyAll {nL nC nS nE nB c : Nat} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hc : c < w.conds.length) :
    WCore nL nC nS nE nB w (notifyAll c w).1 ∧
    ((w.lock (w.cond c).lock).locked = true → ((notifyAll c w).1.cond c).waiters = []) := by
  unfold notifyAll; rw [m_bind_run, getC_run]; dsimp only
  have ⟨hwc, hdrop⟩ := wcore_notify hW hc (n := (w.cond c).waiters.length)
  exact ⟨hwc, fun hT => by rw [hdrop hT]; simp⟩

theorem wcore_setS {nL nC nS nE nB s : Nat} {x : SemSt} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (h : x.cond = (w.sem s).cond) :
    WCore nL nC nS nE nB w (setS s x w).1 :=
  ⟨pbase_setS_at w s x h, hW.nodup, hW.locked, fun _ _ hm => hm,
   fun _ _ _ => Or.inl rfl, fun _ _ h1 h2 => absurd h1 h2, hW.evClear⟩

theorem wcore_setB {nL nC nS nE nB b : Nat} {x : BarSt} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (h : x.cond = (w.bar b).cond) :
    WCore nL nC nS nE nB w (setB b x w).1 :=
  ⟨pbase_setB_at w b x h, hW.nodup, hW.locked, fun _ _ hm => hm,
   fun _ _ _ => Or.inl rfl, fun _ _ h1 h2 => absurd h1 h2, hW.evClear⟩

theorem wcore_evClearBody {nL nC nS nE nB e : Nat} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) :
    WCore nL nC nS nE nB w (evClearBody e w).1 := by
  unfold evClearBody; rw [m_bind_run, getE_run]; dsimp only; rw [m_bind_run, setE_run]
  refine ⟨pbase_setE_at w e _ rfl, hW.nodup, hW.locked, fun _ _ hm => hm,
    fun _ _ _ => Or.inl rfl, fun _ _ h1 h2 => absurd h1 h2, fun e' he' hf => ?_⟩
  apply hW.evClear e' he'
  unfold World.ev at hf ⊢; simp only [setE, modify', getD_set'] at hf
  by_cases hee : e = e'
  · subst hee
    have he_lt : e < w.evs.length := by rw [hW.shape.layout.evsLen]; exact he'
    rw [m_pure_run] at hf; dsimp only at hf
    rw [set_getD_eq _ _ _ he_lt] at hf; cases hf
  · simp [hee] at hf; exact hf

theorem wcore_evSetBody {nL nC nS nE nB e : Nat} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (he : e < nE)
    (hlk : (w.lock (nL + nS + e)).locked = true) :
    WCore nL nC nS nE nB w (evSetBody e w).1 := by
  have hec := hW.shape.layout.evCond e he
  let c := nC + nS + e
  have hc_lt : c < w.conds.length := by rw [hW.shape.layout.condsLen]; omega
  let w1 : World := (setE e { w.ev e with flag := true } w).1
  have hlk1 : (w1.lock (w1.cond c).lock).locked = true := by
    show (w.lock (w.cond c).lock).locked = true; rw [hec.2]; exact hlk
  have hwl : ∀ wl ∈ (w1.cond c).waiters,
      initLocksOf nL nS nE nB ≤ wl ∧ wl < w1.locks.length ∧ (w1.lock wl).locked = true :=
    fun wl hw => ⟨(waiter_bounds hW hw).1, (waiter_bounds hW hw).2, hW.locked c wl hw⟩
  obtain ⟨w', hr', hc', hl', hlk', _, hs', hevs', hb', ht', _, _⟩ :=
    notifyLoop_exact (w1.cond c).waiters.length (w1.cond c).waiters.length w1 (initLocksOf nL nS nE nB)
      hc_lt (hW.nodup c) hwl (Nat.le_refl _)
  have hw1_locks : w1.locks.length = w.locks.length := rfl
  have hw1_conds : w1.conds = w.conds := rfl
  have hw1_sems : w1.sems = w.sems := rfl
  have hw1_bars : w1.bars = w.bars := rfl
  have hw1_ths : w1.ths = w.ths := rfl
  have hrun : evSetBody e w = (w', .ok (.ret (.ok .none))) := by
    unfold evSetBody; rw [m_bind_run, getE_run]; dsimp only
    rw [m_bind_run, setE_run]; dsimp only
    change (do notifyAll (w.ev e).cond; pure (Res.ret (.ok .none)) : M Res) w1 = _
    rw [hec.1]; unfold notifyAll; rw [m_bind_run, m_bind_run, getC_run]; dsimp only
    unfold notify; rw [m_bind_run, isOwned_of_locked hlk1]
    simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, m_bind_run, getC_run]
    rw [hr']; rfl
  rw [hrun]
  have hwc_eq : ∀ c', (w'.cond c').waiters = if c' = c then [] else (w.cond c').waiters := fun c' => by
    unfold World.cond; rw [hc']
    by_cases hcc : c' = c
    · subst hcc; simp only [↓reduceIte]; rw [hw1_conds, set_getD_eq _ _ _ (by rw [← hw1_conds]; exact hc_lt)]; simp
    · simp only [hcc, ↓reduceIte]; rw [getD_set_ne _ _ _ _ (Ne.symm hcc)]; rfl
  have hpb : PreservesBase w w' :=
    { PreservesBase.pre.refl w with
      condsLen := by rw [hc']; simp [hw1_conds]
      condLock := fun c' _ => by
        unfold World.cond; rw [hc', hw1_conds, getD_set']; split
        · rename_i hh; rw [← hh.1]; rfl
        · rfl
      semsLen := by rw [hs', hw1_sems]
      semCond := fun s _ => by unfold World.sem; rw [hs', hw1_sems]
      evsLen := by rw [hevs']; simp [w1, setE, modify']
      evCond := fun e' _ => by
        unfold World.ev; rw [hevs']
        change ((w.evs.set e { w.ev e with flag := true }).getD e' default).cond = _
        rw [getD_set']; split
        · rename_i hh; rw [← hh.1]; rfl
        · rfl
      barsLen := by rw [hb', hw1_bars]
      barCond := fun b _ => by unfold World.bar; rw [hb', hw1_bars]
      locksLe := Nat.le_of_eq (hw1_locks.symm.trans hl'.symm)
      thsEq := ht'.trans hw1_ths }
  have hlk_w : ∀ l, (w'.lock l).locked = if l ∈ (w.cond c).waiters then false else (w.lock l).locked := fun l => by
    have htk_eq : (w1.cond c).waiters.take (min (↑(w1.cond c).waiters.length : Int).toNat (w1.cond c).waiters.length) = (w.cond c).waiters := by
      simp [w1, World.cond, setE, modify']
    rw [hlk' l, htk_eq]; rfl
  refine ⟨hpb,
    fun c' => by rw [hwc_eq c']; split; exact List.nodup_nil; exact hW.nodup c',
    fun c' wl hw => by
      rw [hwc_eq c'] at hw; split at hw
      · cases hw
      · rename_i hne
        have hnt : wl ∉ (w.cond c).waiters := fun hm => hne (waiter_cond_uniq hW hw hm)
        rw [hlk_w wl]; simp only [hnt, ↓reduceIte]; exact hW.locked c' wl hw,
    fun c' wl hw => by rw [hwc_eq c'] at hw; split at hw; cases hw; exact hw,
    fun l _ _ => by
      rw [hlk_w l]
      by_cases hm : l ∈ (w.cond c).waiters
      · simp only [hm, ↓reduceIte]
        exact Or.inr ⟨c, hW.locked c l hm, hm, (by rw [hwc_eq c]; simp), trivial⟩
      · simp only [hm, ↓reduceIte]; exact Or.inl trivial,
    fun c' wl hm hnm => by
      by_cases hcc : c' = c
      · subst hcc; rw [hlk_w wl]; simp only [hm, ↓reduceIte]
      · rw [hwc_eq c'] at hnm; simp only [hcc, ↓reduceIte] at hnm; exact absurd hm hnm,
    fun e' he' hf => by
      by_cases hee : e' = e
      · subst hee; rw [hwc_eq (nC + nS + e')]; simp [c]
      · have hfe : (w.ev e').flag = true := by
          unfold World.ev at hf ⊢; rw [hevs'] at hf
          change ((w.evs.set e { w.ev e with flag := true }).getD e' default).flag = true at hf
          rw [getD_set_ne _ _ _ _ (Ne.symm hee)] at hf; exact hf
        rw [hwc_eq (nC + nS + e')]; split
        · rfl
        · exact hW.evClear e' he' hfe⟩

theorem wcore_semRelBody {nL nC nS nE nB s n : Nat} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hs : s < nS) :
    WCore nL nC nS nE nB w (semRelBody s n w).1 := by
  unfold semRelBody; rw [m_bind_run, getS_run]; dsimp only; rw [m_bind_run, setS_run]; dsimp only
  have h1 := wcore_setS hW (s := s) (x := { w.sem s with value := (w.sem s).value + n, relSum := (w.sem s).relSum + n }) rfl
  let w1 := (setS s { w.sem s with value := (w.sem s).value + n, relSum := (w.sem s).relSum + n } w).1
  have hW1 := waiterInv_wcore hW h1
  have hc_lt : (w.sem s).cond < w1.conds.length := by
    have := (hW.shape.layout.semCond s hs).1; show _ < w.conds.length; rw [hW.shape.layout.condsLen]; omega
  have ⟨h2, _⟩ := wcore_notify hW1 hc_lt (n := n)
  rw [m_bind_run]
  rcases en : notify (w.sem s).cond n w1 with ⟨w2, r2⟩
  rw [en] at h2; dsimp only at h2
  have h2' : WCore nL nC nS nE nB w w2 := wcore_trans hW h1 h2
  dsimp only [w1, setS, modify'] at en
  rw [en]; cases r2 <;> exact h2'

theorem wcore_bsemRelBody {nL nC nS nE nB s n : Nat} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hs : s < nS) :
    WCore nL nC nS nE nB w (bsemRelBody s n w).1 := by
  unfold bsemRelBody; rw [m_bind_run, getS_run]; dsimp only
  by_cases hgt : (w.sem s).value + n > (w.sem s).init
  · simp only [hgt, ↓reduceIte, m_throw_run]; exact wcore_refl hW
  · simp only [hgt, ↓reduceIte, m_bind_run, setS_run]
    have h1 := wcore_setS hW (s := s) (x := { w.sem s with value := (w.sem s).value + n, relSum := (w.sem s).relSum + n }) rfl
    let w1 := (setS s { w.sem s with value := (w.sem s).value + n, relSum := (w.sem s).relSum + n } w).1
    have hW1 := waiterInv_wcore hW h1
    have hc_lt : (w.sem s).cond < w1.conds.length := by
      have := (hW.shape.layout.semCond s hs).1; show _ < w.conds.length; rw [hW.shape.layout.condsLen]; omega
    have ⟨h2, _⟩ := wcore_notify hW1 hc_lt (n := n)
    rcases en : notify (w.sem s).cond n w1 with ⟨w2, r2⟩
    rw [en] at h2; dsimp only at h2
    have h2' : WCore nL nC nS nE nB w w2 := wcore_trans hW h1 h2
    dsimp only [w1, setS, modify'] at en
    rw [en]; cases r2 <;> exact h2'

theorem wcore_barBreak {nL nC nS nE nB b : Nat} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hb : b < nB) :
    WCore nL nC nS nE nB w (barBreak b w).1 := by
  unfold barBreak; rw [m_bind_run, getB_run]; dsimp only; rw [m_bind_run, setB_run]; dsimp only
  have h1 := wcore_setB hW (b := b) (x := { w.bar b with state := -2 }) rfl
  let w1 := (setB b { w.bar b with state := -2 } w).1
  have hW1 := waiterInv_wcore hW h1
  have hc_lt : (w.bar b).cond < w1.conds.length := by
    have := (hW.shape.layout.barCond b hb).1; show _ < w.conds.length; rw [hW.shape.layout.condsLen]; omega
  exact wcore_trans hW h1 (wcore_notifyAll hW1 hc_lt).1

theorem wcore_barRelease {nL nC nS nE nB b : Nat} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hb : b < nB) :
    WCore nL nC nS nE nB w (barRelease b w).1 := by
  have hok_arm : WCore nL nC nS nE nB w
      ((tryCatch (do setB b { w.bar b with state := 1 }; notifyAll (w.bar b).cond : M Unit)
        (fun e => do barBreak b; throw e)) w).1 := by
    rw [m_tryCatch_run, m_bind_run, setB_run]; dsimp only
    have h1 := wcore_setB hW (b := b) (x := { w.bar b with state := 1 }) rfl
    let w1 := (setB b { w.bar b with state := 1 } w).1
    have hW1 := waiterInv_wcore hW h1
    have hc_lt : (w.bar b).cond < w1.conds.length := by
      have := (hW.shape.layout.barCond b hb).1; show _ < w.conds.length; rw [hW.shape.layout.condsLen]; omega
    have h2 := (wcore_notifyAll hW1 hc_lt).1
    rcases en : notifyAll (w.bar b).cond w1 with ⟨w2, r2⟩
    rw [en] at h2; dsimp only at h2
    dsimp only [w1, setB, modify'] at en
    rw [en]
    cases r2 with
    | ok _ => exact wcore_trans hW h1 h2
    | error e =>
      have hbr := wcore_barBreak (waiterInv_wcore hW1 h2) hb
      rcases eb : barBreak b w2 with ⟨w3, r3⟩
      rw [eb] at hbr; dsimp only at hbr
      dsimp only; rw [m_bind_run, eb]
      cases r3 <;> exact wcore_trans hW h1 (wcore_trans hW1 h2 hbr)
  unfold barRelease; rw [m_tryCatch_run, m_bind_run, getB_run]; dsimp only
  cases (w.bar b).action with
  | «raise» =>
    dsimp only [callAction, m_bind_run, m_throw_run]
    have hbr := wcore_barBreak hW hb
    rcases eb : barBreak b w with ⟨w1, r1⟩
    rw [eb] at hbr; cases r1 <;> exact hbr
  | none | ok =>
    dsimp only [callAction, m_bind_run, m_pure_run, getB_run]
    rw [m_tryCatch_run, m_bind_run, setB_run] at hok_arm
    exact hok_arm

theorem wcore_barExit {nL nC nS nE nB b : Nat} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hb : b < nB) :
    WCore nL nC nS nE nB w (barExit b w).1 := by
  unfold barExit; rw [m_bind_run, getB_run]; dsimp only
  split
  · split
    · rw [m_bind_run, setB_run]; dsimp only
      have h1 := wcore_setB hW (b := b) (x := { w.bar b with state := 0 }) rfl
      let w1 := (setB b { w.bar b with state := 0 } w).1
      have hW1 := waiterInv_wcore hW h1
      have hc_lt : (w.bar b).cond < w1.conds.length := by
        have := (hW.shape.layout.barCond b hb).1; show _ < w.conds.length; rw [hW.shape.layout.condsLen]; omega
      have ⟨h2, _⟩ := wcore_notifyAll hW1 hc_lt
      exact wcore_trans hW h1 h2
    · exact wcore_refl hW
  · exact wcore_refl hW

theorem wcore_barFin {nL nC nS nE nB b : Nat} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hb : b < nB) :
    WCore nL nC nS nE nB w ((do let x ← getB b; setB b { x with count := x.count - 1 }; barExit b : M Unit) w).1 := by
  rw [m_bind_run, getB_run]; dsimp only; rw [m_bind_run, setB_run]; dsimp only
  have h1 := wcore_setB hW (b := b) (x := { w.bar b with count := (w.bar b).count - 1 }) rfl
  exact wcore_trans hW h1 (wcore_barExit (waiterInv_wcore hW h1) hb)

theorem wcore_barResetBody {nL nC nS nE nB b : Nat} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hb : b < nB) :
    WCore nL nC nS nE nB w (barResetBody b w).1 := by
  have hna : ∀ w0 : World, WaiterInv nL nC nS nE nB w0 → (w0.bar b).cond = (w.bar b).cond →
      WCore nL nC nS nE nB w0 ((notifyAll (w.bar b).cond >>= fun _ => (pure (Res.ret (.ok .none)) : M Res)) w0).1 := by
    intro w0 hW0 _
    have hc_lt : (w.bar b).cond < w0.conds.length := by
      have := (hW.shape.layout.barCond b hb).1; rw [hW0.shape.layout.condsLen]; omega
    have ⟨h2, _⟩ := wcore_notifyAll hW0 hc_lt
    have hf : ((notifyAll (w.bar b).cond >>= fun _ => (pure (Res.ret (.ok .none)) : M Res)) w0).1 = (notifyAll (w.bar b).cond w0).1 := by
      rw [m_bind_run]; cases notifyAll (w.bar b).cond w0 with | mk _ r => cases r <;> rfl
    rw [hf]; exact h2
  unfold barResetBody; rw [m_bind_run, getB_run]; dsimp only
  split
  · split
    · rw [m_bind_run, setB_run]; dsimp only
      have h1 := wcore_setB hW (b := b) (x := { w.bar b with state := -1 }) rfl
      exact wcore_trans hW h1 (hna _ (waiterInv_wcore hW h1) (by
        have := h1.1.barCond b (by rw [hW.shape.layout.barsLen]; exact hb); exact this))
    · split
      · rw [m_bind_run, setB_run]; dsimp only
        have h1 := wcore_setB hW (b := b) (x := { w.bar b with state := -1 }) rfl
        exact wcore_trans hW h1 (hna _ (waiterInv_wcore hW h1) (by
          have := h1.1.barCond b (by rw [hW.shape.layout.barsLen]; exact hb); exact this))
      · exact hna w hW rfl
  · rw [m_bind_run, setB_run]; dsimp only
    have h1 := wcore_setB hW (b := b) (x := { w.bar b with state := 0 }) rfl
    exact wcore_trans hW h1 (hna _ (waiterInv_wcore hW h1) (by
      have := h1.1.barCond b (by rw [hW.shape.layout.barsLen]; exact hb); exact this))

/-! ### Waiter removal, `finish`, `waitBegin`, and waiter-acquire steps -/

theorem nodup_erase_nat (a : Nat) : ∀ (l : List Nat), l.Nodup → (l.erase a).Nodup
  | [], _ => List.nodup_nil
  | x :: xs, h => by
    have ⟨hnot, hxs⟩ := List.nodup_cons.mp h
    by_cases he : x = a
    · subst he; rw [List.erase_cons_head]; exact hxs
    · rw [List.erase_cons_tail (by simpa [beq_iff_eq] using he)]
      exact List.nodup_cons.mpr ⟨fun hm => hnot (List.mem_of_mem_erase hm), nodup_erase_nat a xs hxs⟩

theorem not_mem_erase_of_nodup (a : Nat) : ∀ (l : List Nat), l.Nodup → a ∉ l.erase a
  | [], _ => by simp
  | x :: xs, h => by
    have ⟨hnot, hxs⟩ := List.nodup_cons.mp h
    by_cases he : x = a
    · subst he; rw [List.erase_cons_head]; exact hnot
    · rw [List.erase_cons_tail (by simpa [beq_iff_eq] using he)]
      intro hm; rcases List.mem_cons.mp hm with rfl | h2
      · exact he rfl
      · exact not_mem_erase_of_nodup a xs hxs h2

theorem waiterInv_removeWaiter_restored {nL nC nS nE nB t l c wl : Nat} {g : Bool}
    {pend : Except Exc Val} {k : List Pt} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (ht : t < w.ths.length)
    (hctl : (w.th t).ctl = .park (.acq l) (.wRestored c wl g pend :: k))
    (hc : c < w.conds.length) :
    let w2 := if !g then (removeWaiter c wl w).1 else w
    WaiterInv nL nC nS nE nB w2 ∧ PreservesBase w w2 ∧
    (∀ c', wl ∉ (w2.cond c').waiters) := by
  have ho : ownWl (w.th t).ctl = some wl := by rw [hctl]; rfl
  have hoc : ownCond (w.th t).ctl = some c := by rw [hctl]; rfl
  cases g with
  | true =>
    dsimp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    exact ⟨hW, PreservesBase.pre.refl w,
      waiter_not_in_of_owner hW ht ho (hW.restoredTrue t ht c wl pend k l hctl) hoc⟩
  | false =>
    dsimp only [Bool.not_false, ↓reduceIte]
    let w2 := (removeWaiter c wl w).1
    have hpb := (pbase_removeWaiter c wl).run w
    have hwc_eq : ∀ c', (w2.cond c').waiters =
        if c' = c then (w.cond c).waiters.erase wl else (w.cond c').waiters := fun c' => by
      show ((w.conds.set c { w.cond c with waiters := (w.cond c).waiters.erase wl }).getD c' default).waiters = _
      by_cases he : c' = c
      · subst he; rw [set_getD_eq _ _ _ hc]; simp
      · rw [getD_set_ne _ _ _ _ (Ne.symm he)]; simp [he]; rfl
    have hsub : ∀ c' x, x ∈ (w2.cond c').waiters → x ∈ (w.cond c').waiters := fun c' x hx => by
      rw [hwc_eq c'] at hx
      by_cases hcc : c' = c
      · subst hcc; simp only [↓reduceIte] at hx; exact List.mem_of_mem_erase hx
      · simp only [hcc, ↓reduceIte] at hx; exact hx
    have hW2 : WaiterInv nL nC nS nE nB w2 :=
      ⟨⟨hpb.layout hW.shape.layout,
        fun u hu =>
          ⟨(hW.shape.validTh u hu).1.mono_locks hpb.locksLe (fun c' hc' => hpb.condLock c' hc') hW.shape.layout,
            (hW.shape.validTh u hu).2⟩,
        fun t1 ht1 t2 ht2 wl' h1 h2 => hW.shape.ownUniq t1 ht1 t2 ht2 wl' h1 h2⟩,
       fun c' => by rw [hwc_eq c']; split; exact nodup_erase_nat wl _ (hW.nodup c); exact hW.nodup c',
       fun c' x hx => hW.locked c' x (hsub c' x hx),
       fun c' x hx => hW.owned c' x (hsub c' x hx),
       fun u hu c' wl' k' hpc => by
         change (w.th u).ctl = _ at hpc
         have hne : wl' ≠ wl := fun heq => by
           subst heq
           have he_t := hW.shape.ownUniq u hu t ht wl' (by rw [hpc]; rfl) ho
           subst he_t; rw [hctl] at hpc; cases hpc
         have hiff := hW.blockedIff u hu c' wl' k' hpc
         have hmem_iff : wl' ∈ (w2.cond c').waiters ↔ wl' ∈ (w.cond c').waiters := by
           rw [hwc_eq c']
           by_cases hcc : c' = c
           · subst hcc; simp only [↓reduceIte]
             exact ⟨List.mem_of_mem_erase, fun hm => (List.mem_erase_of_ne hne).mpr hm⟩
           · simp only [hcc, ↓reduceIte]
         exact hiff.trans hmem_iff.symm,
       fun u hu c' wl' pend' k' l' hpc hm => hW.restoredTrue u hu c' wl' pend' k' l' hpc (hsub c' wl' hm),
       fun e he hf => by
         rw [hwc_eq (nC + nS + e)]; split
         · rename_i heq; rw [← heq, hW.evClear e he hf]; rfl
         · exact hW.evClear e he hf⟩
    have hnot : ∀ c', wl ∉ (w2.cond c').waiters :=
      waiter_not_in_of_owner hW2 ht ho (by rw [hwc_eq c]; simp only [↓reduceIte]; exact not_mem_erase_of_nodup wl _ (hW.nodup c)) hoc
    exact ⟨hW2, hpb, hnot⟩

theorem waiterInv_finish_noOwn {nL nC nS nE nB t : Nat} {w : World} {wr : World × Except Exc Res}
    (hW : WaiterInv nL nC nS nE nB w) (ht : t < w.ths.length)
    (hS' : ShapeInv nL nC nS nE nB (finish t wr))
    (hno_old : ∀ c' wl, ownWl (w.th t).ctl = some wl → wl ∉ (w.cond c').waiters)
    (hno_new : ∀ p k, wr.2 = .ok (.park p k) → ownWl (.park p k) = none)
    (hwt : wr.1 = w) :
    WaiterInv nL nC nS nE nB (finish t wr) := by
  rcases wr with ⟨w1, r⟩; dsimp only at hwt hno_new; subst hwt
  have hlen : (finish t (w1, r)).ths.length = w1.ths.length := by
    unfold finish setTh; cases r with | error _ => simp | ok x => cases x <;> simp
  have hth_ne : ∀ u, u ≠ t → ((finish t (w1, r)).th u).ctl = (w1.th u).ctl := fun u hne => by
    unfold finish setTh World.th; cases r with
    | error _ => rw [getD_set_ne _ _ _ _ (Ne.symm hne)]
    | ok x => cases x <;> rw [getD_set_ne _ _ _ _ (Ne.symm hne)]
  have hcond_f : ∀ c, ((finish t (w1, r)).cond c) = w1.cond c := fun c => by
    unfold finish setTh World.cond; cases r with | error _ => rfl | ok x => cases x <;> rfl
  have hlock_f : ∀ l, ((finish t (w1, r)).lock l) = w1.lock l := fun l => by
    unfold finish setTh World.lock; cases r with | error _ => rfl | ok x => cases x <;> rfl
  have hev_f : ∀ e, ((finish t (w1, r)).ev e) = w1.ev e := fun e => by
    unfold finish setTh World.ev; cases r with | error _ => rfl | ok x => cases x <;> rfl
  have hnew_ctl : ∀ p k, ((finish t (w1, r)).th t).ctl = .park p k → r = .ok (.park p k) := fun p k hpc => by
    unfold finish setTh World.th at hpc
    cases r with
    | error _ => rw [set_getD_eq _ _ _ ht] at hpc; cases hpc
    | ok x => cases x with
      | oos | ret _ => rw [set_getD_eq _ _ _ ht] at hpc; cases hpc
      | park p' k' => rw [set_getD_eq _ _ _ ht] at hpc; cases hpc; rfl
  refine ⟨hS',
    fun c => by rw [hcond_f]; exact hW.nodup c,
    fun c wl hw => by rw [hcond_f] at hw; rw [hlock_f]; exact hW.locked c wl hw,
    fun c wl hw => by
      rw [hcond_f] at hw
      rcases hW.owned c wl hw with ⟨u, hu, ho, hc⟩
      by_cases he : u = t
      · subst he; exact absurd hw (hno_old c wl ho)
      · exact ⟨u, by omega, by rw [hth_ne u he]; exact ho, by rw [hth_ne u he]; exact hc⟩,
    fun u hu c wl k hpc => by
      rw [hlock_f, hcond_f]
      by_cases he : u = t
      · subst he
        have hr := hnew_ctl (.acq wl) (.wBlocked c wl :: k) hpc
        have hn := hno_new (.acq wl) (.wBlocked c wl :: k) hr; cases hn
      · rw [hth_ne u he] at hpc; exact hW.blockedIff u (by omega) c wl k hpc,
    fun u hu c wl pend k l hpc => by
      rw [hcond_f]
      by_cases he : u = t
      · subst he
        have hr := hnew_ctl (.acq l) (.wRestored c wl true pend :: k) hpc
        have hn := hno_new (.acq l) (.wRestored c wl true pend :: k) hr; cases hn
      · rw [hth_ne u he] at hpc; exact hW.restoredTrue u (by omega) c wl pend k l hpc,
    fun e he hf => by rw [hcond_f]; rw [hev_f] at hf; exact hW.evClear e he hf⟩

theorem waiterInv_waitBegin_park {nL nC nS nE nB t c : Nat} {tmo : Bool} {tail : List Pt}
    {w1 w2 : World} {p : Park} {k0 : List Pt}
    (hW : WaiterInv nL nC nS nE nB w1) (ht : t < w1.ths.length) (hc : c < w1.conds.length)
    (hno_old : ∀ c' wl, ownWl (w1.th t).ctl = some wl → wl ∉ (w1.cond c').waiters)
    (hev_ok : ∀ e < nE, c = nC + nS + e → (w1.ev e).flag = false)
    (hwb : waitBegin c tmo w1 = (w2, .ok (p, k0)))
    (hS' : ShapeInv nL nC nS nE nB (finish t (w2, .ok (.park p (k0 ++ tail))))) :
    WaiterInv nL nC nS nE nB (finish t (w2, .ok (.park p (k0 ++ tail)))) := by
  have hlt := Nat.lt_of_lt_of_le (hW.shape.layout.cond_lock_lt hc) hW.shape.layout.locksGe
  cases hlk : (w1.lock (w1.cond c).lock).locked with
  | false => rw [waitBegin_of_unlocked hlk hlt] at hwb; cases hwb
  | true =>
    rw [waitBegin_of_locked hlk hlt] at hwb
    obtain ⟨hw2, hpk⟩ := Prod.mk.inj hwb
    have hpk' := Except.ok.inj hpk
    let nw := w1.locks.length
    have hlen : (finish t (w2, .ok (.park p (k0 ++ tail)))).ths.length = w1.ths.length := by
      rw [← hw2]; simp [finish, setTh]
    have hth_t : ((finish t (w2, .ok (.park p (k0 ++ tail)))).th t).ctl = .park p (k0 ++ tail) := by
      rw [← hw2]; unfold finish setTh World.th; rw [set_getD_eq _ _ _ ht]
    have hth_ne : ∀ u, u ≠ t → ((finish t (w2, .ok (.park p (k0 ++ tail)))).th u).ctl = (w1.th u).ctl := fun u hne => by
      rw [← hw2]; unfold finish setTh World.th; rw [getD_set_ne _ _ _ _ (Ne.symm hne)]
    have hcond_eq : ∀ c', ((finish t (w2, .ok (.park p (k0 ++ tail)))).cond c').waiters =
        if c' = c then (w1.cond c).waiters ++ [nw] else (w1.cond c').waiters := fun c' => by
      rw [← hw2]
      show ((w1.conds.set c { lock := (w1.cond c).lock, waiters := (w1.cond c).waiters ++ [nw] }).getD c' default).waiters = _
      by_cases he : c' = c
      · subst he; rw [set_getD_eq _ _ _ hc]; simp
      · rw [getD_set_ne _ _ _ _ (Ne.symm he)]; simp [he]; rfl
    have hlock_eq : ∀ l, ((finish t (w2, .ok (.park p (k0 ++ tail)))).lock l).locked =
        if l = nw then true else if l = (w1.cond c).lock then false else (w1.lock l).locked := fun l => by
      rw [← hw2]
      show (((w1.locks ++ [({ locked := true, holder := some w1.cur } : LockSt)]).set (w1.cond c).lock { locked := false, holder := none }).getD l default).locked = _
      by_cases hl1 : l = (w1.cond c).lock
      · subst hl1
        have hne : (w1.cond c).lock ≠ nw := by omega
        rw [set_getD_eq _ _ _ (by simp; omega)]; simp [hne]
      · rw [getD_set_ne _ _ _ _ (Ne.symm hl1)]
        by_cases hl2 : l = nw
        · subst hl2; rw [getD_append_one]; simp [hl1, nw]
        · rw [getD_append_one]
          by_cases hlt' : l < w1.locks.length
          · simp [hlt', hl1, hl2, nw, World.lock, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hlt']
          · simp [hlt', hl1, hl2, nw]
            simp [World.lock, List.getD_eq_getElem?_getD, List.getElem?_eq_none (by omega : w1.locks.length ≤ l)]
    have hev_eq : ∀ e, ((finish t (w2, .ok (.park p (k0 ++ tail)))).ev e) = w1.ev e := fun _ => by rw [← hw2]; rfl
    have hnw_not : ∀ c', nw ∉ (w1.cond c').waiters := fun c' hm => by
      have := (waiter_bounds hW hm).2; omega
    have hown_new : ownWl (.park p (k0 ++ tail)) = some nw ∧ ownCond (.park p (k0 ++ tail)) = some c := by
      cases tmo <;> simp only [Bool.not_true, Bool.not_false, Bool.false_eq_true, ↓reduceIte] at hpk' <;>
        cases hpk' <;> exact ⟨rfl, rfl⟩
    refine ⟨hS', ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro c'; rw [hcond_eq c']; split
      · exact List.nodup_append.mpr ⟨hW.nodup c, List.nodup_cons.mpr ⟨List.not_mem_nil, List.nodup_nil⟩, fun x hx y hy he => by
          simp only [List.mem_singleton] at hy; subst hy he; exact hnw_not c hx⟩
      · exact hW.nodup c'
    · intro c' wl hw; rw [hcond_eq c'] at hw; rw [hlock_eq wl]
      by_cases hcc : c' = c
      · subst hcc; simp only [↓reduceIte, List.mem_append, List.mem_singleton] at hw
        rcases hw with hm | rfl
        · have hbd := waiter_bounds hW hm
          have hcl := hW.shape.layout.cond_lock_lt hc
          simp only [show wl ≠ nw by omega, show wl ≠ (w1.cond c').lock by omega, ↓reduceIte]
          exact hW.locked c' wl hm
        · simp
      · simp only [hcc, ↓reduceIte] at hw
        have hbd := waiter_bounds hW hw
        have hcl := hW.shape.layout.cond_lock_lt hc
        simp only [show wl ≠ nw by omega, show wl ≠ (w1.cond c).lock by omega, ↓reduceIte]
        exact hW.locked c' wl hw
    · intro c' wl hw; rw [hcond_eq c'] at hw
      by_cases hcc : c' = c
      · subst hcc; simp only [↓reduceIte, List.mem_append, List.mem_singleton] at hw
        rcases hw with hm | rfl
        · rcases hW.owned c' wl hm with ⟨u, hu, ho, hoc⟩
          by_cases he : u = t
          · subst he; exact absurd hm (hno_old c' wl ho)
          · exact ⟨u, by omega, by rw [hth_ne u he]; exact ho, by rw [hth_ne u he]; exact hoc⟩
        · exact ⟨t, by omega, by rw [hth_t]; exact hown_new.1, by rw [hth_t]; exact hown_new.2⟩
      · simp only [hcc, ↓reduceIte] at hw
        rcases hW.owned c' wl hw with ⟨u, hu, ho, hoc⟩
        by_cases he : u = t
        · subst he; exact absurd hw (hno_old c' wl ho)
        · exact ⟨u, by omega, by rw [hth_ne u he]; exact ho, by rw [hth_ne u he]; exact hoc⟩
    · intro u hu c' wl k' hpc
      by_cases he : u = t
      · subst he; rw [hth_t] at hpc
        cases tmo <;> simp only [Bool.not_true, Bool.not_false, Bool.false_eq_true, ↓reduceIte] at hpk' <;>
          cases hpk' <;> cases hpc
        rw [hlock_eq nw, hcond_eq c]; simp [nw]
      · rw [hth_ne u he] at hpc
        have hbd := ownWl_bounds (hW.shape.validTh u (by omega)).1 (by rw [hpc]; rfl)
        have hcl := hW.shape.layout.cond_lock_lt hc
        rw [hlock_eq wl, hcond_eq c']
        simp only [show wl ≠ nw by omega, show wl ≠ (w1.cond c).lock by omega, ↓reduceIte]
        have hiff := hW.blockedIff u (by omega) c' wl k' hpc
        by_cases hcc : c' = c
        · subst hcc; simp only [↓reduceIte, List.mem_append, List.mem_singleton]
          exact ⟨fun hT => Or.inl (hiff.mp hT), fun hm => hm.elim hiff.mpr (fun heq => by omega)⟩
        · simp only [hcc, ↓reduceIte]; exact hiff
    · intro u hu c' wl pend' k' l' hpc
      by_cases he : u = t
      · subst he; rw [hth_t] at hpc
        cases tmo <;> simp only [Bool.not_true, Bool.not_false, Bool.false_eq_true, ↓reduceIte] at hpk' <;>
          cases hpk' <;> cases hpc
      · rw [hth_ne u he] at hpc
        have hbd := ownWl_bounds (hW.shape.validTh u (by omega)).1 (by rw [hpc]; rfl)
        rw [hcond_eq c']; by_cases hcc : c' = c
        · subst hcc; simp only [↓reduceIte, List.mem_append, List.mem_singleton]
          intro hm; rcases hm with h1 | h2
          · exact hW.restoredTrue u (by omega) c' wl pend' k' l' hpc h1
          · omega
        · simp only [hcc, ↓reduceIte]; exact hW.restoredTrue u (by omega) c' wl pend' k' l' hpc
    · intro e he hf; rw [hev_eq] at hf; rw [hcond_eq (nC + nS + e)]; split
      · rename_i heq; have hfl := hev_ok e he heq.symm; rw [hf] at hfl; cases hfl
      · exact hW.evClear e he hf

theorem waiterInv_step_wBlocked {nL nC nS nE nB t c wl : Nat} {tail : List Pt} {w w' : World}
    (hW : WaiterInv nL nC nS nE nB w) (ht : t < w.ths.length)
    (hctl : (w.th t).ctl = .park (.acq wl) (.wBlocked c wl :: tail))
    (hs : step w t = some w') (hS' : ShapeInv nL nC nS nE nB w') :
    WaiterInv nL nC nS nE nB w' := by
  have hbd := ownWl_bounds (hW.shape.validTh t ht).1 (by rw [hctl]; rfl)
  unfold step at hs; dsimp only at hs; rw [hctl] at hs
  change (if (w.lock wl).locked then none else _) = some w' at hs
  cases hlk : (w.lock wl).locked with
  | true => rw [hlk] at hs; cases hs
  | false =>
    rw [hlk] at hs; simp only [Bool.false_eq_true, ↓reduceIte, Option.some.injEq] at hs
    have hnot_in : wl ∉ (w.cond c).waiters := fun hm => by
      have := (hW.blockedIff t ht c wl tail hctl).mpr hm; rw [hlk] at this; cases this
    have hlt_run : lockTry wl { w with cur := t } =
        ({ w with cur := t, locks := w.locks.set wl { locked := true, holder := some t } }, .ok true) :=
      lockTry_of_unlocked (w := { w with cur := t }) hlk
    let w1 : World := { w with cur := t, locks := w.locks.set wl { locked := true, holder := some t } }
    have hw'_eq : w' = finish t (w1, .ok (.park (.acq (w.cond c).lock) (.wRestored c wl true (.ok (.bool true)) :: tail))) := by
      rw [← hs]; unfold seg; rw [m_bind_run, hlt_run]
      dsimp only [ret, seg, resume, m_bind_run, getC_run, m_pure_run]; rfl
    have hlen : w'.ths.length = w.ths.length := by rw [hw'_eq]; simp [finish, setTh, w1]
    have hth_t : (w'.th t).ctl = .park (.acq (w.cond c).lock) (.wRestored c wl true (.ok (.bool true)) :: tail) := by
      rw [hw'_eq]; unfold finish setTh World.th; rw [set_getD_eq _ _ _ ht]
    have hth_ne : ∀ u, u ≠ t → (w'.th u).ctl = (w.th u).ctl := fun u hne => by
      rw [hw'_eq]; unfold finish setTh World.th; rw [getD_set_ne _ _ _ _ (Ne.symm hne)]
    have hcond_eq : ∀ c', w'.cond c' = w.cond c' := fun _ => by rw [hw'_eq]; rfl
    have hev_eq : ∀ e, w'.ev e = w.ev e := fun _ => by rw [hw'_eq]; rfl
    have hlock_eq : ∀ l, (w'.lock l).locked = if l = wl then true else (w.lock l).locked := fun l => by
      rw [hw'_eq]; show ((w.locks.set wl { locked := true, holder := some t }).getD l default).locked = _
      by_cases he : l = wl
      · subst he; simp only [↓reduceIte]; rw [set_getD_eq _ _ _ hbd.2]
      · simp only [he, ↓reduceIte]; rw [getD_set_ne _ _ _ _ (Ne.symm he)]; rfl
    refine ⟨hS',
      fun c' => by rw [hcond_eq]; exact hW.nodup c',
      fun c' x hx => by rw [hcond_eq] at hx; rw [hlock_eq x]; split; rfl; exact hW.locked c' x hx,
      fun c' x hx => by
        rw [hcond_eq] at hx
        rcases hW.owned c' x hx with ⟨u, hu, ho, hoc⟩
        by_cases he : u = t
        · subst he; rw [hctl] at ho hoc; cases ho; cases hoc
          exact ⟨u, by omega, by rw [hth_t]; rfl, by rw [hth_t]; rfl⟩
        · exact ⟨u, by omega, by rw [hth_ne u he]; exact ho, by rw [hth_ne u he]; exact hoc⟩,
      fun u hu c' wl' k' hpc => by
        by_cases he : u = t
        · subst he; rw [hth_t] at hpc; cases hpc
        · rw [hth_ne u he] at hpc
          have hne : wl' ≠ wl := fun heq => by
            subst heq
            exact he (hW.shape.ownUniq u (by omega) t ht wl' (by rw [hpc]; rfl) (by rw [hctl]; rfl))
          rw [hlock_eq wl', hcond_eq c']; simp only [hne, ↓reduceIte]
          exact hW.blockedIff u (by omega) c' wl' k' hpc,
      fun u hu c' wl' pend' k' l' hpc => by
        rw [hcond_eq c']
        by_cases he : u = t
        · subst he; rw [hth_t] at hpc; cases hpc; exact hnot_in
        · rw [hth_ne u he] at hpc; exact hW.restoredTrue u (by omega) c' wl' pend' k' l' hpc,
      fun e he hf => by rw [hcond_eq]; rw [hev_eq] at hf; exact hW.evClear e he hf⟩

theorem waiterInv_step_wTried {nL nC nS nE nB t c wl : Nat} {tail : List Pt} {w w' : World}
    (hW : WaiterInv nL nC nS nE nB w) (ht : t < w.ths.length)
    (hctl : (w.th t).ctl = .park (.tryW wl) (.wTried c wl :: tail))
    (hs : step w t = some w') (hS' : ShapeInv nL nC nS nE nB w') :
    WaiterInv nL nC nS nE nB w' := by
  have hbd := ownWl_bounds (hW.shape.validTh t ht).1 (by rw [hctl]; rfl)
  unfold step at hs; dsimp only at hs; rw [hctl] at hs; cases hs
  cases hlk : (w.lock wl).locked with
  | true =>
    have hlt_run := lockTry_of_locked (w := { w with cur := t }) hlk
    have hw'_eq : finish t (seg (do let g ← lockTry wl; ret (.wTried c wl :: tail) (.ok (.bool g))) { w with cur := t }) =
        finish t ({ w with cur := t }, .ok (.park (.acq (w.cond c).lock) (.wRestored c wl false (.ok (.bool false)) :: tail))) := by
      unfold seg; rw [m_bind_run, hlt_run]
      dsimp only [ret, seg, resume, m_bind_run, getC_run, m_pure_run]; rfl
    rw [hw'_eq] at hS' ⊢
    have hlen : (finish t ({ w with cur := t }, .ok (.park (.acq (w.cond c).lock) (.wRestored c wl false (.ok (.bool false)) :: tail)))).ths.length = w.ths.length := by
      simp [finish, setTh]
    have hth_t : ((finish t ({ w with cur := t }, .ok (.park (.acq (w.cond c).lock) (.wRestored c wl false (.ok (.bool false)) :: tail)))).th t).ctl =
        .park (.acq (w.cond c).lock) (.wRestored c wl false (.ok (.bool false)) :: tail) := by
      unfold finish setTh World.th; rw [set_getD_eq _ _ _ ht]
    have hth_ne : ∀ u, u ≠ t → ((finish t ({ w with cur := t }, .ok (.park (.acq (w.cond c).lock) (.wRestored c wl false (.ok (.bool false)) :: tail)))).th u).ctl = (w.th u).ctl := fun u hne => by
      unfold finish setTh World.th; rw [getD_set_ne _ _ _ _ (Ne.symm hne)]
    refine ⟨hS', hW.nodup, hW.locked,
      fun c' x hx => by
        rcases hW.owned c' x hx with ⟨u, hu, ho, hoc⟩
        by_cases he : u = t
        · subst he; rw [hctl] at ho hoc; cases ho; cases hoc
          exact ⟨u, by omega, by rw [hth_t]; rfl, by rw [hth_t]; rfl⟩
        · exact ⟨u, by omega, by rw [hth_ne u he]; exact ho, by rw [hth_ne u he]; exact hoc⟩,
      fun u hu c' wl' k' hpc => by
        by_cases he : u = t
        · subst he; rw [hth_t] at hpc; cases hpc
        · rw [hth_ne u he] at hpc; exact hW.blockedIff u (by omega) c' wl' k' hpc,
      fun u hu c' wl' pend' k' l' hpc => by
        by_cases he : u = t
        · subst he; rw [hth_t] at hpc; cases hpc
        · rw [hth_ne u he] at hpc; exact hW.restoredTrue u (by omega) c' wl' pend' k' l' hpc,
      hW.evClear⟩
  | false =>
    have hnot_in : wl ∉ (w.cond c).waiters := fun hm => by
      have := hW.locked c wl hm; rw [hlk] at this; cases this
    have hlt_run := lockTry_of_unlocked (w := { w with cur := t }) hlk
    let w1 : World := { w with cur := t, locks := w.locks.set wl { locked := true, holder := some t } }
    have hw'_eq : finish t (seg (do let g ← lockTry wl; ret (.wTried c wl :: tail) (.ok (.bool g))) { w with cur := t }) =
        finish t (w1, .ok (.park (.acq (w.cond c).lock) (.wRestored c wl true (.ok (.bool true)) :: tail))) := by
      unfold seg; rw [m_bind_run, hlt_run]
      dsimp only [ret, seg, resume, m_bind_run, getC_run, m_pure_run]; rfl
    rw [hw'_eq] at hS' ⊢
    have hlen : (finish t (w1, .ok (.park (.acq (w.cond c).lock) (.wRestored c wl true (.ok (.bool true)) :: tail)))).ths.length = w.ths.length := by
      simp [finish, setTh, w1]
    have hth_t : ((finish t (w1, .ok (.park (.acq (w.cond c).lock) (.wRestored c wl true (.ok (.bool true)) :: tail)))).th t).ctl =
        .park (.acq (w.cond c).lock) (.wRestored c wl true (.ok (.bool true)) :: tail) := by
      unfold finish setTh World.th; rw [set_getD_eq _ _ _ ht]
    have hth_ne : ∀ u, u ≠ t → ((finish t (w1, .ok (.park (.acq (w.cond c).lock) (.wRestored c wl true (.ok (.bool true)) :: tail)))).th u).ctl = (w.th u).ctl := fun u hne => by
      unfold finish setTh World.th; rw [getD_set_ne _ _ _ _ (Ne.symm hne)]
    have hlock_eq : ∀ l, ((finish t (w1, .ok (.park (.acq (w.cond c).lock) (.wRestored c wl true (.ok (.bool true)) :: tail)))).lock l).locked =
        if l = wl then true else (w.lock l).locked := fun l => by
      show ((w.locks.set wl { locked := true, holder := some t }).getD l default).locked = _
      by_cases he : l = wl
      · subst he; rw [set_getD_eq _ _ _ hbd.2]; simp
      · rw [getD_set_ne _ _ _ _ (Ne.symm he)]; simp [he]; rfl
    refine ⟨hS', hW.nodup,
      fun c' x hx => by rw [hlock_eq x]; split; rfl; exact hW.locked c' x hx,
      fun c' x hx => by
        rcases hW.owned c' x hx with ⟨u, hu, ho, hoc⟩
        by_cases he : u = t
        · subst he; rw [hctl] at ho hoc; cases ho; cases hoc
          exact ⟨u, by omega, by rw [hth_t]; rfl, by rw [hth_t]; rfl⟩
        · exact ⟨u, by omega, by rw [hth_ne u he]; exact ho, by rw [hth_ne u he]; exact hoc⟩,
      fun u hu c' wl' k' hpc => by
        by_cases he : u = t
        · subst he; rw [hth_t] at hpc; cases hpc
        · rw [hth_ne u he] at hpc
          have hne : wl' ≠ wl := fun heq => by
            subst heq
            exact he (hW.shape.ownUniq u (by omega) t ht wl' (by rw [hpc]; rfl) (by rw [hctl]; rfl))
          rw [hlock_eq wl']; simp only [hne, ↓reduceIte]
          exact hW.blockedIff u (by omega) c' wl' k' hpc,
      fun u hu c' wl' pend' k' l' hpc => by
        by_cases he : u = t
        · subst he; rw [hth_t] at hpc; cases hpc; exact hnot_in
        · rw [hth_ne u he] at hpc; exact hW.restoredTrue u (by omega) c' wl' pend' k' l' hpc,
      hW.evClear⟩

/-! ### Initialization, step, reachability, and the 3 main theorems -/

theorem waiterInv_init {nL : Nat} {cl : List Nat} {ss : List (Int × Bool)} {nE : Nat}
    {bs : List (Int × Act)} {progs : List (List Op)} {w0 : World}
    (hv : ValidCase nL cl ss nE bs progs) (h : initWorld nL cl ss nE bs progs = .ok w0) :
    WaiterInv nL cl.length w0.sems.length w0.evs.length w0.bars.length w0 := by
  have hS := shapeInv_init hv h
  have hwaiters_empty : ∀ c, (w0.cond c).waiters = [] := by
    dsimp only [initWorld] at h
    split at h
    · rename_i w e; cases h
      let wi : World := { locks := List.replicate nL {}, conds := cl.map fun l => { lock := l },
                          ths := progs.map fun p => { rest := p } }
      have hs_w : ∀ (l : List (Int × Bool)) (a b : World), (∀ c, (a.cond c).waiters = []) →
          newSems l a = (b, .ok ()) → ∀ c, (b.cond c).waiters = [] := by
        intro l; induction l with
        | nil => intro a b ha he; rw [newSems, m_pure_run] at he; cases he; exact ha
        | cons x xs ih =>
          intro a b ha he; rcases x with ⟨v, bd⟩
          rw [newSems, m_bind_run, newSem] at he; dsimp only at he
          by_cases hv0 : v < 0
          · simp only [hv0, ↓reduceIte, m_bind_run, m_throw_run] at he; cases he
          · simp only [hv0, ↓reduceIte, newPrivCond] at he
            refine ih _ b (fun c => ?_) he
            unfold World.cond; rw [getD_append_one]; split; exact ha c; split <;> rfl
      have he_w : ∀ (n : Nat) (a b : World), (∀ c, (a.cond c).waiters = []) →
          newEvs n a = (b, .ok ()) → ∀ c, (b.cond c).waiters = [] := by
        intro n; induction n with
        | zero => intro a b ha he; rw [newEvs, m_pure_run] at he; cases he; exact ha
        | succ n ih =>
          intro a b ha he; rw [newEvs, m_bind_run, newEv, newPrivCond] at he
          refine ih _ b (fun c => ?_) he
          unfold World.cond; rw [getD_append_one]; split; exact ha c; split <;> rfl
      have hb_w : ∀ (l : List (Int × Act)) (a b : World), (∀ c, (a.cond c).waiters = []) →
          newBars l a = (b, .ok ()) → ∀ c, (b.cond c).waiters = [] := by
        intro l; induction l with
        | nil => intro a b ha he; rw [newBars, m_pure_run] at he; cases he; exact ha
        | cons x xs ih =>
          intro a b ha he; rcases x with ⟨p, act⟩
          rw [newBars, m_bind_run, newBar] at he; dsimp only at he
          by_cases hp : p < 1
          · simp only [hp, ↓reduceIte, m_bind_run, m_throw_run] at he; cases he
          · simp only [hp, ↓reduceIte, newPrivCond] at he
            refine ih _ b (fun c => ?_) he
            unfold World.cond; rw [getD_append_one]; split; exact ha c; split <;> rfl
      have h0_w : ∀ c, (wi.cond c).waiters = [] := fun c => by
        unfold World.cond wi
        simp only [List.getD_eq_getElem?_getD, List.getElem?_map]
        cases cl[c]? <;> rfl
      rw [m_bind_run] at e
      rcases es : newSems ss wi with ⟨w1, rs⟩; rw [es] at e
      cases rs with
      | error _ => cases e
      | ok _ =>
        dsimp only at e; rw [m_bind_run] at e
        rcases ee : newEvs nE w1 with ⟨w2, re⟩; rw [ee] at e
        cases re with
        | error _ => cases e
        | ok _ => exact hb_w bs w2 w0 (he_w nE w1 w2 (hs_w ss wi w1 h0_w es) ee) e
    · cases h
  have hths_next : ∀ t, (w0.th t).ctl = .next := by
    dsimp only [initWorld] at h
    split at h
    · rename_i w e; cases h
      let wi : World := { locks := List.replicate nL {}, conds := cl.map fun l => { lock := l },
                          ths := progs.map fun p => { rest := p } }
      have hi0 : InitLay nL cl.length wi := by
        refine ⟨by simp [wi], by simp [wi], ?_, fun _ h' => by simp [wi] at h',
          fun _ h' => by simp [wi] at h', fun _ h' => by simp [wi] at h'⟩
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
          have ⟨hi1, _, hb1, ht1, _⟩ := initLay_newSems ss wi w1 hi0 rfl rfl es
          have ⟨hi2, _, ht2, _, _⟩ := initLay_newEvs nE w1 w2 hi1 hb1 ee
          have ⟨_, ht3, _, _, _⟩ := initLay_newBars bs w2 w0 hi2 e
          intro t; unfold World.th; rw [ht3.trans (ht2.trans ht1)]
          simp only [wi, List.getD_eq_getElem?_getD, List.getElem?_map]
          cases progs[t]? <;> rfl
    · cases h
  exact ⟨hS, (fun c => by rw [hwaiters_empty]; exact List.nodup_nil),
    (fun c wl hw => by rw [hwaiters_empty] at hw; cases hw),
    (fun c wl hw => by rw [hwaiters_empty] at hw; cases hw),
    (fun t _ _ _ _ hpc => by rw [hths_next t] at hpc; cases hpc),
    (fun t _ _ _ _ _ _ hpc => by rw [hths_next t] at hpc; cases hpc),
    (fun e _ _ => hwaiters_empty _)⟩

/-! ### Compositional `SegWOk` and `ret`-induction -/

theorem wcore_waitBegin_err {nL nC nS nE nB c : Nat} {tmo : Bool} {w w1 : World} {e : Exc}
    (hW : WaiterInv nL nC nS nE nB w) (hc : c < w.conds.length)
    (he : waitBegin c tmo w = (w1, .error e)) : WCore nL nC nS nE nB w w1 := by
  have hl := hW.shape.layout.cond_lock_lt hc
  have hlt := Nat.lt_of_lt_of_le hl hW.shape.layout.locksGe
  cases hlk : (w.lock (w.cond c).lock).locked
  · rw [waitBegin_of_unlocked hlk hlt] at he; cases he; exact wcore_low_lock hW hl
  · rw [waitBegin_of_locked hlk hlt] at he; cases he

def NotWaitHd : List Pt → Prop
  | .wBlocked _ _ :: _ => False
  | .wTried _ _ :: _ => False
  | .wRestored _ _ _ _ :: _ => False
  | _ => True

theorem notWaitHd_append {k1 k2 : List Pt} (h1 : NotWaitHd k1) (h2 : NotWaitHd k2) :
    NotWaitHd (k1 ++ k2) := by
  cases k1 with
  | nil => exact h2
  | cons p _ => cases p <;> simp_all [NotWaitHd]

theorem ownWl_eq_none_of_notWaitHd {p : Park} {k : List Pt} (h : NotWaitHd k) :
    ownWl (.park p k) = none := by
  cases k with
  | nil => rfl
  | cons q _ => cases q <;> simp_all [ownWl, NotWaitHd]

def ValidTailPt (nL nC nS nE nB : Nat) : Pt → Prop
  | .withExit l => l < initLocksOf nL nS nE nB
  | .semWaited s _ _ _ => s < nS
  | .evWaited e => e < nE
  | .barEnterWaited b => b < nB
  | .barWaitForWaited b _ => b < nB
  | _ => False

theorem notWaitHd_of_validTail {nL nC nS nE nB : Nat} {k : List Pt}
    (hk : ∀ p ∈ k, ValidTailPt nL nC nS nE nB p) : NotWaitHd k := by
  cases k with
  | nil => trivial
  | cons q _ => have hq := hk q (by simp); cases q <;> simp_all [ValidTailPt, NotWaitHd]

/-- Segment postcondition: either pure `WCore` (no waiter park) or `WCore` followed by one `waitBegin`. -/
def SegWOk (nL nC nS nE nB : Nat) (w : World) (out : World × Except Exc Res) : Prop :=
  (WCore nL nC nS nE nB w out.1 ∧
    ∀ p k, out.2 = .ok (.park p k) → NotWaitHd k) ∨
  (∃ w1 c tmo p k0 tail,
    WCore nL nC nS nE nB w w1 ∧
    c < w1.conds.length ∧
    (∀ e < nE, c = nC + nS + e → (w1.ev e).flag = false) ∧
    waitBegin c tmo w1 = (out.1, .ok (p, k0)) ∧
    out.2 = .ok (.park p (k0 ++ tail)))

theorem segWOk_seg {nL nC nS nE nB : Nat} {w : World} {m : M Res}
    (h : SegWOk nL nC nS nE nB w (m w)) : SegWOk nL nC nS nE nB w (seg m w) := by
  unfold seg; rcases em : m w with ⟨w1, r⟩
  rw [em] at h
  cases r with
  | error _ =>
    rcases h with ⟨hC, _⟩ | ⟨_, _, _, _, _, _, _, _, _, _, hp⟩
    · exact Or.inl ⟨hC, fun _ _ hh => by cases hh⟩
    · cases hp
  | ok _ => exact h

theorem segWOk_trans_wcore {nL nC nS nE nB : Nat} {w w1 : World} {out : World × Except Exc Res}
    (hW : WaiterInv nL nC nS nE nB w)
    (hC : WCore nL nC nS nE nB w w1)
    (h : SegWOk nL nC nS nE nB w1 out) : SegWOk nL nC nS nE nB w out := by
  rcases h with ⟨hC2, hn⟩ | ⟨wa, c, tmo, p, k0, tail, hC2, hc, hev, hwb, hp⟩
  · exact Or.inl ⟨wcore_trans hW hC hC2, hn⟩
  · exact Or.inr ⟨wa, c, tmo, p, k0, tail, wcore_trans hW hC hC2, hc, hev, hwb, hp⟩

theorem segWOk_waitBegin {nL nC nS nE nB c : Nat} {tmo : Bool} {tail : List Pt} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hc : c < w.conds.length)
    (hev : ∀ e < nE, c = nC + nS + e → (w.ev e).flag = false) :
    SegWOk nL nC nS nE nB w
      ((waitBegin c tmo >>= fun pk => pure (Res.park pk.1 (pk.2 ++ tail))) w) := by
  rw [m_bind_run]; rcases ew : waitBegin c tmo w with ⟨w1, r⟩
  cases r with
  | error e => exact Or.inl ⟨wcore_waitBegin_err hW hc ew, fun _ _ hh => by cases hh⟩
  | ok pk =>
    rcases pk with ⟨p, k0⟩; dsimp only; rw [m_pure_run]
    exact Or.inr ⟨w, c, tmo, p, k0, tail, wcore_refl hW, hc, hev, ew, rfl⟩

theorem segWOk_barWaitFor {nL nC nS nE nB b : Nat} {idx : Int} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hb : b < nB) :
    SegWOk nL nC nS nE nB w (barWaitFor b idx w) := by
  unfold barWaitFor; rw [m_bind_run, getB_run]; dsimp only
  split
  · have hbc := (hW.shape.layout.barCond b hb).1
    have hc : (w.bar b).cond < w.conds.length := by rw [hW.shape.layout.condsLen]; omega
    exact segWOk_waitBegin hW hc (fun e he heq => by omega)
  · split <;> exact Or.inl ⟨wcore_refl hW, fun _ _ hh => by cases hh⟩

private def cBarFin (b : Nat) : M Unit := do
  let x ← getB b; setB b { x with count := x.count - 1 }; barExit b

private theorem cBarFinally_fin_eq (b : Nat) (body : M Res) (w w1 : World) (r : Except Exc Res)
    (hb : body w = (w1, r)) (hnp : ∀ p k, r ≠ .ok (.park p k)) :
    barFinally b body w = match cBarFin b w1 with
      | (w2, .ok ()) => (w2, r)
      | (w2, .error e) => (w2, .error e) := by
  unfold barFinally; rw [hb]
  cases r with
  | error _ => rfl
  | ok x => cases x with
    | oos | ret _ => rfl
    | park p k => exact absurd rfl (hnp p k)

private theorem cBarFinally_park_eq (b : Nat) (body : M Res) (w w1 : World) (p : Park) (k : List Pt)
    (hb : body w = (w1, .ok (.park p k))) :
    barFinally b body w = (w1, .ok (.park p k)) := by
  unfold barFinally; rw [hb]

theorem segWOk_barFinally_barWaitFor {nL nC nS nE nB b : Nat} {idx : Int} {r : Except Exc Val}
    {w : World} (hW : WaiterInv nL nC nS nE nB w) (hb : b < nB) :
    SegWOk nL nC nS nE nB w (barFinally b (do let _ ← rethrow r; barWaitFor b idx) w) := by
  cases r with
  | error e =>
    rw [cBarFinally_fin_eq b _ w w (.error e) rfl (fun _ _ h => by cases h)]
    have hfin : WCore nL nC nS nE nB w (cBarFin b w).1 := wcore_barFin hW hb
    rcases ef : cBarFin b w with ⟨w2, rz⟩
    rw [ef] at hfin; dsimp only at hfin ⊢
    cases rz <;> exact Or.inl ⟨hfin, fun _ _ hh => by cases hh⟩
  | ok v =>
    have hwf := segWOk_barWaitFor (idx := idx) hW hb
    have hbody : (do let _ ← rethrow (.ok v); barWaitFor b idx) w = barWaitFor b idx w := by simp [rethrow]
    rcases he : barWaitFor b idx w with ⟨w1, res⟩
    rw [he] at hwf hbody
    cases res with
    | error e =>
      rw [cBarFinally_fin_eq b _ w w1 (.error e) hbody (fun _ _ h => by cases h)]
      rcases hwf with ⟨hC, _⟩ | ⟨_, _, _, _, _, _, _, _, _, _, hp⟩
      · have hfin : WCore nL nC nS nE nB w1 (cBarFin b w1).1 := wcore_barFin (waiterInv_wcore hW hC) hb
        rcases ef : cBarFin b w1 with ⟨w2, rz⟩
        rw [ef] at hfin; dsimp only at hfin ⊢
        cases rz <;> exact Or.inl ⟨wcore_trans hW hC hfin, fun _ _ hh => by cases hh⟩
      · cases hp
    | ok x => cases x with
      | park p k' =>
        rw [cBarFinally_park_eq b _ w w1 p k' hbody]; exact hwf
      | oos =>
        rw [cBarFinally_fin_eq b _ w w1 (.ok .oos) hbody (fun _ _ h => by cases h)]
        rcases hwf with ⟨hC, _⟩ | ⟨_, _, _, _, _, _, _, _, _, _, hp⟩
        · have hfin : WCore nL nC nS nE nB w1 (cBarFin b w1).1 := wcore_barFin (waiterInv_wcore hW hC) hb
          rcases ef : cBarFin b w1 with ⟨w2, rz⟩
          rw [ef] at hfin; dsimp only at hfin ⊢
          cases rz <;> exact Or.inl ⟨wcore_trans hW hC hfin, fun _ _ hh => by cases hh⟩
        · cases hp
      | ret r' =>
        rw [cBarFinally_fin_eq b _ w w1 (.ok (.ret r')) hbody (fun _ _ h => by cases h)]
        rcases hwf with ⟨hC, _⟩ | ⟨_, _, _, _, _, _, _, _, _, _, hp⟩
        · have hfin : WCore nL nC nS nE nB w1 (cBarFin b w1).1 := wcore_barFin (waiterInv_wcore hW hC) hb
          rcases ef : cBarFin b w1 with ⟨w2, rz⟩
          rw [ef] at hfin; dsimp only at hfin ⊢
          cases rz <;> exact Or.inl ⟨wcore_trans hW hC hfin, fun _ _ hh => by cases hh⟩
        · cases hp

theorem segWOk_barEnter {nL nC nS nE nB b : Nat} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hb : b < nB) :
    SegWOk nL nC nS nE nB w (barEnter b w) := by
  unfold barEnter; rw [m_bind_run, getB_run]; dsimp only
  split
  · have hbc := (hW.shape.layout.barCond b hb).1
    have hc : (w.bar b).cond < w.conds.length := by rw [hW.shape.layout.condsLen]; omega
    exact segWOk_waitBegin hW hc (fun e he heq => by omega)
  · split
    · exact Or.inl ⟨wcore_refl hW, fun _ _ hh => by cases hh⟩
    · unfold barAfterEnter; rw [m_bind_run, getB_run]; dsimp only; rw [m_bind_run, setB_run]; dsimp only
      let w0 : World := { w with bars := w.bars.set b { w.bar b with count := (w.bar b).count + 1 } }
      have hC0 : WCore nL nC nS nE nB w w0 := wcore_setB hW (b := b) (x := { w.bar b with count := (w.bar b).count + 1 }) rfl
      have hW0 := waiterInv_wcore hW hC0
      change SegWOk nL nC nS nE nB w (barFinally b (do let x ← getB b; if (w.bar b).count + 1 == x.parties then do barRelease b; pure (.ret (.ok (.int (w.bar b).count))) else barWaitFor b (w.bar b).count) w0)
      by_cases hlast : ((w.bar b).count + 1 == (w0.bar b).parties) = true
      · have hbr := wcore_barRelease hW0 hb
        rcases er : barRelease b w0 with ⟨w1, rr⟩
        rw [er] at hbr; dsimp only at hbr
        have hbody : (do let x ← getB b; if (w.bar b).count + 1 == x.parties then do barRelease b; pure (.ret (.ok (.int (w.bar b).count))) else barWaitFor b (w.bar b).count : M Res) w0 =
            (w1, match rr with | .ok _ => .ok (.ret (.ok (.int (w.bar b).count))) | .error e => .error e) := by
          rw [m_bind_run, getB_run]; dsimp only; simp only [hlast, ↓reduceIte, m_bind_run, er]; cases rr <;> rfl
        rw [cBarFinally_fin_eq b _ w0 w1 _ hbody (fun _ _ h => by cases rr <;> cases h)]
        have hfin : WCore nL nC nS nE nB w1 (cBarFin b w1).1 := wcore_barFin (waiterInv_wcore hW0 hbr) hb
        rcases ef : cBarFin b w1 with ⟨w2, rz⟩
        rw [ef] at hfin; dsimp only at hfin ⊢
        cases rr <;> cases rz <;> exact Or.inl ⟨wcore_trans hW hC0 (wcore_trans hW0 hbr hfin), fun _ _ hh => by cases hh⟩
      · have hlast_f : ((w.bar b).count + 1 == (w0.bar b).parties) = false := Bool.eq_false_iff.mpr hlast
        have hbody_f : (do let x ← getB b; if (w.bar b).count + 1 == x.parties then do barRelease b; pure (.ret (.ok (.int (w.bar b).count))) else barWaitFor b (w.bar b).count : M Res) w0 =
            barWaitFor b (w.bar b).count w0 := by
          rw [m_bind_run, getB_run]; dsimp only; simp only [hlast_f, Bool.false_eq_true, ↓reduceIte]
        rw [show barFinally b (do let x ← getB b; if (w.bar b).count + 1 == x.parties then do barRelease b; pure (.ret (.ok (.int (w.bar b).count))) else barWaitFor b (w.bar b).count) w0 =
            barFinally b (do let _ ← rethrow (.ok Val.none); barWaitFor b (w.bar b).count) w0 by
          unfold barFinally; rw [hbody_f]; simp [rethrow]]
        exact segWOk_trans_wcore hW hC0 (segWOk_barFinally_barWaitFor (idx := (w.bar b).count) (r := .ok Val.none) hW0 hb)

theorem segWOk_semLoop {nL nC nS nE nB s : Nat} {b t e : Bool} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hs : s < nS) :
    SegWOk nL nC nS nE nB w (semLoop s b t e w) := by
  unfold semLoop; rw [m_bind_run, getS_run]; dsimp only
  split
  · split
    · exact Or.inl ⟨wcore_refl hW, fun _ _ hh => by cases hh⟩
    · split
      · exact Or.inl ⟨wcore_refl hW, fun _ _ hh => by cases hh⟩
      · have hsc := (hW.shape.layout.semCond s hs).1
        have hc : (w.sem s).cond < w.conds.length := by rw [hW.shape.layout.condsLen]; omega
        exact segWOk_waitBegin hW hc (fun ev he heq => by omega)
  · rw [m_bind_run, setS_run]; dsimp only
    exact Or.inl ⟨wcore_setS hW rfl, fun _ _ hh => by cases hh⟩

theorem segWOk_tail {nL nC nS nE nB : Nat} {p : Pt} {r : Except Exc Val} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hp : ValidTailPt nL nC nS nE nB p) :
    SegWOk nL nC nS nE nB w (resume p r w) := by
  cases p with
  | withExit l =>
    dsimp only [ValidTailPt] at hp
    dsimp only [resume]; rw [m_bind_run]
    have hC := wcore_lockRelease_low hW hp
    rcases el : lockRelease l w with ⟨w1, rz⟩; rw [el] at hC
    cases rz <;> exact Or.inl ⟨hC, fun _ _ hh => by cases hh⟩
  | semWaited s b t e =>
    dsimp only [ValidTailPt] at hp
    unfold resume; cases r with
    | error _ => exact Or.inl ⟨wcore_refl hW, fun _ _ hh => by cases hh⟩
    | ok v =>
      dsimp only [rethrow, m_pure_run]
      rw [show (pure v >>= fun _ => semLoop s b t e) w = semLoop s b t e w from rfl]
      exact segWOk_semLoop hW hp
  | evWaited _ =>
    unfold resume; exact Or.inl ⟨wcore_refl hW, fun _ _ hh => by cases hh⟩
  | barEnterWaited b =>
    dsimp only [ValidTailPt] at hp
    unfold resume; cases r with
    | error _ => exact Or.inl ⟨wcore_refl hW, fun _ _ hh => by cases hh⟩
    | ok v =>
      dsimp only [rethrow, m_pure_run]
      rw [show (pure v >>= fun _ => barEnter b) w = barEnter b w from rfl]
      exact segWOk_barEnter hW hp
  | barWaitForWaited b idx =>
    dsimp only [ValidTailPt] at hp
    exact segWOk_barFinally_barWaitFor hW hp
  | _ => exact False.elim hp

theorem segWOk_ret {nL nC nS nE nB : Nat} :
    ∀ (k : List Pt) (r : Except Exc Val) (w : World),
      WaiterInv nL nC nS nE nB w →
      (∀ p ∈ k, ValidTailPt nL nC nS nE nB p) →
      SegWOk nL nC nS nE nB w (ret k r w)
  | [], r, w, hW, _ => by
    rw [ret]; exact Or.inl ⟨wcore_refl hW, fun _ _ hh => by cases hh⟩
  | p :: k, r, w, hW, hk => by
    rw [ret]; dsimp only
    have h1 := segWOk_seg (segWOk_tail (r := r) hW (hk p (by simp)))
    rcases es : seg (resume p r) w with ⟨w1, x⟩
    rw [es] at h1
    cases x with
    | error e =>
      unfold seg at es; cases em : resume p r w with | mk _ rx => rw [em] at es; cases rx <;> simp at es
    | ok res => cases res with
      | oos =>
        rcases h1 with ⟨hC, _⟩ | ⟨_, _, _, _, _, _, _, _, _, _, hp⟩
        · exact Or.inl ⟨hC, fun _ _ hh => by cases hh⟩
        · cases hp
      | park q k1 =>
        rcases h1 with ⟨hC, hn⟩ | ⟨wa, c, tmo, q', k0, tail, hC, hc, hev, hwb, hp⟩
        · exact Or.inl ⟨hC, fun _ _ hh => by
            cases hh; exact notWaitHd_append (hn q k1 rfl) (notWaitHd_of_validTail (fun p' h' => hk p' (by simp [h'])))⟩
        · cases hp
          exact Or.inr ⟨wa, c, tmo, q, k0, tail ++ k, hC, hc, hev, hwb, by simp [List.append_assoc]⟩
      | ret r' =>
        rcases h1 with ⟨hC, _⟩ | ⟨_, _, _, _, _, _, _, _, _, _, hp⟩
        · exact segWOk_trans_wcore hW hC
            (segWOk_ret k r' w1 (waiterInv_wcore hW hC) (fun p' h' => hk p' (by simp [h'])))
        · cases hp

theorem segWOk_cons_tail {nL nC nS nE nB : Nat} {w : World} {m : M Res} {tail : List Pt}
    (hW : WaiterInv nL nC nS nE nB w)
    (h1 : SegWOk nL nC nS nE nB w (seg m w))
    (htail : ∀ p ∈ tail, ValidTailPt nL nC nS nE nB p) :
    SegWOk nL nC nS nE nB w
      (match seg m w with
       | (w', .ok (.park q k')) => (w', .ok (.park q (k' ++ tail)))
       | (w', .ok (.ret r')) => ret tail r' w'
       | (w', .ok .oos) => (w', .ok .oos)
       | (w', .error e) => (w', .error e)) := by
  rcases es : seg m w with ⟨w1, x⟩
  rw [es] at h1
  cases x with
  | error _ =>
    rcases h1 with ⟨hC, _⟩ | ⟨_, _, _, _, _, _, _, _, _, _, hp⟩
    · exact Or.inl ⟨hC, fun _ _ hh => by cases hh⟩
    · cases hp
  | ok res => cases res with
    | oos =>
      rcases h1 with ⟨hC, _⟩ | ⟨_, _, _, _, _, _, _, _, _, _, hp⟩
      · exact Or.inl ⟨hC, fun _ _ hh => by cases hh⟩
      · cases hp
    | park q k1 =>
      rcases h1 with ⟨hC, hn⟩ | ⟨wa, c, tmo, q', k0, t0, hC, hc, hev, hwb, hp⟩
      · exact Or.inl ⟨hC, fun _ _ hh => by cases hh; exact notWaitHd_append (hn q k1 rfl) (notWaitHd_of_validTail htail)⟩
      · cases hp; exact Or.inr ⟨wa, c, tmo, q, k0, t0 ++ tail, hC, hc, hev, hwb, by simp [List.append_assoc]⟩
    | ret r' =>
      rcases h1 with ⟨hC, _⟩ | ⟨_, _, _, _, _, _, _, _, _, _, hp⟩
      · exact segWOk_trans_wcore hW hC (segWOk_ret tail r' w1 (waiterInv_wcore hW hC) htail)
      · cases hp

theorem waiterInv_of_segWOk {nL nC nS nE nB t : Nat} {w : World} {wr : World × Except Exc Res}
    (hW : WaiterInv nL nC nS nE nB w) (ht : t < w.ths.length)
    (hno_old : ∀ c' wl, ownWl (w.th t).ctl = some wl → wl ∉ (w.cond c').waiters)
    (hseg : SegWOk nL nC nS nE nB w wr)
    (hS' : ShapeInv nL nC nS nE nB (finish t wr)) :
    WaiterInv nL nC nS nE nB (finish t wr) := by
  rcases hseg with ⟨hC, hn⟩ | ⟨w1, c, tmo, p, k0, tail, hC, hc, hev, hwb, hp⟩
  · have hW1 := waiterInv_wcore hW hC
    refine waiterInv_finish_noOwn (w := wr.1) hW1 (by rw [hC.1.thsEq]; exact ht) hS' ?_ ?_ rfl
    · intro c' wl ho hm
      rw [show wr.1.th t = w.th t by unfold World.th; rw [hC.1.thsEq]] at ho
      exact hno_old c' wl ho (hC.2.2.2.1 c' wl hm)
    · intro p k hpk; exact ownWl_eq_none_of_notWaitHd (hn p k hpk)
  · rcases wr with ⟨w2, r2⟩; dsimp only at hwb hp hS' ⊢; subst hp
    have hW1 := waiterInv_wcore hW hC
    refine waiterInv_waitBegin_park hW1 (by rw [hC.1.thsEq]; exact ht) hc ?_ hev hwb hS'
    intro c' wl ho hm
    rw [show w1.th t = w.th t by unfold World.th; rw [hC.1.thsEq]] at ho
    exact hno_old c' wl ho (hC.2.2.2.1 c' wl hm)

theorem segWOk_startOp {nL nC nS nE nB : Nat} {op : Op} {w : World}
    (hW : WaiterInv nL nC nS nE nB w) (hop : ValidOp nC nS nE nB op) :
    SegWOk nL nC nS nE nB w (startOp op w) := by
  cases op with
  | cAcq _ | eSet _ | eClear _ | eWait _ _ | bWait _ | bReset _ | bAbort _ =>
    exact Or.inl ⟨wcore_refl hW, fun _ _ hh => by
      simp [startOp, withLock, m_bind_run, getC_run, getE_run, getB_run, m_pure_run] at hh
      rcases hh with ⟨_, rfl⟩; trivial⟩
  | eIsSet _ | bNWaiting _ | bBroken _ =>
    exact Or.inl ⟨wcore_refl hW, fun _ _ hh => by
      simp [startOp, m_bind_run, getE_run, getB_run, m_pure_run] at hh⟩
  | sAcq _ _ _ | sRel _ _ =>
    dsimp only [startOp]; split
    · exact Or.inl ⟨wcore_refl hW, fun _ _ hh => by cases hh⟩
    · exact Or.inl ⟨wcore_refl hW, fun _ _ hh => by
        simp [withLock, m_bind_run, getS_run, getC_run, m_pure_run] at hh
        rcases hh with ⟨_, rfl⟩; trivial⟩
  | cRel c =>
    dsimp only [ValidOp] at hop
    have hc : c < w.conds.length := by rw [hW.shape.layout.condsLen]; omega
    have hl := hW.shape.layout.cond_lock_lt hc
    dsimp only [startOp]; rw [m_bind_run, getC_run]; dsimp only; rw [m_bind_run]
    have hC := wcore_lockRelease_low hW hl
    rcases el : lockRelease (w.cond c).lock w with ⟨w1, rz⟩; rw [el] at hC
    cases rz <;> exact Or.inl ⟨hC, fun _ _ hh => by cases hh⟩
  | cWait c tmo =>
    dsimp only [ValidOp] at hop
    have hc : c < w.conds.length := by rw [hW.shape.layout.condsLen]; omega
    dsimp only [startOp, condRace, m_bind_run]; split
    · exact Or.inl ⟨wcore_refl hW, fun _ _ hh => by cases hh⟩
    · simpa using segWOk_waitBegin (tail := []) hW hc (fun ev he heq => by omega)
  | cNotify c n =>
    dsimp only [ValidOp] at hop
    have hc : c < w.conds.length := by rw [hW.shape.layout.condsLen]; omega
    dsimp only [startOp, condRace, m_bind_run]; split
    · exact Or.inl ⟨wcore_refl hW, fun _ _ hh => by cases hh⟩
    · rw [m_bind_run]
      have hC := (wcore_notify hW hc (n := n)).1
      rcases en : notify c n w with ⟨w1, rz⟩; rw [en] at hC
      cases rz <;> exact Or.inl ⟨hC, fun _ _ hh => by cases hh⟩
  | cNotifyAll c =>
    dsimp only [ValidOp] at hop
    have hc : c < w.conds.length := by rw [hW.shape.layout.condsLen]; omega
    dsimp only [startOp, condRace, m_bind_run]; split
    · exact Or.inl ⟨wcore_refl hW, fun _ _ hh => by cases hh⟩
    · rw [m_bind_run]
      have hC := (wcore_notifyAll hW hc).1
      rcases en : notifyAll c w with ⟨w1, rz⟩; rw [en] at hC
      cases rz <;> exact Or.inl ⟨hC, fun _ _ hh => by cases hh⟩

theorem waiterInv_step {nL nC nS nE nB t : Nat} {w w' : World}
    (hs : step w t = some w') (hW : WaiterInv nL nC nS nE nB w) :
    WaiterInv nL nC nS nE nB w' := by
  have ht := step_t_lt hs
  have hS' := shapeInv_step hs hW.shape
  have hv := (hW.shape.validTh t ht).1
  have hrest_v := (hW.shape.validTh t ht).2
  have hlt_low : ∀ l < initLocksOf nL nS nE nB, (w.lock l).locked = false →
      ∃ w1, lockTry l { w with cur := t } = (w1, .ok true) ∧
            WCore nL nC nS nE nB w w1 ∧ (w1.lock l).locked = true := fun l hl hF => by
    refine ⟨_, lockTry_of_unlocked (w := { w with cur := t }) hF, wcore_trans hW (wcore_setCur (t := t) hW) (wcore_low_lock (waiterInv_setCur (t := t) hW) hl), ?_⟩
    show ((w.locks.set l { locked := true, holder := some t }).getD l default).locked = true
    rw [set_getD_eq _ _ _ (Nat.lt_of_lt_of_le hl hW.shape.layout.locksGe)]
  have hno_none : ∀ {w0 : World}, ownWl (w0.th t).ctl = none →
      ∀ c' wl, ownWl (w0.th t).ctl = some wl → wl ∉ (w0.cond c').waiters := by
    intro _ h _ _ ho; rw [h] at ho; cases ho
  have hstep_acq : ∀ {l : Nat} {p : Pt} {tail : List Pt},
      (w.th t).ctl = .park (.acq l) (p :: tail) →
      l < initLocksOf nL nS nE nB →
      NotWaitHd [p] →
      (∀ q ∈ tail, ValidTailPt nL nC nS nE nB q) →
      (∀ w1, (w1.lock l).locked = true → WCore nL nC nS nE nB w w1 →
        SegWOk nL nC nS nE nB w1 (resume p (.ok (.bool true)) w1)) →
      WaiterInv nL nC nS nE nB w' := by
    intro l p tail hctl hl hnw htail hres
    unfold step at hs; dsimp only at hs; rw [hctl] at hs
    change (if (w.lock l).locked then none else _) = some w' at hs
    cases hF : (w.lock l).locked with
    | true => rw [hF] at hs; cases hs
    | false =>
      rw [hF] at hs; simp only [Bool.false_eq_true, ↓reduceIte, Option.some.injEq] at hs; subst hs
      obtain ⟨w1, el, hC1, hlk1⟩ := hlt_low l hl hF
      have hW1 := waiterInv_wcore hW hC1
      have hseg_eq : seg (do let _ ← lockTry l; ret (p :: tail) (.ok (.bool true))) { w with cur := t } =
          seg (ret (p :: tail) (.ok (.bool true))) w1 := by
        unfold seg; rw [m_bind_run, el]
      rw [hseg_eq] at hS' ⊢
      have hct : SegWOk nL nC nS nE nB w1 (ret (p :: tail) (.ok (.bool true)) w1) :=
        segWOk_cons_tail hW1 (segWOk_seg (hres w1 hlk1 hC1)) htail
      have hok := segWOk_trans_wcore hW hC1 (segWOk_seg hct)
      have hno : ∀ c' wl, ownWl (w.th t).ctl = some wl → wl ∉ (w.cond c').waiters :=
        hno_none (by rw [hctl]; exact ownWl_eq_none_of_notWaitHd (by cases p <;> simp_all [NotWaitHd]))
      exact waiterInv_of_segWOk hW ht hno hok hS'
  generalize hctl : (w.th t).ctl = ctl at hv
  unfold ValidCtl at hv
  split at hv
  · -- .next
    unfold step at hs; dsimp only at hs; rw [hctl] at hs
    cases hr : (w.th t).rest with
    | nil => rw [hr] at hs; cases hs
    | cons op rest =>
      rw [hr] at hs; simp only [Option.some.injEq] at hs; subst hs
      have hW1 := waiterInv_setTh_next (w := { w with cur := t }) ht hr (waiterInv_setCur (t := t) hW)
      have hth_eq : ({ ({ w with cur := t } : World).th t with rest, op } : Th) = { rest := rest, pc := (w.th t).pc, op := op } := by
        show ({ ctl := (w.th t).ctl, rest := rest, pc := (w.th t).pc, op := op } : Th) = { ctl := .next, rest := rest, pc := (w.th t).pc, op := op }
        rw [hctl]
      rw [hth_eq] at hW1
      have hop := hrest_v op (by rw [hr]; simp)
      have hok := segWOk_seg (segWOk_startOp hW1 hop)
      have hno : ∀ c' wl, ownWl ((setTh t { rest := rest, pc := (w.th t).pc, op := op } { w with cur := t }).th t).ctl = some wl → _ :=
        hno_none (by unfold World.th setTh; rw [set_getD_eq _ _ _ ht]; rfl)
      exact waiterInv_of_segWOk hW1 (by simp [setTh, ht]) hno hok hS'
  · -- .oos
    unfold step at hs; dsimp only at hs; rw [hctl] at hs; cases hs
  · -- .park (.acq l) []
    rename_i l
    unfold step at hs; dsimp only at hs; rw [hctl] at hs
    change (if (w.lock l).locked then none else _) = some w' at hs
    cases hF : (w.lock l).locked with
    | true => rw [hF] at hs; cases hs
    | false =>
      rw [hF] at hs; simp only [Bool.false_eq_true, ↓reduceIte, Option.some.injEq] at hs; subst hs
      have hl : l < initLocksOf nL nS nE nB := by unfold initLocksOf; omega
      obtain ⟨w1, el, hC1, _⟩ := hlt_low l hl hF
      have heq : seg (do let _ ← lockTry l; ret [] (.ok (.bool true))) { w with cur := t } =
          (w1, .ok (.ret (.ok (.bool true)))) := by unfold seg; rw [m_bind_run, el]; rfl
      rw [heq] at hS' ⊢
      exact waiterInv_of_segWOk hW ht (hno_none (by rw [hctl]; rfl))
        (Or.inl ⟨hC1, fun _ _ hh => by cases hh⟩) hS'
  · rcases hv.1 with rfl; exact waiterInv_step_wBlocked hW ht hctl hs hS'
  · rcases hv.1 with rfl; exact waiterInv_step_wTried hW ht hctl hs hS'
  · -- .wRestored c wl g pend, []
    rename_i l c wl g pend
    rcases hv with ⟨hc, hl_eq, _⟩
    have hc_lt : c < w.conds.length := by rw [hW.shape.layout.condsLen]; omega
    have hl : l < initLocksOf nL nS nE nB := by rw [hl_eq]; exact hW.shape.layout.cond_lock_lt hc_lt
    unfold step at hs; dsimp only at hs; rw [hctl] at hs
    change (if (w.lock l).locked then none else _) = some w' at hs
    cases hF : (w.lock l).locked with
    | true => rw [hF] at hs; cases hs
    | false =>
      rw [hF] at hs; simp only [Bool.false_eq_true, ↓reduceIte, Option.some.injEq] at hs; subst hs
      obtain ⟨w1, el, hC1, _⟩ := hlt_low l hl hF
      have hW1 := waiterInv_wcore hW hC1
      have hctl1 : (w1.th t).ctl = .park (.acq l) [.wRestored c wl g pend] := by
        rw [show w1.th t = w.th t by unfold World.th; rw [hC1.1.thsEq], hctl]
      have ⟨hW2, hpb2, hnot2⟩ := waiterInv_removeWaiter_restored hW1 (by rw [hC1.1.thsEq]; exact ht) hctl1 (by rw [hC1.1.condsLen]; exact hc_lt)
      have heq : seg (do let _ ← lockTry l; ret [.wRestored c wl g pend] (.ok (.bool true))) { w with cur := t } =
          ((if !g then (removeWaiter c wl w1).1 else w1), .ok (.ret pend)) := by
        unfold seg; rw [m_bind_run, el]; dsimp only [ret, seg, resume, rethrow, m_bind_run, m_pure_run]
        cases g <;> simp [removeWaiter, m_bind_run, getC_run, setC_run, m_pure_run]
      rw [heq] at hS' ⊢
      refine waiterInv_finish_noOwn hW2 (by rw [hpb2.thsEq, hC1.1.thsEq]; exact ht) hS' ?_ (fun _ _ hh => by cases hh) rfl
      intro c' wl' ho
      rw [show (if !g then (removeWaiter c wl w1).1 else w1).th t = w1.th t by unfold World.th; rw [hpb2.thsEq], hctl1] at ho
      cases ho; exact hnot2 c'
  · -- .semEntered s b tmo, [.withExit l']
    rename_i l s b tmo l'
    rcases hv with ⟨hs', hl_eq, hle⟩
    exact hstep_acq hctl (by unfold initLocksOf; omega) trivial
      (fun q hq => by simp at hq; subst hq; unfold ValidTailPt initLocksOf; omega)
      (fun w1 _ hC1 => by
        dsimp only [resume, rethrow]; rw [m_bind_run, m_pure_run]; dsimp only
        exact segWOk_semLoop (waiterInv_wcore hW hC1) hs')
  · rcases hv.1 with rfl; exact waiterInv_step_wBlocked hW ht hctl hs hS'
  · rcases hv.1 with rfl; exact waiterInv_step_wTried hW ht hctl hs hS'
  · -- .wRestored, [.semWaited s b tmo e, .withExit l']
    rename_i l c wl g pend s b tmo e l'
    rcases hv with ⟨hs', hc_eq, hl_eq, hle, _⟩
    have hc_lt : c < w.conds.length := by rw [hW.shape.layout.condsLen]; omega
    have hl : l < initLocksOf nL nS nE nB := by unfold initLocksOf; omega
    unfold step at hs; dsimp only at hs; rw [hctl] at hs
    change (if (w.lock l).locked then none else _) = some w' at hs
    cases hF : (w.lock l).locked with
    | true => rw [hF] at hs; cases hs
    | false =>
      rw [hF] at hs; simp only [Bool.false_eq_true, ↓reduceIte, Option.some.injEq] at hs; subst hs
      obtain ⟨w1, el, hC1, _⟩ := hlt_low l hl hF
      have hW1 := waiterInv_wcore hW hC1
      have hctl1 : (w1.th t).ctl = .park (.acq l) [.wRestored c wl g pend, .semWaited s b tmo e, .withExit l'] := by
        rw [show w1.th t = w.th t by unfold World.th; rw [hC1.1.thsEq], hctl]
      have ⟨hW2, hpb2, hnot2⟩ := waiterInv_removeWaiter_restored hW1 (by rw [hC1.1.thsEq]; exact ht) hctl1 (by rw [hC1.1.condsLen]; exact hc_lt)
      let w2 := if !g then (removeWaiter c wl w1).1 else w1
      have heq : seg (do let _ ← lockTry l; ret [.wRestored c wl g pend, .semWaited s b tmo e, .withExit l'] (.ok (.bool true))) { w with cur := t } =
          seg (ret [.semWaited s b tmo e, .withExit l'] pend) w2 := by
        unfold seg; rw [m_bind_run, el]; dsimp only [ret, seg, resume, rethrow, m_bind_run, m_pure_run]
        cases g <;> simp [w2, removeWaiter, m_bind_run, getC_run, setC_run, m_pure_run]
      rw [heq] at hS' ⊢
      have hok := segWOk_seg (segWOk_ret [.semWaited s b tmo e, .withExit l'] pend w2 hW2
        (fun q hq => by simp at hq; rcases hq with rfl | rfl <;> unfold ValidTailPt initLocksOf <;> omega))
      exact waiterInv_of_segWOk hW2 (by rw [hpb2.thsEq, hC1.1.thsEq]; exact ht)
        (fun c' wl' ho => by
          rw [show w2.th t = w1.th t by unfold World.th; rw [hpb2.thsEq], hctl1] at ho
          cases ho; exact hnot2 c') hok hS'
  · -- .semRelEntered s n, [.withExit l']
    rename_i l s n l'
    rcases hv with ⟨hs', hl_eq, hle⟩
    exact hstep_acq hctl (by unfold initLocksOf; omega) trivial
      (fun q hq => by simp at hq; subst hq; unfold ValidTailPt initLocksOf; omega)
      (fun w1 _ hC1 => by
        have hW1 := waiterInv_wcore hW hC1
        dsimp only [resume, rethrow]; rw [m_bind_run, m_pure_run]; dsimp only; rw [m_bind_run, getS_run]; dsimp only; split
        · have hC := wcore_bsemRelBody hW1 hs' (n := n)
          rcases eb : bsemRelBody s n w1 with ⟨wa, rz⟩; rw [eb] at hC
          refine Or.inl ⟨hC, fun _ _ hh => ?_⟩
          unfold bsemRelBody at eb; rw [m_bind_run, getS_run] at eb; dsimp only at eb
          split at eb
          · rw [m_bind_run, m_throw_run] at eb; cases eb; cases hh
          · rw [m_bind_run, setS_run] at eb; dsimp only at eb; rw [m_bind_run] at eb; split at eb <;> cases eb <;> cases hh
        · have hC := wcore_semRelBody hW1 hs' (n := n)
          rcases eb : semRelBody s n w1 with ⟨wa, rz⟩; rw [eb] at hC
          refine Or.inl ⟨hC, fun _ _ hh => ?_⟩
          unfold semRelBody at eb; rw [m_bind_run, getS_run] at eb; dsimp only at eb
          rw [m_bind_run, setS_run] at eb; dsimp only at eb; rw [m_bind_run] at eb; split at eb <;> cases eb <;> cases hh)
  · -- .evSetEntered e, [.withExit l']
    rename_i l e l'
    rcases hv with ⟨he', hl_eq, hle⟩
    exact hstep_acq hctl (by unfold initLocksOf; omega) trivial
      (fun q hq => by simp at hq; subst hq; unfold ValidTailPt initLocksOf; omega)
      (fun w1 hlk1 hC1 => by
        have hW1 := waiterInv_wcore hW hC1
        rw [hl_eq] at hlk1
        dsimp only [resume, rethrow]; rw [m_bind_run, m_pure_run]; dsimp only
        have hC := wcore_evSetBody hW1 he' hlk1
        rcases eb : evSetBody e w1 with ⟨wa, rz⟩; rw [eb] at hC
        refine Or.inl ⟨hC, fun _ _ hh => ?_⟩
        unfold evSetBody at eb; rw [m_bind_run, getE_run] at eb; dsimp only at eb
        rw [m_bind_run, setE_run] at eb; dsimp only at eb; rw [m_bind_run] at eb; split at eb <;> cases eb <;> cases hh)
  · -- .evClearEntered e, [.withExit l']
    rename_i l e l'
    rcases hv with ⟨he', hl_eq, hle⟩
    exact hstep_acq hctl (by unfold initLocksOf; omega) trivial
      (fun q hq => by simp at hq; subst hq; unfold ValidTailPt initLocksOf; omega)
      (fun w1 _ hC1 => by
        have hW1 := waiterInv_wcore hW hC1
        dsimp only [resume, rethrow]; rw [m_bind_run, m_pure_run]; dsimp only
        have hC := wcore_evClearBody hW1 (e := e)
        rcases eb : evClearBody e w1 with ⟨wa, rz⟩; rw [eb] at hC
        refine Or.inl ⟨hC, fun _ _ hh => ?_⟩
        unfold evClearBody at eb; rw [m_bind_run, getE_run] at eb; dsimp only at eb
        rw [m_bind_run, setE_run] at eb; cases eb; cases hh)
  · -- .evWaitEntered e tmo, [.withExit l']
    rename_i l e tmo l'
    rcases hv with ⟨he', hl_eq, hle⟩
    exact hstep_acq hctl (by unfold initLocksOf; omega) trivial
      (fun q hq => by simp at hq; subst hq; unfold ValidTailPt initLocksOf; omega)
      (fun w1 _ hC1 => by
        have hW1 := waiterInv_wcore hW hC1
        dsimp only [resume, rethrow]; rw [m_bind_run, m_pure_run]; dsimp only
        unfold evWaitBody; rw [m_bind_run, getE_run]; dsimp only
        cases hfl : (w1.ev e).flag with
        | true => exact Or.inl ⟨wcore_refl hW1, fun _ _ hh => by cases hh⟩
        | false =>
          have hec := (hW1.shape.layout.evCond e he').1
          have hc : (w1.ev e).cond < w1.conds.length := by rw [hW1.shape.layout.condsLen]; omega
          exact segWOk_waitBegin hW1 hc (fun e' _ heq => by
            have : e' = e := by omega
            subst this; exact hfl))
  · rcases hv.1 with rfl; exact waiterInv_step_wBlocked hW ht hctl hs hS'
  · rcases hv.1 with rfl; exact waiterInv_step_wTried hW ht hctl hs hS'
  · -- .wRestored, [.evWaited e, .withExit l']
    rename_i l c wl g pend e l'
    rcases hv with ⟨he', hc_eq, hl_eq, hle, _⟩
    have hc_lt : c < w.conds.length := by rw [hW.shape.layout.condsLen]; omega
    have hl : l < initLocksOf nL nS nE nB := by unfold initLocksOf; omega
    unfold step at hs; dsimp only at hs; rw [hctl] at hs
    change (if (w.lock l).locked then none else _) = some w' at hs
    cases hF : (w.lock l).locked with
    | true => rw [hF] at hs; cases hs
    | false =>
      rw [hF] at hs; simp only [Bool.false_eq_true, ↓reduceIte, Option.some.injEq] at hs; subst hs
      obtain ⟨w1, el, hC1, _⟩ := hlt_low l hl hF
      have hW1 := waiterInv_wcore hW hC1
      have hctl1 : (w1.th t).ctl = .park (.acq l) [.wRestored c wl g pend, .evWaited e, .withExit l'] := by
        rw [show w1.th t = w.th t by unfold World.th; rw [hC1.1.thsEq], hctl]
      have ⟨hW2, hpb2, hnot2⟩ := waiterInv_removeWaiter_restored hW1 (by rw [hC1.1.thsEq]; exact ht) hctl1 (by rw [hC1.1.condsLen]; exact hc_lt)
      let w2 := if !g then (removeWaiter c wl w1).1 else w1
      have heq : seg (do let _ ← lockTry l; ret [.wRestored c wl g pend, .evWaited e, .withExit l'] (.ok (.bool true))) { w with cur := t } =
          seg (ret [.evWaited e, .withExit l'] pend) w2 := by
        unfold seg; rw [m_bind_run, el]; dsimp only [ret, seg, resume, rethrow, m_bind_run, m_pure_run]
        cases g <;> simp [w2, removeWaiter, m_bind_run, getC_run, setC_run, m_pure_run]
      rw [heq] at hS' ⊢
      have hok := segWOk_seg (segWOk_ret [.evWaited e, .withExit l'] pend w2 hW2
        (fun q hq => by simp at hq; rcases hq with rfl | rfl <;> unfold ValidTailPt initLocksOf <;> omega))
      exact waiterInv_of_segWOk hW2 (by rw [hpb2.thsEq, hC1.1.thsEq]; exact ht)
        (fun c' wl' ho => by
          rw [show w2.th t = w1.th t by unfold World.th; rw [hpb2.thsEq], hctl1] at ho
          cases ho; exact hnot2 c') hok hS'
  · -- .barWaitEntered b, [.withExit l']
    rename_i l b l'
    rcases hv with ⟨hb', hl_eq, hle⟩
    exact hstep_acq hctl (by unfold initLocksOf; omega) trivial
      (fun q hq => by simp at hq; subst hq; unfold ValidTailPt initLocksOf; omega)
      (fun w1 _ hC1 => by
        dsimp only [resume, rethrow]; rw [m_bind_run, m_pure_run]; dsimp only
        exact segWOk_barEnter (waiterInv_wcore hW hC1) hb')
  · rcases hv.1 with rfl; exact waiterInv_step_wBlocked hW ht hctl hs hS'
  · -- .wRestored, [.barEnterWaited b, .withExit l']
    rename_i l c wl g pend b l'
    rcases hv with ⟨hb', hc_eq, hl_eq, hle, _⟩
    have hc_lt : c < w.conds.length := by rw [hW.shape.layout.condsLen]; omega
    have hl : l < initLocksOf nL nS nE nB := by unfold initLocksOf; omega
    unfold step at hs; dsimp only at hs; rw [hctl] at hs
    change (if (w.lock l).locked then none else _) = some w' at hs
    cases hF : (w.lock l).locked with
    | true => rw [hF] at hs; cases hs
    | false =>
      rw [hF] at hs; simp only [Bool.false_eq_true, ↓reduceIte, Option.some.injEq] at hs; subst hs
      obtain ⟨w1, el, hC1, _⟩ := hlt_low l hl hF
      have hW1 := waiterInv_wcore hW hC1
      have hctl1 : (w1.th t).ctl = .park (.acq l) [.wRestored c wl g pend, .barEnterWaited b, .withExit l'] := by
        rw [show w1.th t = w.th t by unfold World.th; rw [hC1.1.thsEq], hctl]
      have ⟨hW2, hpb2, hnot2⟩ := waiterInv_removeWaiter_restored hW1 (by rw [hC1.1.thsEq]; exact ht) hctl1 (by rw [hC1.1.condsLen]; exact hc_lt)
      let w2 := if !g then (removeWaiter c wl w1).1 else w1
      have heq : seg (do let _ ← lockTry l; ret [.wRestored c wl g pend, .barEnterWaited b, .withExit l'] (.ok (.bool true))) { w with cur := t } =
          seg (ret [.barEnterWaited b, .withExit l'] pend) w2 := by
        unfold seg; rw [m_bind_run, el]; dsimp only [ret, seg, resume, rethrow, m_bind_run, m_pure_run]
        cases g <;> simp [w2, removeWaiter, m_bind_run, getC_run, setC_run, m_pure_run]
      rw [heq] at hS' ⊢
      have hok := segWOk_seg (segWOk_ret [.barEnterWaited b, .withExit l'] pend w2 hW2
        (fun q hq => by simp at hq; rcases hq with rfl | rfl <;> unfold ValidTailPt initLocksOf <;> omega))
      exact waiterInv_of_segWOk hW2 (by rw [hpb2.thsEq, hC1.1.thsEq]; exact ht)
        (fun c' wl' ho => by
          rw [show w2.th t = w1.th t by unfold World.th; rw [hpb2.thsEq], hctl1] at ho
          cases ho; exact hnot2 c') hok hS'
  · rcases hv.1 with rfl; exact waiterInv_step_wBlocked hW ht hctl hs hS'
  · -- .wRestored, [.barWaitForWaited b idx, .withExit l']
    rename_i l c wl g pend b idx l'
    rcases hv with ⟨hb', hc_eq, hl_eq, hle, _⟩
    have hc_lt : c < w.conds.length := by rw [hW.shape.layout.condsLen]; omega
    have hl : l < initLocksOf nL nS nE nB := by unfold initLocksOf; omega
    unfold step at hs; dsimp only at hs; rw [hctl] at hs
    change (if (w.lock l).locked then none else _) = some w' at hs
    cases hF : (w.lock l).locked with
    | true => rw [hF] at hs; cases hs
    | false =>
      rw [hF] at hs; simp only [Bool.false_eq_true, ↓reduceIte, Option.some.injEq] at hs; subst hs
      obtain ⟨w1, el, hC1, _⟩ := hlt_low l hl hF
      have hW1 := waiterInv_wcore hW hC1
      have hctl1 : (w1.th t).ctl = .park (.acq l) [.wRestored c wl g pend, .barWaitForWaited b idx, .withExit l'] := by
        rw [show w1.th t = w.th t by unfold World.th; rw [hC1.1.thsEq], hctl]
      have ⟨hW2, hpb2, hnot2⟩ := waiterInv_removeWaiter_restored hW1 (by rw [hC1.1.thsEq]; exact ht) hctl1 (by rw [hC1.1.condsLen]; exact hc_lt)
      let w2 := if !g then (removeWaiter c wl w1).1 else w1
      have heq : seg (do let _ ← lockTry l; ret [.wRestored c wl g pend, .barWaitForWaited b idx, .withExit l'] (.ok (.bool true))) { w with cur := t } =
          seg (ret [.barWaitForWaited b idx, .withExit l'] pend) w2 := by
        unfold seg; rw [m_bind_run, el]; dsimp only [ret, seg, resume, rethrow, m_bind_run, m_pure_run]
        cases g <;> simp [w2, removeWaiter, m_bind_run, getC_run, setC_run, m_pure_run]
      rw [heq] at hS' ⊢
      have hok := segWOk_seg (segWOk_ret [.barWaitForWaited b idx, .withExit l'] pend w2 hW2
        (fun q hq => by simp at hq; rcases hq with rfl | rfl <;> unfold ValidTailPt initLocksOf <;> omega))
      exact waiterInv_of_segWOk hW2 (by rw [hpb2.thsEq, hC1.1.thsEq]; exact ht)
        (fun c' wl' ho => by
          rw [show w2.th t = w1.th t by unfold World.th; rw [hpb2.thsEq], hctl1] at ho
          cases ho; exact hnot2 c') hok hS'
  · -- .barResetEntered b, [.withExit l']
    rename_i l b l'
    rcases hv with ⟨hb', hl_eq, hle⟩
    exact hstep_acq hctl (by unfold initLocksOf; omega) trivial
      (fun q hq => by simp at hq; subst hq; unfold ValidTailPt initLocksOf; omega)
      (fun w1 _ hC1 => by
        dsimp only [resume, rethrow]; rw [m_bind_run, m_pure_run]; dsimp only
        have hC := wcore_barResetBody (waiterInv_wcore hW hC1) hb'
        rcases eb : barResetBody b w1 with ⟨wa, rz⟩; rw [eb] at hC
        refine Or.inl ⟨hC, fun _ _ hh => ?_⟩
        unfold barResetBody at eb; rw [m_bind_run, getB_run] at eb; dsimp only at eb
        split at eb
        · split at eb
          · rw [m_bind_run, setB_run] at eb; dsimp only at eb; rw [m_bind_run] at eb; split at eb <;> cases eb <;> cases hh
          · split at eb
            · rw [m_bind_run, setB_run] at eb; dsimp only at eb; rw [m_bind_run] at eb; split at eb <;> cases eb <;> cases hh
            · rw [m_bind_run] at eb; split at eb <;> cases eb <;> cases hh
        · rw [m_bind_run, setB_run] at eb; dsimp only at eb; rw [m_bind_run] at eb; split at eb <;> cases eb <;> cases hh)
  · -- .barAbortEntered b, [.withExit l']
    rename_i l b l'
    rcases hv with ⟨hb', hl_eq, hle⟩
    exact hstep_acq hctl (by unfold initLocksOf; omega) trivial
      (fun q hq => by simp at hq; subst hq; unfold ValidTailPt initLocksOf; omega)
      (fun w1 _ hC1 => by
        dsimp only [resume, rethrow]
        rw [m_bind_run, m_pure_run]; dsimp only; rw [m_bind_run]
        have hC := wcore_barBreak (waiterInv_wcore hW hC1) hb'
        rcases eb : barBreak b w1 with ⟨wa, rz⟩
        rw [eb] at hC; cases rz <;> exact Or.inl ⟨hC, fun _ _ hh => by cases hh⟩)
  · exact False.elim hv

theorem waiterInv_reach {nL nC nS nE nB : Nat} {w0 w : World}
    (h0 : WaiterInv nL nC nS nE nB w0) (h : Reach w0 w) : WaiterInv nL nC nS nE nB w := by
  induction h with
  | refl => exact h0
  | step _ _ hs ih => exact waiterInv_step hs ih

theorem condNotifyExact_proven : CondNotifyExact := by
  intro nL cl ss nE bs progs w0 w hv hi hr
  have hW := waiterInv_reach (waiterInv_init hv hi) hr
  refine ⟨fun c => ⟨hW.nodup c, hW.locked c⟩, ?_⟩
  intro t c n rest w' hctl hrest hlk hhold hs
  have ht := step_t_lt hs
  have hop := (hW.shape.validTh t ht).2 (.cNotify c n) (by rw [hrest]; simp)
  have hc : c < w.conds.length := by rw [hW.shape.layout.condsLen]; simp [ValidOp] at hop; omega
  let w1 := setTh t { rest := rest, pc := (w.th t).pc, op := .cNotify c n } { w with cur := t }
  have hlk1 : (w1.lock (w1.cond c).lock).locked = true := hlk
  have hhold1 : (w1.lock (w1.cond c).lock).holder = some w1.cur := hhold
  have hwl : ∀ wl ∈ (w1.cond c).waiters,
      initLocksOf nL w0.sems.length w0.evs.length w0.bars.length ≤ wl ∧ wl < w1.locks.length ∧ (w1.lock wl).locked = true :=
    fun wl hw => ⟨(waiter_bounds hW hw).1, (waiter_bounds hW hw).2, hW.locked c wl hw⟩
  obtain ⟨w2, hnl, hc2, hl2, hlk2, _, _, _, _, hth2, _, hlg2⟩ :=
    notifyLoop_exact (w1.cond c).waiters.length n w1 (initLocksOf nL w0.sems.length w0.evs.length w0.bars.length)
      hc (hW.nodup c) hwl (Nat.le_refl _)
  have hw1_conds : w1.conds = w.conds := rfl
  have hw1_cond : w1.cond c = w.cond c := rfl
  have hcr : condRace c w1 = (w1, .ok false) := by
    unfold condRace; dsimp only; simp [hlk1, hhold1]
  have hnot : notify c n w1 = (w2, .ok ()) := by
    unfold notify; rw [m_bind_run, isOwned_of_locked hlk1]
    simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, m_bind_run, getC_run]
    exact hnl
  have hw'_eq : w' = finish t (w2, .ok (.ret (.ok .none))) := by
    unfold step at hs; dsimp only at hs; rw [hctl, hrest] at hs; simp only [Option.some.injEq] at hs; rw [← hs]
    congr 1
    have hso : startOp (.cNotify c n) w1 = (w2, .ok (.ret (.ok .none))) := by
      dsimp only [startOp]; rw [m_bind_run, hcr]; simp only [Bool.false_eq_true, ↓reduceIte, m_bind_run, hnot]; rfl
    change seg (startOp (.cNotify c n)) w1 = (w2, .ok (.ret (.ok .none)))
    unfold seg; rw [hso]
  rw [hw'_eq]
  refine ⟨?_, ?_, ?_, ?_⟩
  · show (w2.cond c).waiters = _
    unfold World.cond; rw [hc2, hw1_conds, set_getD_eq _ _ _ hc]; rfl
  · intro x hx
    show (w2.lock x).locked = false
    rw [hlk2 x]; rw [hw1_cond]; simp [hx]
  · intro x hx
    show (w2.lock x).locked = true
    have hnd : (w1.cond c).waiters.Nodup := hW.nodup c
    have hnot_tk : x ∉ (w1.cond c).waiters.take (min n.toNat (w1.cond c).waiters.length) := fun htk => by
      have := List.take_append_drop (min n.toNat (w1.cond c).waiters.length) (w1.cond c).waiters
      rw [← this] at hnd; exact (List.nodup_append.mp hnd).2.2 x htk x hx rfl
    rw [hlk2 x]; simp only [hnot_tk, ↓reduceIte]
    exact hW.locked c x (List.mem_of_mem_drop hx)
  · unfold finish setTh; dsimp only [World.th]; rw [hlg2, hth2]
    have hth1 : w1.th t = { rest := rest, pc := (w.th t).pc, op := .cNotify c n } := by
      unfold w1 World.th setTh; rw [set_getD_eq _ _ _ ht]
    have hlg1 : w1.log = w.log := rfl
    rw [hlg1, show w1.ths.getD t default = w1.th t from rfl, hth1]
    simp [World.th, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem ht]

theorem condWakeup_proven : CondWakeup := by
  intro nL cl ss nE bs progs w0 w hv hi hr t c wl k _ hctl
  have hW := waiterInv_reach (waiterInv_init hv hi) hr
  have ht : t < w.ths.length := by
    by_cases hlt : t < w.ths.length
    · exact hlt
    · have : w.th t = default := by
        unfold World.th; simp [List.getD_eq_getElem?_getD, List.getElem?_eq_none (by omega : w.ths.length ≤ t)]
      rw [this] at hctl; cases hctl
  exact hW.blockedIff t ht c wl k hctl

theorem eventWakeup_proven : EventWakeup := by
  intro nL cl ss nE bs progs w0 w hv hi hr e he hf
  have hW := waiterInv_reach (waiterInv_init hv hi) hr
  have he' : e < w0.evs.length := by
    rw [hW.shape.layout.evsLen] at he
    rw [(shapeInv_init hv hi).layout.evsLen]; exact he
  have hec := (hW.shape.layout.evCond e he').1
  have hnil : (w.cond (w.ev e).cond).waiters = [] := by
    rw [hec]; exact hW.evClear e he' hf
  refine ⟨hnil, ?_⟩
  intro t wl k hctl
  have ht : t < w.ths.length := by
    by_cases hlt : t < w.ths.length
    · exact hlt
    · have : w.th t = default := by
        unfold World.th; simp [List.getD_eq_getElem?_getD, List.getElem?_eq_none (by omega : w.ths.length ≤ t)]
      rw [this] at hctl; cases hctl
  have hiff := hW.blockedIff t ht (w.ev e).cond wl k hctl
  rw [hnil] at hiff
  cases hl : (w.lock wl).locked
  · rfl
  · exact absurd (hiff.mp hl) (List.not_mem_nil)

end PyLean.ThreadingPrims
