import PyLean.Pickle.DecBytesFrame

/-!
Top-level narrow twin agreement (`LoadsTwinsNarrow`) for `pickle.loads` vs
`pickle._loads`: combines the 39 exact `HSim` opcode lemmas, `sim_binput` /
`sim_longBinput`, and the 12 weak-simulation lemmas from `DecBytesFrame.lean`
across the paired 53-entry dispatch table, threading `MemoOk` across `pyLoop`.
-/

namespace PyLean.Pickle

open PyLean

/-! ## `MemoOk` and `KeepsMemo` invariants -/

/-- Memo keys are valid `Py_ssize_t` indices, and `memo.length` grows by at most 1 per loop step. -/
def MemoOk (fuel : Nat) (p : PySt) : Prop :=
  (¬ Doom p → ∀ kv ∈ p.memo, 0 ≤ kv.1 ∧ kv.1 ≤ ssizeMax) ∧ p.memo.length + fuel ≤ p.inp.length + 1

/-- A Python unpickler action preserves `memo` and `inp` whenever it succeeds. -/
def KeepsMemo {α : Type} (m : PyM α) : Prop :=
  ∀ p a p', m.run p = .ok (a, p') → p'.memo = p.memo ∧ p'.inp = p.inp

private theorem km_pure {α : Type} (a : α) : KeepsMemo (pure a) := by
  intro p _ p' h; cases h; exact ⟨rfl, rfl⟩

private theorem km_bind {α β : Type} {m : PyM α} {f : α → PyM β}
    (hm : KeepsMemo m) (hf : ∀ a, KeepsMemo (f a)) : KeepsMemo (m >>= f) := by
  intro p b p' h
  rw [pyRun_bind] at h
  cases h1 : m.run p with
  | error _ => rw [h1] at h; cases h
  | ok r =>
    obtain ⟨a, p1⟩ := r
    rw [h1] at h
    have ⟨h1m, h1i⟩ := hm p a p1 h1
    have ⟨h2m, h2i⟩ := hf a p1 b p' h
    exact ⟨h2m.trans h1m, h2i.trans h1i⟩

private theorem km_throw {α : Type} (e : PyExc) : KeepsMemo (pyThrow e : PyM α) := by
  intro _ _ _ h; cases h

private theorem km_lift {α : Type} (r : Py α) : KeepsMemo (pyLift r) := by
  intro p a p' h
  cases r with
  | error _ => cases h
  | ok x => cases h; exact ⟨rfl, rfl⟩

private theorem km_get : KeepsMemo (get : PyM PySt) := by
  intro _ _ _ h; cases h; exact ⟨rfl, rfl⟩

private theorem km_modify {f : PySt → PySt} (hm : ∀ s, (f s).memo = s.memo)
    (hi : ∀ s, (f s).inp = s.inp) : KeepsMemo (modify f : PyM Unit) := by
  intro p _ p' h; cases h; exact ⟨hm p, hi p⟩

private theorem km_ite {α : Type} (c : Prop) [Decidable c] {t e : PyM α}
    (ht : KeepsMemo t) (he : KeepsMemo e) : KeepsMemo (if c then t else e) := by
  by_cases hc : c <;> simp [hc, ht, he]

private theorem km_discard {α : Type} {m : PyM α} (hm : KeepsMemo m) : KeepsMemo (discard m) :=
  km_bind hm (fun _ => km_pure _)

private theorem km_fileRead (n : Nat) : KeepsMemo (fileRead n) := by
  intro p a p' h; rw [fileRead_run] at h; cases h; exact ⟨rfl, rfl⟩

private theorem km_fileReadline : KeepsMemo fileReadline := by
  intro p a p' h; rw [fileReadline_run] at h; cases h; exact ⟨rfl, rfl⟩

private theorem km_read (n : Nat) : KeepsMemo (pyRead n) := by
  intro p a p' h
  cases hf : p.frame with
  | none => rw [read_none p hf, fileRead_run] at h; cases h; exact ⟨rfl, rfl⟩
  | some fr =>
    obtain ⟨f, fp⟩ := fr
    by_cases hl : ((f.drop fp).take n).length = n
    · rw [read_frame_ok p f fp n hf hl] at h; cases h; exact ⟨rfl, rfl⟩
    · by_cases hd : (f.drop fp).take n = []
      · have hn : n ≠ 0 := by intro h0; subst h0; simp at hl
        rw [read_frame_empty p f fp n hf hd hn, fileRead_run] at h; cases h; exact ⟨rfl, rfl⟩
      · have := List.length_take_le n (f.drop fp)
        obtain ⟨e, he⟩ := read_frame_short p f fp n hf hd (by omega)
        rw [he] at h; cases h

private theorem km_readline : KeepsMemo pyReadline := by
  intro p a p' h
  cases hf : p.frame with
  | none => rw [pyReadline_none p hf, fileReadline_run] at h; cases h; exact ⟨rfl, rfl⟩
  | some fr =>
    obtain ⟨f, fp⟩ := fr
    cases hi : (f.drop fp).findIdx? (· == nl) with
    | some i => rw [pyReadline_found p f fp i hf hi] at h; cases h; exact ⟨rfl, rfl⟩
    | none =>
      by_cases hr : f.drop fp = []
      · rw [pyReadline_empty p f fp hf hr, fileReadline_run] at h; cases h; exact ⟨rfl, rfl⟩
      · obtain ⟨e, he⟩ := pyReadline_nonl p f fp hf hr hi
        rw [he] at h; cases h

private theorem km_read1 : KeepsMemo pyRead1 := by
  unfold pyRead1
  refine km_bind (km_read 1) (fun d => ?_)
  cases d with
  | nil => exact km_throw _
  | cons _ _ => exact km_pure _

private theorem km_unpack (k : Nat) : KeepsMemo (pyUnpack k) :=
  km_bind (km_read k) (fun _ => km_ite _ (km_pure _) (km_throw _))

private theorem km_push (v : DV) : KeepsMemo (push v) :=
  km_modify (fun _ => rfl) (fun _ => rfl)

private theorem km_setHeap (hp : Heap) : KeepsMemo (setHeap hp) :=
  km_modify (fun _ => rfl) (fun _ => rfl)

private theorem km_alloc (o : HObj) : KeepsMemo (pyAlloc o) := by
  intro p a p' h
  unfold pyAlloc at h
  rw [pyRun_get_bind] at h
  cases h
  exact ⟨rfl, rfl⟩

private theorem km_pop : KeepsMemo pyPop := by
  intro p a p' h
  cases hs : p.stack with
  | nil => obtain ⟨e, _, he⟩ := pyPop_err hs; rw [he] at h; cases h
  | cons v r => rw [pyPop_ok hs] at h; cases h; exact ⟨rfl, rfl⟩

private theorem km_top : KeepsMemo pyTop := by
  intro p a p' h
  cases hs : p.stack with
  | nil => obtain ⟨e, _, he⟩ := pyTop_err hs; rw [he] at h; cases h
  | cons v r => rw [pyTop_ok hs] at h; cases h; exact ⟨rfl, rfl⟩

private theorem km_popMark : KeepsMemo pyPopMark := by
  intro p a p' h
  cases hm : p.metastack with
  | nil => obtain ⟨e, _, he⟩ := pyPopMark_err hm; rw [he] at h; cases h
  | cons m r => rw [pyPopMark_ok hm] at h; cases h; exact ⟨rfl, rfl⟩

private theorem km_memoGet (i : Int) : KeepsMemo (memoGetPy i) := by
  intro p a p' h
  unfold memoGetPy at h
  rw [pyRun_get_bind] at h
  cases hlook : p.memo.lookup i with
  | none => rw [hlook] at h; cases h
  | some v =>
    rw [hlook] at h
    exact km_bind (km_push v) (fun _ => km_pure v) p a p' h

private theorem km_readFrame (n : Nat) : KeepsMemo (pyReadFrame n) := by
  intro p a p' h
  unfold pyReadFrame at h
  rw [pyRun_bind, chunkedFileRead_run, fileRead_run] at h
  dsimp only at h
  by_cases hlt : ((p.inp.drop p.pos).take n).length < n
  · simp only [hlt, ite_true] at h; cases h
  · simp only [hlt, ite_false] at h; cases h; exact ⟨rfl, rfl⟩

private theorem km_startFrame (n : Nat) : KeepsMemo (pyStartFrame n) := by
  intro p a p' h
  unfold pyStartFrame at h
  rw [pyRun_get_bind] at h
  cases hf : p.frame with
  | none => rw [hf] at h; exact km_readFrame n p a p' h
  | some fr =>
    obtain ⟨f, fp⟩ := fr
    rw [hf] at h; dsimp only at h
    rw [pyRun_bind] at h
    by_cases hlt : fp < f.length
    · rw [if_pos hlt] at h; cases h
    · rw [if_neg hlt] at h
      have ⟨hm, hi⟩ := km_readFrame n { p with frame := some (f, f.length) } a p' h
      exact ⟨hm, hi⟩

private theorem km_readinto (n : Nat) : KeepsMemo (pyReadinto n) := by
  intro p a p' h
  unfold pyReadinto at h
  rw [pyRun_get_bind] at h
  cases hf : p.frame with
  | none =>
    rw [hf] at h
    rw [pyRun_bind, fileRead_run] at h; cases h; exact ⟨rfl, rfl⟩
  | some fr =>
    obtain ⟨f, fp⟩ := fr
    rw [hf] at h
    rw [pyRun_bind] at h
    by_cases h1 : ((f.drop fp).take n).length = 0 ∧ n ≠ 0
    · rw [if_pos h1] at h
      simp only [StateT.run, Bind.bind, StateT.bind, Except.bind, set, MonadStateOf.set, StateT.set,
        modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, pure, Except.pure, StateT.pure,
        fileRead, get, getThe, MonadStateOf.get, StateT.get] at h
      cases h; exact ⟨rfl, rfl⟩
    · rw [if_neg h1] at h
      by_cases h2 : ((f.drop fp).take n).length < n
      · rw [if_pos h2] at h; cases h
      · rw [if_neg h2] at h; cases h; exact ⟨rfl, rfl⟩

private theorem km_bytearrayLoop : ∀ fuel size cursize b, KeepsMemo (bytearrayLoop fuel size cursize b)
  | 0, _, _, _ => km_pure _
  | fuel + 1, size, cursize, b =>
    km_ite _ (km_bind (km_read _) (fun _ => km_bytearrayLoop fuel size _ _)) (km_pure _)

private theorem doom_mono {h : PyM Unit} (hk : Keeps h) {p p' : PySt}
    (hd : Doom p) (hr : h.run p = .ok ((), p')) : Doom p' := hk p () p' hd hr

private theorem cReadline_doom {p : PySt} {c : CSt} (h : DR p c) (hd : Doom p) :
    ∃ e, cReadline.run c = .error e := by
  have hrr := h.rr
  have hpos_eof : p.inp.length ≤ p.pos := hd.1
  cases hf : p.frame with
  | none =>
    simp only [RR, hf] at hrr; obtain ⟨hfe, hidx, hil, _⟩ := hrr
    have hdrop : (c.inp.drop c.idx).take (c.inputLen - c.idx) = [] := by
      have : c.inputLen - c.idx = 0 := by omega
      simp [this]
    have hnf : ((c.inp.drop c.idx).take (c.inputLen - c.idx)).findIdx? (· == nl) = none := by simp [hdrop]
    obtain ⟨e, _, he⟩ := cReadline_nf_noframe c hnf hfe
    exact ⟨e, he⟩
  | some fr =>
    obtain ⟨f, fp⟩ := fr
    simp only [RR, hf] at hrr; obtain ⟨hfp, _, hA | hB⟩ := hrr
    · obtain ⟨hfe, hfl, hidx, hil, hsv, _⟩ := hA
      have hfd : f.length ≤ fp := by have := hd.2; unfold FrameDone at this; rw [hf] at this; exact this
      have h1 : (c.inp.drop c.idx).take (c.inputLen - c.idx) = [] := by
        have : c.inputLen - c.idx = 0 := by omega
        simp [this]
      have hnf : ((c.inp.drop c.idx).take (c.inputLen - c.idx)).findIdx? (· == nl) = none := by simp [h1]
      have he := cReadline_leave c p.pos hnf hfe (by omega)
      have h2 : (c.inp.drop c.idx).take (c.savedInputLen - c.idx) = [] := by
        have : c.savedInputLen - c.idx = 0 := by omega
        simp [this]
      have hnf2 : ((c.inp.drop c.idx).take (c.savedInputLen - c.idx)).findIdx? (· == nl) = none := by simp [h2]
      rw [hnf2] at he
      exact ⟨truncated, he⟩
    · obtain ⟨hfpe, hfe, hidx, hil⟩ := hB
      have hdrop : (c.inp.drop c.idx).take (c.inputLen - c.idx) = [] := by
        have : c.inputLen - c.idx = 0 := by omega
        simp [this]
      have hnf : ((c.inp.drop c.idx).take (c.inputLen - c.idx)).findIdx? (· == nl) = none := by simp [hdrop]
      obtain ⟨e, _, he⟩ := cReadline_nf_noframe c hnf hfe
      exact ⟨e, he⟩

private theorem km_to_memoOk {h : PyM Unit} (hkm : KeepsMemo h) {fuel : Nat} {p p' : PySt}
    (hm : MemoOk (fuel + 1) p) (hr : h.run p = .ok ((), p'))
    (hnd : ¬ Doom p' → ¬ Doom p) : MemoOk fuel p' := by
  have ⟨hme, hin⟩ := hkm p () p' hr
  exact ⟨fun hd' => by rw [hme]; exact hm.1 (hnd hd'), by rw [hme, hin]; have := hm.2; omega⟩

private theorem memoPutPy_ok {fuel : Nat} {p p' : PySt} {k : Int} {v : DV}
    (hm : MemoOk (fuel + 1) p) (hnd : ¬ Doom p) (hk : 0 ≤ k ∧ k ≤ ssizeMax)
    (hr : (memoPutPy k v).run p = .ok ((), p')) : MemoOk fuel p' := by
  unfold memoPutPy at hr
  cases hr
  by_cases hany : p.memo.any (·.1 == k) = true
  · simp only [hany, ite_true]
    refine ⟨?_, ?_⟩
    · intro _ kv hkv
      obtain ⟨kv0, hkv0, rfl⟩ := List.mem_map.mp hkv
      by_cases heq : kv0.1 == k
      · simp only [heq, ite_true]; exact hk
      · simp only [heq, Bool.false_eq_true, ite_false]; exact hm.1 hnd kv0 hkv0
    · dsimp only; rw [List.length_map]; have := hm.2; omega
  · simp only [hany, Bool.false_eq_true, ite_false]
    refine ⟨?_, ?_⟩
    · intro _ kv hkv
      rcases List.mem_append.mp hkv with h1 | h2
      · exact hm.1 hnd kv h1
      · simp only [List.mem_singleton] at h2; subst h2; exact hk
    · dsimp only; rw [List.length_append, List.length_singleton]; have := hm.2; omega

private theorem leNat_4_le_ssizeMax {b : Bytes} (hl : b.length = 4) : (leNat b : Int) ≤ ssizeMax := by
  cases b with
  | nil => simp at hl
  | cons b0 r1 => cases r1 with
    | nil => simp at hl
    | cons b1 r2 => cases r2 with
      | nil => simp at hl
      | cons b2 r3 => cases r3 with
        | nil => simp at hl
        | cons b3 r4 => cases r4 with
          | cons _ _ => simp at hl
          | nil =>
            have := b0.toNat_lt; have := b1.toNat_lt; have := b2.toNat_lt; have := b3.toNat_lt
            simp only [leNat, ssizeMax]; omega

private theorem read1_singleton {p p1 : PySt} {d : Bytes}
    (hq : (pyRead 1).run p = .ok (d, p1)) : d = [] ∨ ∃ b, d = [b] := by
  have hle : d.length ≤ 1 := by
    cases hf : p.frame with
    | none => rw [read_none p hf, fileRead_run] at hq; cases hq; exact List.length_take_le 1 _
    | some fr =>
      obtain ⟨f, fp⟩ := fr
      by_cases hl : ((f.drop fp).take 1).length = 1
      · rw [read_frame_ok p f fp 1 hf hl] at hq; cases hq; exact List.length_take_le 1 _
      · by_cases hd : (f.drop fp).take 1 = []
        · rw [read_frame_empty p f fp 1 hf hd (by decide), fileRead_run] at hq
          cases hq; exact List.length_take_le 1 _
        · have := List.length_take_le 1 (f.drop fp)
          obtain ⟨e, he⟩ := read_frame_short p f fp 1 hf hd (by omega)
          rw [he] at hq; cases hq
  cases d with
  | nil => exact Or.inl rfl
  | cons b r =>
    cases r with
    | nil => exact Or.inr ⟨b, rfl⟩
    | cons _ _ => simp at hle

private theorem memoOk_put {fuel : Nat} {p p' : PySt} (hm : MemoOk (fuel + 1) p)
    (hno : ¬ Hazard oPUT p) (hr : pyLoadPut.run p = .ok ((), p')) : MemoOk fuel p' := by
  unfold pyLoadPut at hr
  rw [pyRun_bind] at hr
  cases hrl : pyReadline.run p with
  | error _ => rw [hrl] at hr; cases hr
  | ok r1 =>
    obtain ⟨line, p1⟩ := r1
    rw [hrl] at hr; dsimp only at hr
    rw [pyRun_bind] at hr
    cases hi : pyIntOfBytes line.dropLast with
    | error e =>
      rw [hi, show (pyLift (.error e) : PyM Int).run p1 = .error e from rfl] at hr; cases hr
    | ok v =>
      rw [hi, show (pyLift (.ok v) : PyM Int).run p1 = .ok (v, p1) from rfl] at hr; dsimp only at hr
      by_cases hneg : v < 0
      · rw [if_pos hneg] at hr; cases hr
      · rw [if_neg hneg, pyRun_bind] at hr
        cases ht : pyTop.run p1 with
        | error _ => rw [ht] at hr; cases hr
        | ok r2 =>
          obtain ⟨x, p2⟩ := r2
          rw [ht] at hr; dsimp only at hr
          have ⟨h1m, h1i⟩ := km_readline p line p1 hrl
          have ⟨h2m, h2i⟩ := km_top p1 x p2 ht
          have hlen_ok : p'.memo.length + fuel ≤ p'.inp.length + 1 := by
            unfold memoPutPy at hr; cases hr
            dsimp only
            simp only [h2m, h1m, h2i, h1i]
            by_cases hany : p.memo.any (·.1 == v) = true
            · simp only [hany, ite_true, List.length_map]; have := hm.2; omega
            · simp only [hany, Bool.false_eq_true, ite_false, List.length_append, List.length_singleton]
              have := hm.2; omega
          refine ⟨fun hnd' => ?_, hlen_ok⟩
          have hnd2 : ¬ Doom p2 := fun hd2 => hnd' (keeps_memoPut v x p2 () p' hd2 hr)
          have hnd1 : ¬ Doom p1 := fun hd1 => hnd2 (keeps_top p1 x p2 hd1 ht)
          have hnd0 : ¬ Doom p := fun hd0 => hnd1 (keeps_readline p line p1 hd0 hrl)
          have hne : ∃ body, line = body ++ [nl] := by
            cases hf : p.frame with
            | none =>
              rw [pyReadline_none p hf, fileReadline_run] at hrl
              cases hrl
              cases hf2 : (p.inp.drop p.pos).findIdx? (· == nl) with
              | some i =>
                obtain ⟨b, hb, _⟩ := take_succ_body hf2
                exact ⟨b, hb⟩
              | none =>
                exfalso; apply hnd1
                simp only [hf2, Doom, FrameDone, hf, List.length_drop, and_true]; omega
            | some fr =>
              obtain ⟨f, fp⟩ := fr
              cases hf2 : (f.drop fp).findIdx? (· == nl) with
              | some i =>
                rw [pyReadline_found p f fp i hf hf2] at hrl; cases hrl
                obtain ⟨b, hb, _⟩ := take_succ_body hf2
                exact ⟨b, hb⟩
              | none =>
                by_cases hrem : f.drop fp = []
                · rw [pyReadline_empty p f fp hf hrem, fileReadline_run] at hrl; cases hrl
                  cases hf2' : (p.inp.drop p.pos).findIdx? (· == nl) with
                  | some i =>
                    obtain ⟨b, hb, _⟩ := take_succ_body hf2'
                    exact ⟨b, hb⟩
                  | none =>
                    exfalso; apply hnd1
                    simp only [hf2', Doom, FrameDone, List.length_drop, and_true]; omega
                · obtain ⟨e, he⟩ := pyReadline_nonl p f fp hf hrem hf2; rw [he] at hrl; cases hrl
          have hle : v ≤ ssizeMax := by
            by_cases hgt : v > ssizeMax
            · have hpk : peekLine p = some line := by unfold peekLine; rw [hrl]
              obtain ⟨body, rfl⟩ := hne
              simp only [List.dropLast_concat] at hi
              exact absurd (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, body, v, hpk, hi, hgt⟩)))) hno
            · omega
          have hm2 : MemoOk (fuel + 1) p2 :=
            ⟨fun _ => by rw [h2m, h1m]; exact hm.1 hnd0, by rw [h2m, h1m, h2i, h1i]; exact hm.2⟩
          exact (memoPutPy_ok hm2 hnd2 ⟨by omega, hle⟩ hr).1 hnd'

private theorem memoOk_binput {fuel : Nat} {p p' : PySt} (hm : MemoOk (fuel + 1) p)
    (hr : pyLoadBinput.run p = .ok ((), p')) : MemoOk fuel p' := by
  unfold pyLoadBinput at hr
  rw [pyRun_bind] at hr
  cases hr1 : pyRead1.run p with
  | error _ => rw [hr1] at hr; cases hr
  | ok r1 =>
    obtain ⟨i, p1⟩ := r1
    rw [hr1] at hr; dsimp only at hr
    rw [pyRun_bind] at hr
    cases ht : pyTop.run p1 with
    | error _ => rw [ht] at hr; cases hr
    | ok r2 =>
      obtain ⟨v, p2⟩ := r2
      rw [ht] at hr; dsimp only at hr
      have hilt : i < 256 := by
        unfold pyRead1 at hr1; rw [pyRun_bind] at hr1
        cases hrd : (pyRead 1).run p with
        | error _ => rw [hrd] at hr1; cases hr1
        | ok rd =>
          obtain ⟨d, pd⟩ := rd
          rw [hrd] at hr1; dsimp only at hr1
          cases d with
          | nil => cases hr1
          | cons b _ => cases hr1; exact b.toNat_lt
      have ⟨h1m, h1i⟩ := km_read1 p i p1 hr1
      have ⟨h2m, h2i⟩ := km_top p1 v p2 ht
      have hm2 : MemoOk (fuel + 1) p2 :=
        ⟨fun hd2 => by rw [h2m, h1m]; exact hm.1 (fun hd0 => hd2 (keeps_top _ _ _ (keeps_read1 _ _ _ hd0 hr1) ht)),
         by rw [h2m, h1m, h2i, h1i]; exact hm.2⟩
      refine ⟨fun hnd' => ?_, ?_⟩
      · have hnd2 : ¬ Doom p2 := fun hd2 => hnd' (keeps_memoPut _ _ _ _ _ hd2 hr)
        exact (memoPutPy_ok hm2 hnd2 ⟨by omega, by unfold ssizeMax; omega⟩ hr).1 hnd'
      · unfold memoPutPy at hr; cases hr; dsimp only
        rw [h2m, h1m, h2i, h1i]
        by_cases hany : p.memo.any (·.1 == (i : Int)) = true
        · rw [if_pos hany, List.length_map]; have := hm.2; omega
        · rw [if_neg hany, List.length_append, List.length_singleton]; have := hm.2; omega

private theorem memoOk_longBinput {fuel : Nat} {p p' : PySt} (hm : MemoOk (fuel + 1) p)
    (hr : pyLoadLongBinput.run p = .ok ((), p')) : MemoOk fuel p' := by
  unfold pyLoadLongBinput at hr
  rw [pyRun_bind] at hr
  cases hu : (pyUnpack 4).run p with
  | error _ => rw [hu] at hr; cases hr
  | ok r1 =>
    obtain ⟨b, p1⟩ := r1
    rw [hu] at hr; dsimp only at hr
    rw [pyRun_bind] at hr
    cases ht : pyTop.run p1 with
    | error _ => rw [ht] at hr; cases hr
    | ok r2 =>
      obtain ⟨v, p2⟩ := r2
      rw [ht] at hr; dsimp only at hr
      have hbl : b.length = 4 := by
        unfold pyUnpack at hu; rw [pyRun_bind] at hu
        cases hrd : (pyRead 4).run p with
        | error _ => rw [hrd] at hu; cases hu
        | ok rd =>
          obtain ⟨d, pd⟩ := rd; rw [hrd] at hu; dsimp only at hu
          by_cases hl : d.length = 4
          · rw [if_pos hl] at hu; cases hu; exact hl
          · rw [if_neg hl] at hu; cases hu
      have ⟨h1m, h1i⟩ := km_unpack 4 p b p1 hu
      have ⟨h2m, h2i⟩ := km_top p1 v p2 ht
      have hm2 : MemoOk (fuel + 1) p2 :=
        ⟨fun hd2 => by rw [h2m, h1m]; exact hm.1 (fun hd0 => hd2 (keeps_top _ _ _ (keeps_unpack _ _ _ _ hd0 hu) ht)),
         by rw [h2m, h1m, h2i, h1i]; exact hm.2⟩
      refine ⟨fun hnd' => ?_, ?_⟩
      · have hnd2 : ¬ Doom p2 := fun hd2 => hnd' (keeps_memoPut _ _ _ _ _ hd2 hr)
        exact (memoPutPy_ok hm2 hnd2 ⟨Int.natCast_nonneg _, leNat_4_le_ssizeMax hbl⟩ hr).1 hnd'
      · unfold memoPutPy at hr; cases hr; dsimp only
        rw [h2m, h1m, h2i, h1i]
        by_cases hany : p.memo.any (·.1 == (leNat b : Int)) = true
        · rw [if_pos hany, List.length_map]; have := hm.2; omega
        · rw [if_neg hany, List.length_append, List.length_singleton]; have := hm.2; omega

private theorem memoOk_memoize {fuel : Nat} {p p' : PySt} (hm : MemoOk (fuel + 1) p)
    (hsz : p.inp.length ≤ ssizeMaxN) (hr : pyLoadMemoize.run p = .ok ((), p')) : MemoOk fuel p' := by
  unfold pyLoadMemoize at hr
  rw [pyRun_bind] at hr
  cases ht : pyTop.run p with
  | error _ => rw [ht] at hr; cases hr
  | ok r1 =>
    obtain ⟨v, p1⟩ := r1
    rw [ht] at hr; dsimp only at hr
    rw [pyRun_get_bind] at hr
    have ⟨h1m, h1i⟩ := km_top p v p1 ht
    have hm1 : MemoOk (fuel + 1) p1 :=
      ⟨fun hd1 => by rw [h1m]; exact hm.1 (fun hd0 => hd1 (keeps_top _ _ _ hd0 ht)),
       by rw [h1m, h1i]; exact hm.2⟩
    have hle : (p1.memo.length : Int) ≤ ssizeMax := by
      have h1 : p1.memo.length ≤ p1.inp.length := by have := hm1.2; omega
      have h2 : p1.inp.length ≤ ssizeMaxN := by rw [h1i]; exact hsz
      unfold ssizeMax ssizeMaxN at *; omega
    refine ⟨fun hnd' => ?_, ?_⟩
    · have hnd1 : ¬ Doom p1 := fun hd1 => hnd' (keeps_memoPut _ _ _ _ _ hd1 hr)
      exact (memoPutPy_ok hm1 hnd1 ⟨Int.natCast_nonneg _, hle⟩ hr).1 hnd'
    · unfold memoPutPy at hr; cases hr; dsimp only
      rw [h1m, h1i]
      by_cases hany : p.memo.any (·.1 == (p.memo.length : Int)) = true
      · rw [if_pos hany, List.length_map]; have := hm.2; omega
      · rw [if_neg hany, List.length_append, List.length_singleton]; have := hm.2; omega

/-! ## `BINPUT` and `LONG_BINPUT` weak wrappers -/

private theorem wsim_binput (p : PySt) (c : CSt) (h : DR p c) (hno : ¬ Hazard oBINPUT p) :
    WOut (fun _ _ => True) (cLoadBinput.run c) (pyLoadBinput.run p) := by
  refine WOut.of_dOut (sim_binput p c h (fun i p1 hr1 => ?_))
  have hpi : putIndex oBINPUT p = some i := by
    unfold pyRead1 at hr1; rw [pyRun_bind] at hr1
    cases hrd : (pyRead 1).run p with
    | error _ => rw [hrd] at hr1; cases hr1
    | ok rd =>
      obtain ⟨d, pd⟩ := rd; rw [hrd] at hr1; dsimp only at hr1
      rcases read1_singleton hrd with rfl | ⟨b, rfl⟩
      · cases hr1
      · cases hr1; unfold putIndex; simp [hrd]
  by_cases h32 : i < 32
  · exact Or.inl h32
  · right
    by_cases hbig : i > p.memo.length * 2
    · exact absurd (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨i, hpi, by omega, hbig⟩))))) hno
    · omega

private theorem wsim_longBinput (p : PySt) (c : CSt) (h : DR p c) (hno : ¬ Hazard oLONG_BINPUT p) :
    WOut (fun _ _ => True) (cLoadLongBinput.run c) (pyLoadLongBinput.run p) := by
  refine WOut.of_dOut (sim_longBinput p c h (fun b p1 hu => ?_))
  have hpi : putIndex oLONG_BINPUT p = some (leNat b) := by
    unfold putIndex
    simp [show oLONG_BINPUT ≠ oBINPUT by decide, hu]
  by_cases h32 : leNat b < 32
  · exact Or.inl h32
  · right
    by_cases hbig : leNat b > p.memo.length * 2
    · exact absurd (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨leNat b, hpi, by omega, hbig⟩))))) hno
    · omega

/-! ## Paired 53-entry dispatch table -/

private def opPairs : List (UInt8 × PyM Unit × CM Unit) := [
  (oPROTO, pyLoadProto, cLoadProto), (oFRAME, pyLoadFrame, cLoadFrame),
  (oNONE, pyLoadNone, cLoadNone), (oNEWFALSE, pyLoadFalse, cLoadFalse),
  (oNEWTRUE, pyLoadTrue, cLoadTrue), (oINT, pyLoadInt, cLoadInt),
  (oBININT, pyLoadBinint, cLoadBinint), (oBININT1, pyLoadBinint1, cLoadBinint1),
  (oBININT2, pyLoadBinint2, cLoadBinint2), (oLONG, pyLoadLong, cLoadLong),
  (oLONG1, pyLoadLong1, cLoadCountedLong 1), (oLONG4, pyLoadLong4, cLoadCountedLong 4),
  (oSTRING, pyLoadString, cLoadString), (oBINSTRING, pyLoadBinstring, cLoadCountedBinstring 4),
  (oSHORT_BINSTRING, pyLoadShortBinstring, cLoadCountedBinstring 1),
  (oBINBYTES, pyLoadBinbytes, cLoadCountedBinbytes 4),
  (oSHORT_BINBYTES, pyLoadShortBinbytes, cLoadCountedBinbytes 1),
  (oBINBYTES8, pyLoadBinbytes8, cLoadCountedBinbytes 8),
  (oBYTEARRAY8, pyLoadBytearray8, cLoadCountedBytearray),
  (oUNICODE, pyLoadUnicode, cLoadUnicode),
  (oBINUNICODE, pyLoadBinunicode, cLoadCountedBinunicode 4),
  (oSHORT_BINUNICODE, pyLoadShortBinunicode, cLoadCountedBinunicode 1),
  (oBINUNICODE8, pyLoadBinunicode8, cLoadCountedBinunicode 8),
  (oTUPLE, pyLoadTuple, cLoadTuple), (oEMPTY_TUPLE, pyLoadEmptyTuple, cLoadCountedTuple 0),
  (oTUPLE1, pyLoadTuple1, cLoadCountedTuple 1), (oTUPLE2, pyLoadTuple2, cLoadCountedTuple 2),
  (oTUPLE3, pyLoadTuple3, cLoadCountedTuple 3), (oEMPTY_LIST, pyLoadEmptyList, cLoadEmptyList),
  (oEMPTY_DICT, pyLoadEmptyDict, cLoadEmptyDict), (oEMPTY_SET, pyLoadEmptySet, cLoadEmptySet),
  (oFROZENSET, pyLoadFrozenset, cLoadFrozenset), (oLIST, pyLoadList, cLoadList),
  (oDICT, pyLoadDict, cLoadDict), (oAPPEND, pyLoadAppend, cLoadAppend),
  (oAPPENDS, pyLoadAppends, cLoadAppends), (oSETITEM, pyLoadSetitem, cLoadSetitem),
  (oSETITEMS, pyLoadSetitems, cLoadSetitems), (oADDITEMS, pyLoadAdditems, cLoadAdditems),
  (oPOP, pyLoadPop, cLoadPop), (oPOP_MARK, pyLoadPopMark, cLoadPopMark),
  (oDUP, pyLoadDup, cLoadDup), (oGET, pyLoadGet, cLoadGet),
  (oBINGET, pyLoadBinget, cLoadBinget), (oLONG_BINGET, pyLoadLongBinget, cLoadLongBinget),
  (oPUT, pyLoadPut, cLoadPut), (oBINPUT, pyLoadBinput, cLoadBinput),
  (oLONG_BINPUT, pyLoadLongBinput, cLoadLongBinput), (oMEMOIZE, pyLoadMemoize, cLoadMemoize),
  (oMARK, pyLoadMark, cLoadMark), (oGLOBAL, pyLoadGlobal, cLoadGlobal),
  (oSTACK_GLOBAL, pyLoadStackGlobal, cLoadStackGlobal), (oREDUCE, pyLoadReduce, cLoadReduce)]

private theorem pyTable_eq : pyTable = opPairs.map (fun e => (e.1, e.2.1)) := rfl
private theorem cTable_eq : cTable = opPairs.map (fun e => (e.1, e.2.2)) := rfl

private theorem lookup_pairs_aux (l : List (UInt8 × PyM Unit × CM Unit)) (op : UInt8) :
    ((l.map (fun e => (e.1, e.2.1))).lookup op = none ∧
      (l.map (fun e => (e.1, e.2.2))).lookup op = none) ∨
    (∃ hp hc, (op, hp, hc) ∈ l ∧
      (l.map (fun e => (e.1, e.2.1))).lookup op = some hp ∧
      (l.map (fun e => (e.1, e.2.2))).lookup op = some hc) := by
  induction l with
  | nil => exact Or.inl ⟨rfl, rfl⟩
  | cons e r ih =>
    by_cases heq : (op == e.1) = true
    · have hop : op = e.1 := beq_iff_eq.mp heq
      right
      refine ⟨e.2.1, e.2.2, by rw [hop]; exact List.mem_cons_self, ?_, ?_⟩ <;>
        simp [List.lookup, heq]
    · have hfl : (op == e.1) = false := by cases h : (op == e.1) <;> simp_all
      rcases ih with ⟨h1, h2⟩ | ⟨hp, hc, hm, h1, h2⟩
      · left; simp [List.lookup, hfl, h1, h2]
      · right; exact ⟨hp, hc, List.mem_cons_of_mem _ hm,
          by simp [List.lookup, hfl, h1], by simp [List.lookup, hfl, h2]⟩

private theorem lookup_opPairs (op : UInt8) :
    (pyTable.lookup op = none ∧ cTable.lookup op = none) ∨
    (∃ hp hc, (op, hp, hc) ∈ opPairs ∧ pyTable.lookup op = some hp ∧ cTable.lookup op = some hc) := by
  rw [pyTable_eq, cTable_eq]; exact lookup_pairs_aux opPairs op

private theorem wsim_opPairs {fuel : Nat} {op : UInt8} {hp : PyM Unit} {hc : CM Unit}
    {p : PySt} {c : CSt} (hmem : (op, hp, hc) ∈ opPairs)
    (h : DR p c) (hm : MemoOk (fuel + 1) p) (hno : ¬ Hazard op p) :
    WOut (fun _ _ => True) (hc.run c) (hp.run p) ∧
    (∀ p', hp.run p = .ok ((), p') → MemoOk fuel p') := by
  have km_ok : KeepsMemo hp → Keeps hp → ∀ p', hp.run p = .ok ((), p') → MemoOk fuel p' :=
    fun hkm hk _ hr => km_to_memoOk hkm hm hr (fun hnd' hd => hnd' (hk _ _ _ hd hr))
  have km_proto : KeepsMemo pyLoadProto :=
    km_bind km_read1 (fun _ => km_ite _ (km_modify (fun _ => rfl) (fun _ => rfl)) (km_throw _))
  have km_frame : KeepsMemo pyLoadFrame :=
    km_bind (km_unpack 8) (fun _ => km_ite _ (km_throw _) (km_startFrame _))
  have km_int : KeepsMemo pyLoadInt :=
    km_bind km_readline (fun _ => km_bind (km_lift _) (fun v => by cases v <;> exact km_push _))
  have km_long : KeepsMemo pyLoadLong := km_bind km_readline (fun _ => km_bind (km_lift _) (fun _ => km_push _))
  have km_binint : KeepsMemo pyLoadBinint := km_bind (km_unpack 4) (fun _ => km_push _)
  have km_binint1 : KeepsMemo pyLoadBinint1 := km_bind km_read1 (fun _ => km_push _)
  have km_binint2 : KeepsMemo pyLoadBinint2 := km_bind (km_unpack 2) (fun _ => km_push _)
  have km_long1 : KeepsMemo pyLoadLong1 := km_bind km_read1 (fun _ => km_bind (km_read _) (fun _ => km_push _))
  have km_long4 : KeepsMemo pyLoadLong4 :=
    km_bind (km_unpack 4) (fun _ => km_ite _ (km_throw _) (km_bind (km_read _) (fun _ => km_push _)))
  have km_string : KeepsMemo pyLoadString :=
    km_bind km_readline (fun _ => km_ite _ (km_bind (km_lift _) (fun _ => km_bind (km_lift _) (fun _ => km_push _))) (km_throw _))
  have km_binstr (m : PyM Bytes) (hk : KeepsMemo m) :
      KeepsMemo (do let n := leNat (← m); let d ← pyRead n; push (.bytes d)) :=
    km_bind hk (fun _ => km_bind (km_read _) (fun _ => km_push _))
  have km_bstr : KeepsMemo pyLoadBinstring :=
    km_bind (km_unpack 4) (fun _ => km_ite _ (km_throw _) (km_bind (km_read _) (fun _ => km_bind (km_lift _) (fun _ => km_push _))))
  have km_sbstr : KeepsMemo pyLoadShortBinstring :=
    km_bind km_read1 (fun _ => km_bind (km_read _) (fun _ => km_bind (km_lift _) (fun _ => km_push _)))
  have km_bb8 : KeepsMemo pyLoadBinbytes8 :=
    km_bind (km_unpack 8) (fun _ => km_ite _ (km_throw _) (km_bind (km_read _) (fun _ => km_push _)))
  have km_ba8 : KeepsMemo pyLoadBytearray8 := by
    intro p1 _ p' hr; unfold pyLoadBytearray8 at hr; rw [pyRun_bind] at hr
    cases h1 : (pyUnpack 8).run p1 with
    | error _ => rw [h1] at hr; cases hr
    | ok r1 =>
      obtain ⟨b, pb⟩ := r1; rw [h1] at hr; dsimp only at hr
      have ⟨hm1, hi1⟩ := km_unpack 8 p1 b pb h1
      by_cases hgt : leNat b > ssizeMaxN
      · rw [if_pos hgt] at hr; cases hr
      · rw [if_neg hgt, pyRun_bind] at hr
        cases h2 : (pyReadinto (min (leNat b) minReadBufSize)).run pb with
        | error _ => rw [h2] at hr; cases hr
        | ok r2 =>
          obtain ⟨⟨d, r⟩, pd⟩ := r2; rw [h2] at hr; dsimp only at hr
          have ⟨hm2, hi2⟩ := km_readinto _ pb (d, r) pd h2
          by_cases heq : r = min (leNat b) minReadBufSize
          · rw [if_pos heq, pyRun_bind] at hr
            cases h3 : (bytearrayLoop (leNat b) (leNat b) (min (leNat b) minReadBufSize) d).run pd with
            | error _ => rw [h3] at hr; cases hr
            | ok r3 =>
              obtain ⟨d', pe⟩ := r3; rw [h3] at hr; dsimp only at hr
              have ⟨hm3, hi3⟩ := km_bytearrayLoop _ _ _ _ pd d' pe h3
              have ⟨hm4, hi4⟩ := km_bind (km_alloc _) (fun _ => km_push _) pe () p' hr
              exact ⟨hm4.trans (hm3.trans (hm2.trans hm1)), hi4.trans (hi3.trans (hi2.trans hi1))⟩
          · rw [if_neg heq, pyRun_bind, pyRun_pure] at hr; dsimp only at hr
            have ⟨hm4, hi4⟩ := km_bind (km_alloc _) (fun _ => km_push _) pd () p' hr
            exact ⟨hm4.trans (hm2.trans hm1), hi4.trans (hi2.trans hi1)⟩
  have km_uni : KeepsMemo pyLoadUnicode := km_bind km_readline (fun _ => km_bind (km_lift _) (fun _ => km_push _))
  have km_buni : KeepsMemo pyLoadBinunicode :=
    km_bind (km_unpack 4) (fun _ => km_bind (km_read _) (fun _ => km_bind (km_lift _) (fun _ => km_push _)))
  have km_sbuni : KeepsMemo pyLoadShortBinunicode :=
    km_bind km_read1 (fun _ => km_bind (km_read _) (fun _ => km_bind (km_lift _) (fun _ => km_push _)))
  have km_buni8 : KeepsMemo pyLoadBinunicode8 :=
    km_bind (km_unpack 8) (fun _ => km_ite _ (km_throw _)
      (km_bind (km_read _) (fun _ => km_bind (km_lift _) (fun _ => km_push _))))
  have km_tup : KeepsMemo pyLoadTuple := km_bind km_popMark (fun _ => km_push _)
  have km_tup1 : KeepsMemo pyLoadTuple1 := by
    intro p1 _ p' hr; unfold pyLoadTuple1 at hr; rw [pyRun_get_bind] at hr
    cases hs : p1.stack with | nil => rw [hs] at hr; cases hr | cons _ _ => rw [hs] at hr; cases hr; exact ⟨rfl, rfl⟩
  have km_tup2 : KeepsMemo pyLoadTuple2 := by
    intro p1 _ p' hr; unfold pyLoadTuple2 at hr; rw [pyRun_get_bind] at hr
    cases hs : p1.stack with | nil => rw [hs] at hr; cases hr | cons _ r => cases r with | nil => rw [hs] at hr; cases hr | cons _ _ => rw [hs] at hr; cases hr; exact ⟨rfl, rfl⟩
  have km_tup3 : KeepsMemo pyLoadTuple3 := by
    intro p1 _ p' hr; unfold pyLoadTuple3 at hr; rw [pyRun_get_bind] at hr
    cases hs : p1.stack with | nil => rw [hs] at hr; cases hr | cons _ r => cases r with | nil => rw [hs] at hr; cases hr | cons _ r2 => cases r2 with | nil => rw [hs] at hr; cases hr | cons _ _ => rw [hs] at hr; cases hr; exact ⟨rfl, rfl⟩
  have km_fs : KeepsMemo pyLoadFrozenset :=
    km_bind km_popMark (fun _ => km_bind km_get (fun _ => km_bind (km_lift _) (fun _ => km_push _)))
  have km_ls : KeepsMemo pyLoadList := km_bind km_popMark (fun _ => km_bind (km_alloc _) (fun _ => km_push _))
  have km_dt : KeepsMemo pyLoadDict :=
    km_bind km_popMark (fun _ => km_bind km_get (fun _ => km_bind (km_lift _) (fun _ => km_bind (km_alloc _) (fun _ => km_push _))))
  have km_app : KeepsMemo pyLoadAppend :=
    km_bind km_pop (fun _ => km_bind km_top (fun _ => km_bind km_get (fun _ => km_bind (km_lift _) km_setHeap)))
  have km_apps : KeepsMemo pyLoadAppends :=
    km_bind km_popMark (fun _ => km_bind km_top (fun lst =>
      km_bind km_get (fun _ => km_ite _ (km_bind (km_lift _) km_setHeap) (by cases lst <;> exact km_throw _))))
  have km_si : KeepsMemo pyLoadSetitem :=
    km_bind km_pop (fun _ => km_bind km_pop (fun _ => km_bind km_top (fun _ =>
      km_bind km_get (fun _ => km_bind (km_lift _) km_setHeap))))
  have km_sis : KeepsMemo pyLoadSetitems :=
    km_bind km_popMark (fun _ => km_bind km_top (fun _ => km_bind km_get (fun _ => km_bind (km_lift _) km_setHeap)))
  have km_ai : KeepsMemo pyLoadAdditems :=
    km_bind km_popMark (fun _ => km_bind km_top (fun _ => km_bind km_get (fun _ =>
      km_ite _ (km_bind (km_lift _) km_setHeap) (km_throw _))))
  have km_lpop : KeepsMemo pyLoadPop :=
    km_bind km_get (fun _ => km_ite _ (km_discard km_pop) (km_discard km_popMark))
  have km_pm : KeepsMemo pyLoadPopMark := km_discard km_popMark
  have km_dp : KeepsMemo pyLoadDup := km_bind km_top km_push
  have km_gt : KeepsMemo pyLoadGet :=
    km_bind km_readline (fun _ => km_bind (km_lift _) (fun i => km_discard (km_memoGet i)))
  have km_bgt : KeepsMemo pyLoadBinget := km_bind km_read1 (fun i => km_discard (km_memoGet i))
  have km_lbgt : KeepsMemo pyLoadLongBinget := km_bind (km_unpack 4) (fun b => km_discard (km_memoGet (leNat b)))
  have km_gl : KeepsMemo pyLoadGlobal :=
    km_bind km_readline (fun _ => km_bind (km_lift _) (fun _ =>
      km_bind km_readline (fun _ => km_bind (km_lift _) (fun _ =>
        km_bind km_get (fun _ => km_bind (km_lift _) (fun g => km_push (.glob g)))))))
  have km_sgl : KeepsMemo pyLoadStackGlobal :=
    km_bind km_pop (fun n => km_bind km_pop (fun m => by
      cases m <;> cases n <;> try exact km_throw _
      exact km_bind km_get (fun _ => km_bind (km_lift _) (fun g => km_push (.glob g)))))
  have km_red : KeepsMemo pyLoadReduce := by
    intro p1 _ p' hr; unfold pyLoadReduce at hr
    rw [pyRun_bind] at hr
    cases h1 : pyPop.run p1 with
    | error _ => rw [h1] at hr; cases hr
    | ok r1 =>
      obtain ⟨a, pa⟩ := r1; rw [h1] at hr; dsimp only at hr
      rw [pyRun_bind] at hr
      have ⟨hm1, hi1⟩ := km_pop p1 a pa h1
      cases h2 : pyTop.run pa with
      | error _ => rw [h2] at hr; cases hr
      | ok r2 =>
        obtain ⟨f, pf⟩ := r2; rw [h2] at hr; dsimp only at hr
        have ⟨hm2, hi2⟩ := km_top pa f pf h2
        cases f <;> cases a <;> try cases hr
        rw [pyRun_get_bind, pyRun_bind] at hr
        cases h3 : (pyLift (callGlob pf.heap _ _)).run pf with
        | error _ => rw [h3] at hr; cases hr
        | ok r3 =>
          obtain ⟨⟨h', v⟩, pg⟩ := r3; rw [h3] at hr; dsimp only at hr
          have ⟨hm3, hi3⟩ := km_lift _ pf (h', v) pg h3
          cases hr; exact ⟨hm3.trans (hm2.trans hm1), hi3.trans (hi2.trans hi1)⟩
  have kp_proto : Keeps pyLoadProto :=
    keeps_bind keeps_read1 (fun _ => keeps_ite _ (keeps_modify _ (fun _ => ⟨rfl, rfl, rfl⟩)) (keeps_throw _))
  have kp_frame : Keeps pyLoadFrame :=
    keeps_bind (keeps_unpack 8) (fun _ => keeps_ite _ (keeps_throw _) (keeps_pyStartFrame _))
  have kp_int : Keeps pyLoadInt :=
    keeps_bind keeps_readline (fun _ => keeps_bind (keeps_lift _) (fun v => by cases v <;> exact keeps_push _))
  have kp_long : Keeps pyLoadLong := keeps_bind keeps_readline (fun _ => keeps_bind (keeps_lift _) (fun _ => keeps_push _))
  have kp_binint : Keeps pyLoadBinint := keeps_bind (keeps_unpack 4) (fun _ => keeps_push _)
  have kp_binint1 : Keeps pyLoadBinint1 := keeps_bind keeps_read1 (fun _ => keeps_push _)
  have kp_binint2 : Keeps pyLoadBinint2 := keeps_bind (keeps_unpack 2) (fun _ => keeps_push _)
  have kp_long1 : Keeps pyLoadLong1 := keeps_bind keeps_read1 (fun _ => keeps_bind (keeps_read _) (fun _ => keeps_push _))
  have kp_long4 : Keeps pyLoadLong4 :=
    keeps_bind (keeps_unpack 4) (fun _ => keeps_ite _ (keeps_throw _) (keeps_bind (keeps_read _) (fun _ => keeps_push _)))
  have kp_string : Keeps pyLoadString :=
    keeps_bind keeps_readline (fun _ => keeps_ite _ (keeps_bind (keeps_lift _) (fun _ => keeps_bind (keeps_lift _) (fun _ => keeps_push _))) (keeps_throw _))
  have kp_bstr : Keeps pyLoadBinstring :=
    keeps_bind (keeps_unpack 4) (fun _ => keeps_ite _ (keeps_throw _) (keeps_bind (keeps_read _) (fun _ => keeps_bind (keeps_lift _) (fun _ => keeps_push _))))
  have kp_sbstr : Keeps pyLoadShortBinstring :=
    keeps_bind keeps_read1 (fun _ => keeps_bind (keeps_read _) (fun _ => keeps_bind (keeps_lift _) (fun _ => keeps_push _)))
  have kp_bb : Keeps pyLoadBinbytes :=
    keeps_bind (keeps_unpack 4) (fun _ => keeps_bind (keeps_read _) (fun _ => keeps_push _))
  have kp_sbb : Keeps pyLoadShortBinbytes :=
    keeps_bind keeps_read1 (fun _ => keeps_bind (keeps_read _) (fun _ => keeps_push _))
  have kp_bb8 : Keeps pyLoadBinbytes8 :=
    keeps_bind (keeps_unpack 8) (fun _ => keeps_ite _ (keeps_throw _) (keeps_bind (keeps_read _) (fun _ => keeps_push _)))
  have kp_ba8 : Keeps pyLoadBytearray8 := by
    intro p1 _ p' hd hr; unfold pyLoadBytearray8 at hr; rw [pyRun_bind] at hr
    cases h1 : (pyUnpack 8).run p1 with
    | error _ => rw [h1] at hr; cases hr
    | ok r1 =>
      obtain ⟨b, pb⟩ := r1; rw [h1] at hr; dsimp only at hr
      have hdb := keeps_unpack 8 p1 b pb hd h1
      by_cases hgt : leNat b > ssizeMaxN
      · rw [if_pos hgt] at hr; cases hr
      · rw [if_neg hgt, pyRun_bind] at hr
        cases h2 : (pyReadinto (min (leNat b) minReadBufSize)).run pb with
        | error _ => rw [h2] at hr; cases hr
        | ok r2 =>
          obtain ⟨⟨d, r⟩, pd⟩ := r2; rw [h2] at hr; dsimp only at hr
          have hdd := keeps_pyReadinto _ pb (d, r) pd hdb h2
          by_cases heq : r = min (leNat b) minReadBufSize
          · rw [if_pos heq, pyRun_bind] at hr
            cases h3 : (bytearrayLoop (leNat b) (leNat b) (min (leNat b) minReadBufSize) d).run pd with
            | error _ => rw [h3] at hr; cases hr
            | ok r3 =>
              obtain ⟨d', pe⟩ := r3; rw [h3] at hr; dsimp only at hr
              have hde := keeps_bytearrayLoop _ _ _ _ pd d' pe hdd h3
              exact keeps_bind (keeps_alloc _) (fun _ => keeps_push _) pe () p' hde hr
          · rw [if_neg heq, pyRun_bind, pyRun_pure] at hr; dsimp only at hr
            exact keeps_bind (keeps_alloc _) (fun _ => keeps_push _) pd () p' hdd hr
  have kp_uni : Keeps pyLoadUnicode := keeps_bind keeps_readline (fun _ => keeps_bind (keeps_lift _) (fun _ => keeps_push _))
  have kp_buni : Keeps pyLoadBinunicode :=
    keeps_bind (keeps_unpack 4) (fun _ => keeps_bind (keeps_read _) (fun _ => keeps_bind (keeps_lift _) (fun _ => keeps_push _)))
  have kp_sbuni : Keeps pyLoadShortBinunicode :=
    keeps_bind keeps_read1 (fun _ => keeps_bind (keeps_read _) (fun _ => keeps_bind (keeps_lift _) (fun _ => keeps_push _)))
  have kp_buni8 : Keeps pyLoadBinunicode8 :=
    keeps_bind (keeps_unpack 8) (fun _ => keeps_ite _ (keeps_throw _)
      (keeps_bind (keeps_read _) (fun _ => keeps_bind (keeps_lift _) (fun _ => keeps_push _))))
  have kp_tup : Keeps pyLoadTuple := keeps_bind keeps_popMark (fun _ => keeps_push _)
  have kp_tup1 : Keeps pyLoadTuple1 := by
    intro p1 _ p' hd hr; unfold pyLoadTuple1 at hr; rw [pyRun_get_bind] at hr
    cases hs : p1.stack with | nil => rw [hs] at hr; cases hr | cons _ _ => rw [hs] at hr; cases hr; exact hd
  have kp_tup2 : Keeps pyLoadTuple2 := by
    intro p1 _ p' hd hr; unfold pyLoadTuple2 at hr; rw [pyRun_get_bind] at hr
    cases hs : p1.stack with | nil => rw [hs] at hr; cases hr | cons _ r => cases r with | nil => rw [hs] at hr; cases hr | cons _ _ => rw [hs] at hr; cases hr; exact hd
  have kp_tup3 : Keeps pyLoadTuple3 := by
    intro p1 _ p' hd hr; unfold pyLoadTuple3 at hr; rw [pyRun_get_bind] at hr
    cases hs : p1.stack with | nil => rw [hs] at hr; cases hr | cons _ r => cases r with | nil => rw [hs] at hr; cases hr | cons _ r2 => cases r2 with | nil => rw [hs] at hr; cases hr | cons _ _ => rw [hs] at hr; cases hr; exact hd
  have kp_fs : Keeps pyLoadFrozenset :=
    keeps_bind keeps_popMark (fun _ => keeps_bind keeps_get (fun _ => keeps_bind (keeps_lift _) (fun _ => keeps_push _)))
  have kp_ls : Keeps pyLoadList := keeps_bind keeps_popMark (fun _ => keeps_bind (keeps_alloc _) (fun _ => keeps_push _))
  have kp_dt : Keeps pyLoadDict :=
    keeps_bind keeps_popMark (fun _ => keeps_bind keeps_get (fun _ => keeps_bind (keeps_lift _) (fun _ => keeps_bind (keeps_alloc _) (fun _ => keeps_push _))))
  have kp_app : Keeps pyLoadAppend :=
    keeps_bind keeps_pop (fun _ => keeps_bind keeps_top (fun _ => keeps_bind keeps_get (fun _ => keeps_bind (keeps_lift _) keeps_setHeap)))
  have kp_apps : Keeps pyLoadAppends :=
    keeps_bind keeps_popMark (fun _ => keeps_bind keeps_top (fun lst =>
      keeps_bind keeps_get (fun _ => keeps_ite _ (keeps_bind (keeps_lift _) keeps_setHeap) (by cases lst <;> exact keeps_throw _))))
  have kp_si : Keeps pyLoadSetitem :=
    keeps_bind keeps_pop (fun _ => keeps_bind keeps_pop (fun _ => keeps_bind keeps_top (fun _ =>
      keeps_bind keeps_get (fun _ => keeps_bind (keeps_lift _) keeps_setHeap))))
  have kp_sis : Keeps pyLoadSetitems :=
    keeps_bind keeps_popMark (fun _ => keeps_bind keeps_top (fun _ => keeps_bind keeps_get (fun _ => keeps_bind (keeps_lift _) keeps_setHeap)))
  have kp_ai : Keeps pyLoadAdditems :=
    keeps_bind keeps_popMark (fun _ => keeps_bind keeps_top (fun _ => keeps_bind keeps_get (fun _ =>
      keeps_ite _ (keeps_bind (keeps_lift _) keeps_setHeap) (keeps_throw _))))
  have kp_lpop : Keeps pyLoadPop :=
    keeps_bind keeps_get (fun _ => keeps_ite _ (keeps_discard keeps_pop) (keeps_discard keeps_popMark))
  have kp_pm : Keeps pyLoadPopMark := keeps_discard keeps_popMark
  have kp_dp : Keeps pyLoadDup := keeps_bind keeps_top keeps_push
  have kp_gt : Keeps pyLoadGet :=
    keeps_bind keeps_readline (fun _ => keeps_bind (keeps_lift _) (fun i => keeps_discard (keeps_memoGet i)))
  have kp_bgt : Keeps pyLoadBinget := keeps_bind keeps_read1 (fun i => keeps_discard (keeps_memoGet i))
  have kp_lbgt : Keeps pyLoadLongBinget := keeps_bind (keeps_unpack 4) (fun b => keeps_discard (keeps_memoGet (leNat b)))
  have kp_gl : Keeps pyLoadGlobal :=
    keeps_bind keeps_readline (fun _ => keeps_bind (keeps_lift _) (fun _ =>
      keeps_bind keeps_readline (fun _ => keeps_bind (keeps_lift _) (fun _ =>
        keeps_bind keeps_get (fun _ => keeps_bind (keeps_lift _) (fun g => keeps_push (.glob g)))))))
  have kp_sgl : Keeps pyLoadStackGlobal :=
    keeps_bind keeps_pop (fun n => keeps_bind keeps_pop (fun m => by
      cases m <;> cases n <;> try exact keeps_throw _
      exact keeps_bind keeps_get (fun _ => keeps_bind (keeps_lift _) (fun g => keeps_push (.glob g)))))
  have kp_red : Keeps pyLoadReduce := by
    intro p1 _ p' hd hr; unfold pyLoadReduce at hr
    rw [pyRun_bind] at hr
    cases h1 : pyPop.run p1 with
    | error _ => rw [h1] at hr; cases hr
    | ok r1 =>
      obtain ⟨a, pa⟩ := r1; rw [h1] at hr; dsimp only at hr
      rw [pyRun_bind] at hr
      have hda := keeps_pop p1 a pa hd h1
      cases h2 : pyTop.run pa with
      | error _ => rw [h2] at hr; cases hr
      | ok r2 =>
        obtain ⟨f, pf⟩ := r2; rw [h2] at hr; dsimp only at hr
        have hdf := keeps_top pa f pf hda h2
        cases f <;> cases a <;> try cases hr
        rw [pyRun_get_bind, pyRun_bind] at hr
        cases h3 : (pyLift (callGlob pf.heap _ _)).run pf with
        | error _ => rw [h3] at hr; cases hr
        | ok r3 =>
          obtain ⟨⟨h', v⟩, pg⟩ := r3; rw [h3] at hr; dsimp only at hr
          have hdg := keeps_lift _ pf (h', v) pg hdf h3
          cases hr; exact hdg
  simp only [opPairs, List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at hmem
  rcases hmem with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
  · exact ⟨WOut.of_dOut (sim_proto p c h), km_ok km_proto kp_proto⟩
  · exact ⟨wsim_frame p c h, km_ok km_frame kp_frame⟩
  · exact ⟨WOut.of_dOut (sim_none p c h), km_ok (km_push _) (keeps_push _)⟩
  · exact ⟨WOut.of_dOut (sim_false p c h), km_ok (km_push _) (keeps_push _)⟩
  · exact ⟨WOut.of_dOut (sim_true p c h), km_ok (km_push _) (keeps_push _)⟩
  · exact ⟨wsim_int p c h hno, km_ok km_int kp_int⟩
  · exact ⟨WOut.of_dOut (sim_binint p c h), km_ok km_binint kp_binint⟩
  · exact ⟨WOut.of_dOut (sim_binint1 p c h), km_ok km_binint1 kp_binint1⟩
  · exact ⟨WOut.of_dOut (sim_binint2 p c h), km_ok km_binint2 kp_binint2⟩
  · exact ⟨wsim_long p c h hno, km_ok km_long kp_long⟩
  · exact ⟨WOut.of_dOut (sim_long1 p c h), km_ok km_long1 kp_long1⟩
  · exact ⟨WOut.of_dOut (sim_long4 p c h), km_ok km_long4 kp_long4⟩
  · exact ⟨WOut.of_dOut (sim_string p c h), km_ok km_string kp_string⟩
  · exact ⟨WOut.of_dOut (sim_binstring p c h), km_ok km_bstr kp_bstr⟩
  · exact ⟨WOut.of_dOut (sim_shortBinstring p c h), km_ok km_sbstr kp_sbstr⟩
  · exact ⟨wsim_binbytes p c h hno, km_ok (km_binstr (pyUnpack 4) (km_unpack 4)) kp_bb⟩
  · exact ⟨wsim_shortBinbytes p c h, km_ok (km_bind km_read1 (fun _ => km_bind (km_read _) (fun _ => km_push _))) kp_sbb⟩
  · exact ⟨wsim_binbytes8 p c h hno, km_ok km_bb8 kp_bb8⟩
  · exact ⟨wsim_bytearray8 p c h hno, km_ok km_ba8 kp_ba8⟩
  · exact ⟨WOut.of_dOut (sim_unicode p c h), km_ok km_uni kp_uni⟩
  · exact ⟨WOut.of_dOut (sim_binunicode p c h), km_ok km_buni kp_buni⟩
  · exact ⟨WOut.of_dOut (sim_shortBinunicode p c h), km_ok km_sbuni kp_sbuni⟩
  · exact ⟨wsim_binunicode8 p c h, km_ok km_buni8 kp_buni8⟩
  · exact ⟨WOut.of_dOut (sim_tuple p c h), km_ok km_tup kp_tup⟩
  · exact ⟨WOut.of_dOut (sim_emptyTuple p c h), km_ok (km_push _) (keeps_push _)⟩
  · exact ⟨WOut.of_dOut (sim_tuple1 p c h), km_ok km_tup1 kp_tup1⟩
  · exact ⟨WOut.of_dOut (sim_tuple2 p c h), km_ok km_tup2 kp_tup2⟩
  · exact ⟨WOut.of_dOut (sim_tuple3 p c h), km_ok km_tup3 kp_tup3⟩
  · exact ⟨WOut.of_dOut (sim_emptyList p c h), km_ok (km_bind (km_alloc _) km_push) (keeps_bind (keeps_alloc _) keeps_push)⟩
  · exact ⟨WOut.of_dOut (sim_emptyDict p c h), km_ok (km_bind (km_alloc _) km_push) (keeps_bind (keeps_alloc _) keeps_push)⟩
  · exact ⟨WOut.of_dOut (sim_emptySet p c h), km_ok (km_bind (km_alloc _) km_push) (keeps_bind (keeps_alloc _) keeps_push)⟩
  · exact ⟨WOut.of_dOut (sim_frozenset p c h), km_ok km_fs kp_fs⟩
  · exact ⟨WOut.of_dOut (sim_list p c h), km_ok km_ls kp_ls⟩
  · exact ⟨wsim_dict p c h, km_ok km_dt kp_dt⟩
  · exact ⟨WOut.of_dOut (sim_append p c h), km_ok km_app kp_app⟩
  · exact ⟨WOut.of_dOut (sim_appends p c h), km_ok km_apps kp_apps⟩
  · exact ⟨WOut.of_dOut (sim_setitem p c h), km_ok km_si kp_si⟩
  · exact ⟨wsim_setitems p c h, km_ok km_sis kp_sis⟩
  · exact ⟨WOut.of_dOut (sim_additems p c h), km_ok km_ai kp_ai⟩
  · exact ⟨WOut.of_dOut (sim_loadPop p c h), km_ok km_lpop kp_lpop⟩
  · exact ⟨WOut.of_dOut (sim_popMark p c h), km_ok km_pm kp_pm⟩
  · exact ⟨WOut.of_dOut (sim_dup p c h), km_ok km_dp kp_dp⟩
  · refine ⟨?_, km_ok km_gt kp_gt⟩
    by_cases hd : Doom p
    · obtain ⟨e, he⟩ := cReadline_doom h hd
      unfold cLoadGet; rw [cRun_bind, he]
      cases hp' : pyLoadGet.run p with
      | error _ => trivial
      | ok r => exact kp_gt p r.1 r.2 hd hp'
    · exact wsim_get p c h (hm.1 hd) hno
  · exact ⟨WOut.of_dOut (sim_binget p c h), km_ok km_bgt kp_bgt⟩
  · exact ⟨WOut.of_dOut (sim_longBinget p c h), km_ok km_lbgt kp_lbgt⟩
  · exact ⟨wsim_put p c h hno, fun _ hr => memoOk_put hm hno hr⟩
  · exact ⟨wsim_binput p c h hno, fun _ hr => memoOk_binput hm hr⟩
  · exact ⟨wsim_longBinput p c h hno, fun _ hr => memoOk_longBinput hm hr⟩
  · exact ⟨WOut.of_dOut (dsim_memoize p c h), fun _ hr => memoOk_memoize hm h.size hr⟩
  · exact ⟨WOut.of_dOut (sim_mark p c h), km_ok (km_modify (fun _ => rfl) (fun _ => rfl)) (keeps_modify _ (fun _ => ⟨rfl, rfl, rfl⟩))⟩
  · exact ⟨WOut.of_dOut (dsim_global p c h), km_ok km_gl kp_gl⟩
  · exact ⟨WOut.of_dOut (sim_stackGlobal p c h), km_ok km_sgl kp_sgl⟩
  · exact ⟨WOut.of_dOut (dsim_reduce p c h), km_ok km_red kp_red⟩

/-! ## Loop simulation and `LoadsTwinsNarrow` -/

private theorem pyLoop_doom (fuel : Nat) (p : PySt) (hd : Doom p) :
    ∃ e, (pyLoop fuel).run p = .error e := by
  cases fuel with
  | zero => exact ⟨.modelFuel, rfl⟩
  | succ f =>
    refine ⟨eofError "", ?_⟩
    show (pyRead 1 >>= _).run p = _
    rw [pyRun_bind]
    have hread : (pyRead 1).run p = .ok ([], match p.frame with | none => p | some _ => { p with frame := none }) := by
      cases hf : p.frame with
      | none =>
        rw [read_none p hf, fileRead_run]
        have hd1 : p.inp.drop p.pos = [] := List.drop_of_length_le hd.1
        rw [hd1, List.take_nil, List.length_nil, Nat.add_zero]
      | some fr =>
        obtain ⟨frb, fp⟩ := fr
        have hfd : frb.length ≤ fp := by have := hd.2; unfold FrameDone at this; rw [hf] at this; exact this
        have h0 : (frb.drop fp).take 1 = [] := by rw [List.drop_of_length_le hfd, List.take_nil]
        rw [read_frame_empty p frb fp 1 hf h0 (by decide), fileRead_run]
        have hd1 : p.inp.drop p.pos = [] := List.drop_of_length_le hd.1
        rw [hd1, List.take_nil, List.length_nil, Nat.add_zero]
    rw [hread]; rfl

private theorem read1_err_empty {p : PySt} {c : CSt} {ec : PyExc} {a : Bytes} {p1 : PySt}
    (h : DR p c) (hc : (cRead 1).run c = .error ec) (hp : (pyRead 1).run p = .ok (a, p1)) :
    a = [] := by
  have hrr := h.rr
  have hsz := h.size
  cases hf : p.frame with
  | none =>
    simp only [RR, hf] at hrr; obtain ⟨hfe, hidx, hil, hpos⟩ := hrr
    rw [read_none p hf, fileRead_run] at hp; cases hp
    by_cases hfit : c.idx + 1 ≤ c.inputLen
    · rw [cRead_fast c 1 hfit] at hc; cases hc
    · have : p.inp.length ≤ p.pos := by omega
      rw [List.drop_of_length_le this, List.take_nil]
  | some fr =>
    obtain ⟨f, fp⟩ := fr
    simp only [RR, hf] at hrr; obtain ⟨hfp, hpos, hA | hB⟩ := hrr
    · obtain ⟨hfe, hfl, hidx, hil, hsv, hfs⟩ := hA
      by_cases hfit : fp + 1 ≤ f.length
      · have := cRead_fast c 1 (by omega); rw [this] at hc; cases hc
      · have hfpe : fp = f.length := by omega
        have hd : (f.drop fp).take 1 = [] := by rw [hfpe, List.drop_length, List.take_nil]
        rw [read_frame_empty p f fp 1 hf hd (by decide), fileRead_run] at hp; cases hp
        by_cases ho : c.idx > ssizeMaxN - 1
        · have : p.inp.length ≤ p.pos := by unfold ssizeMaxN at *; omega
          rw [List.drop_of_length_le this, List.take_nil]
        · have hlt : ¬ c.idx < p.pos := by omega
          rw [cRead_leave c 1 p.pos (by omega) ho hfe hlt] at hc
          by_cases hle : 1 ≤ c.savedInputLen - c.idx
          · rw [if_pos hle] at hc; cases hc
          · have : p.inp.length ≤ p.pos := by omega
            rw [List.drop_of_length_le this, List.take_nil]
    · obtain ⟨hfpe, hfe, hidx, hil⟩ := hB
      have hd : (f.drop fp).take 1 = [] := by rw [hfpe, List.drop_length, List.take_nil]
      rw [read_frame_empty p f fp 1 hf hd (by decide), fileRead_run] at hp; cases hp
      by_cases hfit : c.idx + 1 ≤ c.inputLen
      · rw [cRead_fast c 1 hfit] at hc; cases hc
      · have : p.inp.length ≤ p.pos := by omega
        rw [List.drop_of_length_le this, List.take_nil]

private def LoopRel : Except PyExc (DV × CSt) → Except PyExc (DV × PySt) → Prop
  | .ok (w, c'), .ok (v, p') => v = w ∧ DR p' c'
  | .error _, .error _ => True
  | _, _ => False

private theorem wsim_loop : ∀ (fuel : Nat) (p : PySt) (c : CSt),
    DR p c → MemoOk fuel p → HazFree fuel p →
    LoopRel ((cLoop fuel).run c) ((pyLoop fuel).run p)
  | 0, _, _, _, _, _ => trivial
  | fuel + 1, p, c, h, hm, hhaz => by
    have hcl : (cLoop (fuel + 1)).run c =
        match (cRead 1).run c with
        | .error (.named "UnpicklingError" _) => .error (eofError "Ran out of input")
        | .error e => .error e
        | .ok (b, c1) =>
          (do if ← cStep (b.headD 0) then cPop else cLoop fuel).run c1 := by
      rw [show (cLoop (fuel + 1)).run c =
        (do let s ← get
            match (cRead 1).run s with
            | .error (.named "UnpicklingError" _) => cThrow (eofError "Ran out of input")
            | .error e => cThrow e
            | .ok (b, s') =>
              set s'
              if ← cStep (b.headD 0) then cPop else cLoop fuel).run c from rfl]
      rw [cRun_get_bind]
      cases (cRead 1).run c with
      | error e =>
        cases e with
        | named cls _ =>
          by_cases hc : cls = "UnpicklingError"
          · subst hc; rfl
          · simp [hc]; rfl
        | _ => rfl
      | ok r => obtain ⟨b, c1⟩ := r; rfl
    have hpl : (pyLoop (fuel + 1)).run p =
        match (pyRead 1).run p with
        | .error e => .error e
        | .ok ([], _) => .error (eofError "")
        | .ok (op :: _, p1) =>
          (do match ← pyStep op with | some v => return v | Option.none => pyLoop fuel).run p1 := by
      rw [show (pyLoop (fuel + 1)).run p =
        (do match ← pyRead 1 with
            | [] => pyThrow (eofError "")
            | op :: _ =>
              match ← pyStep op with
              | some v => return v
              | Option.none => pyLoop fuel).run p from rfl]
      rw [pyRun_bind]
      cases (pyRead 1).run p with
      | error _ => rfl
      | ok r => obtain ⟨a, p1⟩ := r; cases a <;> rfl
    rw [hcl, hpl]
    have hsimr := sim_read 1 p c h
    cases hc1 : (cRead 1).run c with
    | error ec =>
      cases hp1 : (pyRead 1).run p with
      | error _ =>
        cases ec with
        | named cls _ => by_cases hc : cls = "UnpicklingError" <;> simp [hc, LoopRel]
        | _ => trivial
      | ok rp =>
        obtain ⟨a, p1⟩ := rp
        have ha : a = [] := read1_err_empty h hc1 hp1
        subst ha
        cases ec with
        | named cls _ => by_cases hc : cls = "UnpicklingError" <;> simp [hc, LoopRel]
        | _ => trivial
    | ok rc =>
      obtain ⟨b, c1⟩ := rc
      cases hp1 : (pyRead 1).run p with
      | error _ => rw [hc1, hp1] at hsimr; exact hsimr.elim
      | ok rp =>
        obtain ⟨a, p1⟩ := rp
        rw [hc1, hp1] at hsimr
        obtain ⟨⟨hab, hblen⟩, hdr1⟩ := hsimr
        subst hab
        cases a with
        | nil => simp at hblen
        | cons op rest =>
          cases rest with
          | cons _ _ => simp at hblen
          | nil =>
            dsimp only [List.headD]
            simp only [HazFree, hp1] at hhaz
            obtain ⟨hno, hhaz_next⟩ := hhaz
            have ⟨hm1m, hm1i⟩ := km_read 1 p [op] p1 hp1
            have hm1 : MemoOk (fuel + 1) p1 :=
              ⟨fun hnd1 => by rw [hm1m]; exact hm.1 (fun hd0 => hnd1 (keeps_read 1 p [op] p1 hd0 hp1)),
               by rw [hm1m, hm1i]; exact hm.2⟩
            unfold cStep pyStep
            by_cases hstop : (op == oSTOP) = true
            · simp only [hstop, ite_true, cRun_bind, pyRun_bind]
              have hsp := sim_pop p1 c1 hdr1
              cases hpp : pyPop.run p1 with
              | error _ =>
                cases hcp : cPop.run c1 with
                | error _ =>
                  simp only [StateT.run, pure, Except.pure, StateT.pure, ite_true]
                  change LoopRel (cPop.run c1) _; rw [hcp]; exact trivial
                | ok _ => rw [hpp, hcp] at hsp; exact hsp.elim
              | ok rpp =>
                obtain ⟨v, p2⟩ := rpp
                cases hcp : cPop.run c1 with
                | error _ =>
                  cases hst : p1.stack with
                  | nil => obtain ⟨_, _, he⟩ := pyPop_err hst; rw [he] at hpp; cases hpp
                  | cons w r => rw [cPop_ok hdr1 hst] at hcp; cases hcp
                | ok rcp =>
                  obtain ⟨w, c2⟩ := rcp
                  rw [hpp, hcp] at hsp
                  simp only [StateT.run, pure, Except.pure, StateT.pure, ite_true]
                  change LoopRel (cPop.run c1) _; rw [hcp]; exact hsp
            · have hsf : (op == oSTOP) = false := by cases h : (op == oSTOP) <;> simp_all
              simp only [hsf, Bool.false_eq_true, ite_false]
              rcases lookup_opPairs op with ⟨hn1, hn2⟩ | ⟨hp_op, hc_op, hmem, hl1, hl2⟩
              · rw [hn1, hn2]; dsimp only
                by_cases hex : excludedOps.contains op = true
                · simp only [hex, ite_true, cRun_bind, pyRun_bind]; exact trivial
                · simp only [hex, Bool.false_eq_true, ite_false, cRun_bind, pyRun_bind]; exact trivial
              · rw [hl1, hl2]; dsimp only
                have ⟨hw, hm_step⟩ := wsim_opPairs hmem hdr1 hm1 hno
                rw [cRun_bind, pyRun_bind, cRun_bind, pyRun_bind]
                cases hce : hc_op.run c1 with
                | error _ =>
                  cases hpe : hp_op.run p1 with
                  | error _ => exact trivial
                  | ok rpe =>
                    obtain ⟨_, p2⟩ := rpe
                    rw [hce, hpe] at hw
                    obtain ⟨_, he⟩ := pyLoop_doom fuel p2 hw
                    simp only [StateT.run, pure, Except.pure, StateT.pure]
                    change LoopRel _ ((pyLoop fuel).run p2); rw [he]; exact trivial
                | ok rce =>
                  obtain ⟨_, c2⟩ := rce
                  cases hpe : hp_op.run p1 with
                  | error _ => rw [hce, hpe] at hw; exact hw.elim
                  | ok rpe =>
                    obtain ⟨_, p2⟩ := rpe
                    rw [hce, hpe] at hw
                    simp only [StateT.run, pure, Except.pure, StateT.pure, Bool.false_eq_true, ite_false]
                    unfold pyStep at hhaz_next
                    simp only [hsf, Bool.false_eq_true, ite_false, hl1] at hhaz_next
                    rw [pyRun_bind, hpe] at hhaz_next
                    dsimp only at hhaz_next
                    rw [pyRun_pure] at hhaz_next
                    exact wsim_loop fuel p2 c2 hw.2 (hm_step p2 hpe) hhaz_next

theorem loadsTwinsNarrow_proven : LoadsTwinsNarrow := by
  intro data hlen _ hhaz
  have hdr0 : DR { inp := data } { inp := data, inputLen := data.length } := wDR data [] [] [] hlen
  have hm0 : MemoOk (data.length + 1) { inp := data } := ⟨(fun _ _ h => nomatch h), by show 0 + (data.length + 1) ≤ data.length + 1; omega⟩
  have hloop := wsim_loop (data.length + 1) { inp := data } { inp := data, inputLen := data.length } hdr0 hm0 hhaz
  unfold cLoads pyLoads resolved
  cases hc : (cLoop (data.length + 1)).run { inp := data, inputLen := data.length } with
  | error _ =>
    cases hp : (pyLoop (data.length + 1)).run { inp := data } with
    | error _ => trivial
    | ok _ => rw [hc, hp] at hloop; exact hloop.elim
  | ok rc =>
    obtain ⟨w, c'⟩ := rc
    cases hp : (pyLoop (data.length + 1)).run { inp := data } with
    | error _ => rw [hc, hp] at hloop; exact hloop.elim
    | ok rp =>
      obtain ⟨v, p'⟩ := rp
      rw [hc, hp] at hloop
      obtain ⟨rfl, hdr'⟩ := hloop
      simp only [SameOutcome, Bind.bind, Except.bind, pure, Except.pure, Functor.map, Except.map, hdr'.heap]

end PyLean.Pickle
