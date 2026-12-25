import PyLean.Pickle.DecTwins
import PyLean.Pickle.DecChunk

/-!
Weak simulation (`WOut` / `WSim`, ignoring exception classes) for the remaining
pickle opcodes needed by `LoadsTwinsNarrow`: `BINUNICODE8`, `DICT`, `SETITEMS`,
`INT`, `LONG`, `GET`, `PUT`, `FRAME`, `SHORT_BINBYTES`, `BINBYTES`, `BINBYTES8`,
and `BYTEARRAY8`.
-/

namespace PyLean.Pickle

open PyLean

/-! ## Weak simulation layer -/

/-- Outcome relation ignoring exception classes (as in `LoadsTwinsNarrow`). -/
def WOut {α β : Type} (R : α → β → Prop) :
    Except PyExc (β × CSt) → Except PyExc (α × PySt) → Prop
  | .ok (b, c'), .ok (a, p') => R a b ∧ DR p' c'
  | .error _, .error _ => True
  | .error _, .ok (_, p') => Doom p'
  | .ok _, .error _ => False

def WSim {α β : Type} (R : α → β → Prop) (mp : PyM α) (mc : CM β) : Prop :=
  ∀ p c, DR p c → WOut R (mc.run c) (mp.run p)

theorem WOut.of_dOut {α β : Type} {R : α → β → Prop}
    {rc : Except PyExc (β × CSt)} {rp : Except PyExc (α × PySt)}
    (h : DOut R rc rp) : WOut R rc rp := by
  cases rc with
  | ok bc => cases rp with | ok ap => exact h | error _ => exact h
  | error _ => cases rp with | ok _ => exact h.1 | error _ => trivial

theorem WOut.bind_at {α β γ δ : Type} {R : α → β → Prop} {S : γ → δ → Prop}
    {mp : PyM α} {mc : CM β} {fp : α → PyM γ} {fc : β → CM δ}
    (p : PySt) (c : CSt) (h : WOut R (mc.run c) (mp.run p))
    (hk : ∀ a b p1 c1, mp.run p = .ok (a, p1) → mc.run c = .ok (b, c1) →
      R a b → DR p1 c1 → WOut S ((fc b).run c1) ((fp a).run p1))
    (hd : ∀ a, Keeps (fp a)) :
    WOut S ((mc >>= fc).run c) ((mp >>= fp).run p) := by
  rw [pyRun_bind, cRun_bind]
  cases hc : mc.run c with
  | ok rc =>
    obtain ⟨b, c'⟩ := rc
    cases hq : mp.run p with
    | ok rp =>
      obtain ⟨a, p'⟩ := rp
      rw [hc, hq] at h
      exact hk a b p' c' hq hc h.1 h.2
    | error _ => rw [hc, hq] at h; exact h.elim
  | error _ =>
    cases hq : mp.run p with
    | ok rp =>
      obtain ⟨a, p'⟩ := rp
      rw [hc, hq] at h
      dsimp only
      cases hr : (fp a).run p' with
      | ok r2 => obtain ⟨x, p2⟩ := r2; exact hd a p' x p2 h hr
      | error _ => trivial
    | error _ => dsimp only; trivial

theorem WOut.bind_d {α β γ δ : Type} {R : α → β → Prop} {S : γ → δ → Prop}
    {mp : PyM α} {mc : CM β} {fp : α → PyM γ} {fc : β → CM δ}
    (h : MSim R mp mc) (p : PySt) (c : CSt) (hdr : DR p c)
    (hk : ∀ a b p1 c1, mp.run p = .ok (a, p1) → mc.run c = .ok (b, c1) →
      R a b → DR p1 c1 → WOut S ((fc b).run c1) ((fp a).run p1))
    (hd : ∀ a, Keeps (fp a)) :
    WOut S ((mc >>= fc).run c) ((mp >>= fp).run p) :=
  WOut.bind_at p c (WOut.of_dOut (h p c hdr)) hk hd

theorem wout_err_err {α β : Type} {R : α → β → Prop} {ec ep : PyExc} :
    WOut R (.error ec : Except PyExc (β × CSt)) (.error ep : Except PyExc (α × PySt)) :=
  trivial

private theorem pyLift_ok {α : Type} (a : α) (p : PySt) : (pyLift (.ok a)).run p = .ok (a, p) := rfl
private theorem pyLift_err {α : Type} (e : PyExc) (p : PySt) : (pyLift (.error e) : PyM α).run p = .error e := rfl
private theorem cLift_ok {α : Type} (a : α) (c : CSt) : (cLift (.ok a)).run c = .ok (a, c) := rfl
private theorem cLift_err {α : Type} (e : PyExc) (c : CSt) : (cLift (.error e) : CM α).run c = .error e := rfl
private theorem pyIntOfBytes_nil : isErr (pyIntOfBytes []) = true := by decide
theorem pyRun_pure {α : Type} (a : α) (p : PySt) : (pure a : PyM α).run p = .ok (a, p) := rfl
private theorem cLeaveFrame_true (c : CSt) :
    (cLeaveFrame true).run c = .error (unpicklingError "pickle exhausted before end of frame") := rfl

private theorem pyReadFrame_frame_irrel (p : PySt) (fr : Option (Bytes × Nat)) (n : Nat) :
    (pyReadFrame n).run { p with frame := fr } = (pyReadFrame n).run p := by
  unfold pyReadFrame
  rw [pyRun_bind, pyRun_bind, chunkedFileRead_run, chunkedFileRead_run, fileRead_run, fileRead_run]
  dsimp only
  by_cases hlt : ((p.inp.drop p.pos).take n).length < n
  · simp only [hlt, ite_true]; rfl
  · simp only [hlt, ite_false]; rfl

private theorem pyReadinto_empty_frame (p : PySt) (f : Bytes) (fp n : Nat)
    (hf : p.frame = some (f, fp)) (hd : (f.drop fp).take n = []) (hn : n ≠ 0) :
    (pyReadinto n).run p = .ok (((p.inp.drop p.pos).take n, n),
      { p with frame := none, pos := p.pos + ((p.inp.drop p.pos).take n).length }) := by
  unfold pyReadinto
  rw [pyRun_get_bind, hf]; dsimp only
  rw [hd]
  simp only [List.length_nil, Nat.add_zero, true_and, if_pos hn]
  simp only [StateT.run, Bind.bind, StateT.bind, Except.bind, set, MonadStateOf.set, StateT.set,
    modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, pure, Except.pure, StateT.pure,
    Functor.map, StateT.map, Except.map]
  simp only [fileRead, StateT.run, Bind.bind, StateT.bind, Except.bind, get, getThe,
    MonadStateOf.get, StateT.get, set, MonadStateOf.set, StateT.set, pure, Except.pure, StateT.pure]

/-! ## Unconditional weak lemmas for `BINUNICODE8`, `DICT`, `SETITEMS` -/

theorem wsim_binunicode8 (p : PySt) (c : CSt) (h : DR p c) :
    WOut (fun _ _ => True) ((cLoadCountedBinunicode 8).run c) (pyLoadBinunicode8.run p) := by
  unfold pyLoadBinunicode8 cLoadCountedBinunicode
  refine WOut.bind_d (sim_unpack 8) p c h (fun a b p1 c1 _ _ hab hdr1 => ?_) (fun _ => by keeps_tac)
  obtain ⟨rfl, _⟩ := hab
  by_cases hgt : leNat a > ssizeMaxN
  · unfold calcBinsize; rw [if_pos hgt, if_pos hgt]; exact trivial
  · unfold calcBinsize; rw [if_neg hgt, if_neg hgt]
    exact WOut.of_dOut (sim_unicodePayload _ p1 c1 hdr1)

theorem wsim_dict (p : PySt) (c : CSt) (h : DR p c) :
    WOut (fun _ _ => True) (cLoadDict.run c) (pyLoadDict.run p) := by
  by_cases hodd : ∃ m r, p.metastack = m :: r ∧ p.stack.length % 2 = 1
  · obtain ⟨m, r, hm, hlen⟩ := hodd
    unfold pyLoadDict cLoadDict
    rw [pyRun_bind, cRun_bind, pyPopMark_ok hm, marker_ok h hm]
    dsimp only
    have hcs : c.stack = p.stack ++ (m ++ r.flatten) := by rw [h.stack, hm]; simp
    have hdiff : c.stack.length - (m ++ r.flatten).length = p.stack.length := by
      rw [hcs, List.length_append]; omega
    have hne : (c.stack.length - (m ++ r.flatten).length) % 2 ≠ 0 := by omega
    rw [cRun_get_bind, if_pos hne]
    obtain ⟨e, he⟩ := dictBuild_odd p.heap p.stack.reverse [] (by simp; omega)
    rw [pyRun_bind, pyRun_get]; dsimp only
    rw [pyRun_bind, pyLift_run, he]
    exact trivial
  · refine WOut.of_dOut (sim_dict p c h (fun m r hm hl _ _ => ?_))
    exact absurd ⟨m, r, hm, hl⟩ hodd

theorem wsim_setitems (p : PySt) (c : CSt) (h : DR p c) :
    WOut (fun _ _ => True) (cLoadSetitems.run c) (pyLoadSetitems.run p) := by
  by_cases hodd : ∃ l m' r, p.metastack = (l :: m') :: r ∧ p.stack.length % 2 = 1
  · obtain ⟨l, m', r, hm, hlen⟩ := hodd
    unfold pyLoadSetitems cLoadSetitems
    rw [pyRun_bind, cRun_bind, pyPopMark_ok hm, marker_ok h hm]
    dsimp only
    have hcs : c.stack = p.stack ++ (l :: m' ++ r.flatten) := by rw [h.stack, hm]; simp
    have hfn : cFence { c with marks := marksOf r } = r.flatten.length := by
      unfold cFence; cases r with | nil => rfl | cons a b => simp [marksOf]
    have h1 : cFence { c with marks := marksOf r } < (l :: m' ++ r.flatten).length := by
      rw [hfn]; simp only [List.length_append, List.length_cons]; omega
    have h2 : (l :: m' ++ r.flatten).length ≤ ({ c with marks := marksOf r } : CSt).stack.length := by
      show _ ≤ c.stack.length; rw [hcs]; simp
    rw [cDoSetitems_run _ _ h1 h2]
    have hdiff : ({ c with marks := marksOf r } : CSt).stack.length - (l :: m' ++ r.flatten).length
        = p.stack.length := by show c.stack.length - _ = _; rw [hcs, List.length_append]; omega
    have hne : (({ c with marks := marksOf r } : CSt).stack.length - (l :: m' ++ r.flatten).length)
        % 2 ≠ 0 := by omega
    obtain ⟨ec, _, hec⟩ := cSetTail_odd _ _ hne
    rw [hec]
    rw [pyRun_bind, pyTop_ok rfl]; dsimp only
    rw [pyRun_get_bind]; dsimp only
    obtain ⟨ep, hep⟩ := setitemsGo_odd l p.stack.reverse p.heap (by simp; omega)
    rw [pyRun_bind, pyLift_run, hep]
    exact trivial
  · refine WOut.of_dOut (sim_setitems p c h (fun l m' r hm hl _ _ => ?_))
    exact absurd ⟨l, m', r, hm, hl⟩ hodd

/-! ## Line-based handlers: `INT`, `LONG`, `GET`, `PUT` -/

theorem take_succ_body {l : Bytes} {i : Nat} (h : l.findIdx? (· == nl) = some i) :
    ∃ body, l.take (i + 1) = body ++ [nl] ∧ nl ∉ body := by
  obtain ⟨hi, hp, hbefore⟩ := List.findIdx?_eq_some_iff_getElem.mp h
  refine ⟨l.take i, ?_, ?_⟩
  · rw [List.take_succ_eq_append_getElem hi]
    simp only [beq_iff_eq] at hp
    rw [hp]
  · intro hm
    obtain ⟨j, hj, hget⟩ := List.mem_iff_getElem.mp hm
    have hji : j < i := by rw [List.length_take] at hj; omega
    have heq : l[j] = nl := by simpa [List.getElem_take] using hget
    have hb := hbefore j hji
    simp [heq] at hb

theorem cReadline_ends_nl {c c' : CSt} {line : Bytes} (h : cReadline.run c = .ok (line, c')) :
    ∃ body, line = body ++ [nl] ∧ nl ∉ body := by
  cases hw : ((c.inp.drop c.idx).take (c.inputLen - c.idx)).findIdx? (· == nl) with
  | some i =>
    rw [cReadline_found c i hw] at h
    cases h
    exact take_succ_body hw
  | none =>
    cases hf : c.frameEnd with
    | none =>
      obtain ⟨e, _, he⟩ := cReadline_nf_noframe c hw hf
      rw [he] at h; cases h
    | some fe =>
      by_cases hlt : c.idx < fe
      · obtain ⟨e, _, he⟩ := cReadline_straddle c fe hw hf hlt
        rw [he] at h; cases h
      · rw [cReadline_leave c fe hw hf hlt] at h
        cases h2 : ((c.inp.drop c.idx).take (c.savedInputLen - c.idx)).findIdx? (· == nl) with
        | some i =>
          rw [h2] at h; cases h
          exact take_succ_body h2
        | none =>
          rw [h2] at h; cases h

theorem readline_memo {p p1 : PySt} {l : Bytes} (hq : pyReadline.run p = .ok (l, p1)) :
    p1.memo = p.memo := by
  cases hf : p.frame with
  | none =>
    rw [pyReadline_none p hf, fileReadline_run] at hq
    cases hq; rfl
  | some fr =>
    obtain ⟨f, fp⟩ := fr
    cases hi : (f.drop fp).findIdx? (· == nl) with
    | some i =>
      rw [pyReadline_found p f fp i hf hi] at hq
      cases hq; rfl
    | none =>
      by_cases hr : f.drop fp = []
      · rw [pyReadline_empty p f fp hf hr, fileReadline_run] at hq
        cases hq; rfl
      · obtain ⟨e, he⟩ := pyReadline_nonl p f fp hf hr hi
        rw [he] at hq; cases hq

theorem lookup_none_of_forall {m : List (Int × DV)} {v : Int}
    (h : ∀ kv ∈ m, 0 ≤ kv.1 ∧ kv.1 ≤ ssizeMax) (hv : v < 0 ∨ v > ssizeMax) :
    m.lookup v = none := by
  induction m with
  | nil => rfl
  | cons kv r ih =>
    have hk := h kv List.mem_cons_self
    have hne : (v == kv.1) = false := by simp; omega
    simp only [List.lookup, hne]
    exact ih (fun x hx => h x (List.mem_cons_of_mem _ hx))

theorem wsim_int (p : PySt) (c : CSt) (h : DR p c) (hno : ¬ Hazard oINT p) :
    WOut (fun _ _ => True) (cLoadInt.run c) (pyLoadInt.run p) := by
  unfold pyLoadInt cLoadInt
  refine WOut.bind_d sim_readline p c h (fun a b p1 c1 hqp hqc hab hdr1 => ?_)
    (fun _ => keeps_bind (keeps_lift _) (fun v => by cases v <;> exact keeps_push _))
  subst hab
  obtain ⟨body, rfl, hnl⟩ := cReadline_ends_nl hqc
  have hpk : peekLine p = some (body ++ [nl]) := by unfold peekLine; rw [hqp]
  have hz_ok : (0 : UInt8) ∈ body → isErr (cLoadIntLine (body ++ [nl])) = true := by
    intro hz
    cases he : isErr (cLoadIntLine (body ++ [nl])) with
    | true => rfl
    | false => exact absurd (Or.inl ⟨rfl, body, hpk, Or.inl ⟨hz, he⟩⟩) hno
  have hlim_ok : ¬ FastOverLimit body := fun hf =>
    hno (Or.inl ⟨rfl, body, hpk, Or.inr hf⟩)
  have hso := intLineTwinsPrecise_proven body hnl hz_ok hlim_ok
  rw [cRun_bind, pyRun_bind]
  cases hc2 : cLoadIntLine (body ++ [nl]) with
  | error e =>
    cases hp2 : pyLoadIntLine (body ++ [nl]) with
    | error e' => exact trivial
    | ok v => rw [hc2, hp2] at hso; exact hso.elim
  | ok vc =>
    cases hp2 : pyLoadIntLine (body ++ [nl]) with
    | error e => rw [hc2, hp2] at hso; exact hso.elim
    | ok vp =>
      rw [hc2, hp2] at hso
      have heq : vp = vc := hso.symm
      subst heq
      cases vp with
      | int v => exact WOut.of_dOut (sim_push (.int v) p1 c1 hdr1)
      | bool bv => exact WOut.of_dOut (sim_push (.bool bv) p1 c1 hdr1)

theorem wsim_long (p : PySt) (c : CSt) (h : DR p c) (hno : ¬ Hazard oLONG p) :
    WOut (fun _ _ => True) (cLoadLong.run c) (pyLoadLong.run p) := by
  unfold pyLoadLong cLoadLong
  refine WOut.bind_d sim_readline p c h (fun a b p1 c1 hqp hqc hab hdr1 => ?_) (fun _ => by keeps_tac)
  subst hab
  obtain ⟨body, rfl, hnl⟩ := cReadline_ends_nl hqc
  have hpk : peekLine p = some (body ++ [nl]) := by unfold peekLine; rw [hqp]
  have hz_ok : (0 : UInt8) ∈ body → isErr (cLoadLongLine (body ++ [nl])) = true := by
    intro hz
    cases he : isErr (cLoadLongLine (body ++ [nl])) with
    | true => rfl
    | false => exact absurd (Or.inr (Or.inl ⟨rfl, body, hpk, hz, he⟩)) hno
  have hso := longLineTwinsPrecise_proven body hnl hz_ok
  rw [cRun_bind, pyRun_bind]
  cases hc2 : cLoadLongLine (body ++ [nl]) with
  | error e =>
    cases hp2 : pyLoadLongLine (body ++ [nl]) with
    | error e' => exact trivial
    | ok v => rw [hc2, hp2] at hso; exact hso.elim
  | ok vc =>
    cases hp2 : pyLoadLongLine (body ++ [nl]) with
    | error e => rw [hc2, hp2] at hso; exact hso.elim
    | ok vp =>
      rw [hc2, hp2] at hso
      have heq : vp = vc := hso.symm
      subst heq
      exact WOut.of_dOut (sim_push (.int vp) p1 c1 hdr1)

theorem line_parse_same (body : Bytes) (hz : (0 : UInt8) ∉ body) :
    SameOutcome (cLongFromLine (body ++ [nl])) (pyIntOfBytes body) := by
  apply sameOutcome_parse' _ _ _ hz
  rw [takeWhile_ne_zero_of_not_mem (by simpa [nl] using And.intro hz (by decide : (0 : UInt8) ≠ 0x0a))]
  exact pyLongFromString_append_space _ (by decide)

theorem wsim_get (p : PySt) (c : CSt) (h : DR p c)
    (hm : ∀ kv ∈ p.memo, 0 ≤ kv.1 ∧ kv.1 ≤ ssizeMax) (hno : ¬ Hazard oGET p) :
    WOut (fun _ _ => True) (cLoadGet.run c) (pyLoadGet.run p) := by
  unfold pyLoadGet cLoadGet
  refine WOut.bind_d sim_readline p c h (fun a b p1 c1 hqp hqc hab hdr1 => ?_) (fun _ => by keeps_tac)
  subst hab
  obtain ⟨body, rfl, _⟩ := cReadline_ends_nl hqc
  have hpk : peekLine p = some (body ++ [nl]) := by unfold peekLine; rw [hqp]
  have hdrop : (body ++ [nl]).dropLast = body := by simp
  rw [hdrop]
  by_cases hnil : body = []
  · subst hnil
    have hlt : ([] ++ [nl]).length < 2 := by decide
    rw [if_pos hlt, pyRun_bind]
    have hpe := pyIntOfBytes_nil
    cases hp : pyIntOfBytes [] with
    | ok _ => rw [hp] at hpe; simp [isErr] at hpe
    | error _ => rw [pyLift_err]; exact trivial
  · have hlen : ¬ (body ++ [nl]).length < 2 := by
      have : body.length ≠ 0 := by simpa using hnil
      simp; omega
    rw [if_neg hlen]
    by_cases hz : (0 : UInt8) ∈ body
    · have hce : isErr (cLongFromLine (body ++ [nl])) = true := by
        cases he : isErr (cLongFromLine (body ++ [nl])) with
        | true => rfl
        | false => exact absurd (Or.inr (Or.inr (Or.inl ⟨Or.inl rfl, body, hpk, hz, he⟩))) hno
      have hpe := pyIntOfBytes_nul body hz
      rw [cRun_bind, pyRun_bind]
      cases hc : cLongFromLine (body ++ [nl]) with
      | ok _ => rw [hc] at hce; simp [isErr] at hce
      | error _ =>
        cases hp : pyIntOfBytes body with
        | ok _ => rw [hp] at hpe; simp [isErr] at hpe
        | error _ => exact trivial
    · have hso := line_parse_same body hz
      rw [cRun_bind, pyRun_bind]
      cases hc : cLongFromLine (body ++ [nl]) with
      | error _ =>
        cases hp : pyIntOfBytes body with
        | error _ => exact trivial
        | ok _ => rw [hc, hp] at hso; exact hso.elim
      | ok vc =>
        cases hp : pyIntOfBytes body with
        | error _ => rw [hc, hp] at hso; exact hso.elim
        | ok vp =>
          rw [hc, hp] at hso
          have heq : vp = vc := hso.symm
          subst heq
          rw [pyLift_ok, cLift_ok]; dsimp only
          by_cases hbd : vp < 0 ∨ vp > ssizeMax
          · have hlook : p1.memo.lookup vp = none :=
              lookup_none_of_forall (by rw [readline_memo hqp]; exact hm) hbd
            have hpy_err : (discard (memoGetPy vp)).run p1 =
                .error (unpicklingError s!"Memo value not found at index {vp}") := by
              rw [pyRun_discard]; unfold memoGetPy; rw [pyRun_get_bind, hlook]; rfl
            rw [hpy_err, cRun_bind]
            rcases hbd with hlt0 | hgt
            · by_cases hltmin : vp < ssizeMin
              · have has : asSsize vp = .error (.overflowError "Python int too large to convert to C ssize_t") := by
                  unfold asSsize; rw [if_pos (Or.inl hltmin)]
                rw [has, cLift_err]; exact trivial
              · have has : asSsize vp = .ok vp := by unfold asSsize; rw [if_neg (by unfold ssizeMax; omega)]
                rw [has, cLift_ok]; dsimp only; rw [if_pos hlt0]; exact trivial
            · have has : asSsize vp = .error (.overflowError "Python int too large to convert to C ssize_t") := by
                unfold asSsize; rw [if_pos (Or.inr hgt)]
              rw [has, cLift_err]; exact trivial
          · have hge : 0 ≤ vp := by omega
            have hle : vp ≤ ssizeMax := by omega
            have has : asSsize vp = .ok vp := by unfold asSsize; rw [if_neg (by unfold ssizeMin; omega)]
            rw [cRun_bind, has, cLift_ok]; dsimp only; rw [if_neg (by omega)]
            have hcast : (vp.toNat : Int) = vp := Int.toNat_of_nonneg hge
            have hsim := sim_memoGet vp.toNat vp p1 c1 hdr1
            rw [hcast] at hsim
            exact WOut.of_dOut hsim

theorem wsim_put (p : PySt) (c : CSt) (h : DR p c) (hno : ¬ Hazard oPUT p) :
    WOut (fun _ _ => True) (cLoadPut.run c) (pyLoadPut.run p) := by
  unfold pyLoadPut cLoadPut
  refine WOut.bind_d sim_readline p c h (fun a b p1 c1 hqp hqc hab hdr1 => ?_)
    (fun _ => keeps_bind (keeps_lift _) (fun _ => by keeps_tac))
  subst hab
  obtain ⟨body, rfl, _⟩ := cReadline_ends_nl hqc
  have hpk : peekLine p = some (body ++ [nl]) := by unfold peekLine; rw [hqp]
  have hdrop : (body ++ [nl]).dropLast = body := by simp
  rw [hdrop]
  by_cases hnil : body = []
  · subst hnil
    have hlt : ([] ++ [nl]).length < 2 := by decide
    rw [if_pos hlt, pyRun_bind]
    have hpe := pyIntOfBytes_nil
    cases hp : pyIntOfBytes [] with
    | ok _ => rw [hp] at hpe; simp [isErr] at hpe
    | error _ => rw [pyLift_err]; exact trivial
  · have hlen : ¬ (body ++ [nl]).length < 2 := by
      have : body.length ≠ 0 := by simpa using hnil
      simp; omega
    rw [if_neg hlen]
    by_cases hz : (0 : UInt8) ∈ body
    · have hce : isErr (cLongFromLine (body ++ [nl])) = true := by
        cases he : isErr (cLongFromLine (body ++ [nl])) with
        | true => rfl
        | false => exact absurd (Or.inr (Or.inr (Or.inl ⟨Or.inr rfl, body, hpk, hz, he⟩))) hno
      have hpe := pyIntOfBytes_nul body hz
      rw [pyRun_bind]
      cases hp : pyIntOfBytes body with
      | ok _ => rw [hp] at hpe; simp [isErr] at hpe
      | error _ =>
        rw [cRun_bind]
        cases htop : cTopChecked.run c1 with
        | error _ => exact trivial
        | ok _ =>
          dsimp only
          rw [cRun_bind]
          cases hc : cLongFromLine (body ++ [nl]) with
          | ok _ => rw [hc] at hce; simp [isErr] at hce
          | error _ => rw [cLift_err, pyLift_err]; exact trivial
    · have hso := line_parse_same body hz
      rw [pyRun_bind]
      cases hp : pyIntOfBytes body with
      | error _ =>
        cases hc : cLongFromLine (body ++ [nl]) with
        | ok _ => rw [hc, hp] at hso; exact hso.elim
        | error _ =>
          rw [cRun_bind]
          cases cTopChecked.run c1 with
          | error _ => exact trivial
          | ok _ => dsimp only; rw [cRun_bind, cLift_err, pyLift_err]; exact trivial
      | ok vp =>
        cases hc : cLongFromLine (body ++ [nl]) with
        | error _ => rw [hc, hp] at hso; exact hso.elim
        | ok vc =>
          rw [hc, hp] at hso
          have heq : vp = vc := hso.symm
          subst heq
          rw [pyLift_ok]; dsimp only
          by_cases hneg : vp < 0
          · rw [if_pos hneg, cRun_bind]
            cases cTopChecked.run c1 with
            | error _ => exact trivial
            | ok _ =>
              dsimp only; rw [cRun_bind, cLift_ok]; dsimp only
              rw [cRun_bind]
              by_cases hltmin : vp < ssizeMin
              · rw [show asSsize vp = .error (.overflowError "Python int too large to convert to C ssize_t") by
                  unfold asSsize; rw [if_pos (Or.inl hltmin)], cLift_err]; exact trivial
              · rw [show asSsize vp = .ok vp by unfold asSsize; rw [if_neg (by unfold ssizeMax; omega)], cLift_ok]
                dsimp only; rw [if_pos hneg]; exact trivial
          · rw [if_neg hneg]
            have hle : vp ≤ ssizeMax := by
              by_cases hgt : vp > ssizeMax
              · exact absurd (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, body, vp, hpk, hp, hgt⟩)))) hno
              · omega
            have hpi : putIndex oPUT p = some vp.toNat := by
              unfold putIndex
              have h1 : oPUT ≠ oBINPUT := by decide
              have h2 : oPUT ≠ oLONG_BINPUT := by decide
              simp [h1, h2, hpk, hdrop, hp, show vp ≥ 0 by omega]
            have hkey : vp.toNat < 32 ∨ vp.toNat ≤ p.memo.length * 2 := by
              by_cases h32 : vp.toNat < 32
              · exact Or.inl h32
              · right
                by_cases hbig : vp.toNat > p.memo.length * 2
                · exact absurd (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨vp.toNat, hpi, by omega, hbig⟩))))) hno
                · omega
            have has : asSsize vp = .ok vp := by unfold asSsize; rw [if_neg (by unfold ssizeMin; omega)]
            have hm1 : p1.memo = p.memo := readline_memo hqp
            rw [pyRun_bind, cRun_bind]
            have htop_sim := sim_top p1 c1 hdr1
            cases hpt : pyTop.run p1 with
            | error _ =>
              cases hct : cTopChecked.run c1 with
              | error _ => exact trivial
              | ok _ => rw [hpt, hct] at htop_sim; exact htop_sim.elim
            | ok pr =>
              obtain ⟨x, p2⟩ := pr
              cases hct : cTopChecked.run c1 with
              | error _ =>
                rw [hpt, hct] at htop_sim; dsimp only
                cases hmp : (memoPutPy vp x).run p2 with
                | error _ => exact trivial
                | ok r => exact keeps_memoPut vp x p2 r.1 r.2 htop_sim.1 hmp
              | ok cr =>
                obtain ⟨y, c2⟩ := cr
                rw [hpt, hct] at htop_sim
                obtain ⟨hxy, hdr2⟩ := htop_sim
                subst hxy
                dsimp only
                rw [cRun_bind, cLift_ok]; dsimp only
                rw [cRun_bind, has, cLift_ok]; dsimp only
                rw [if_neg hneg]
                have hcast : (vp.toNat : Int) = vp := Int.toNat_of_nonneg (by omega)
                have hmp : p2.memo = p.memo := by rw [top_state hpt, hm1]
                have hput := sim_memoPut vp.toNat x p2 c2 hdr2 (by rw [hmp]; exact hkey)
                rw [hcast] at hput
                exact WOut.of_dOut hput

/-! ## `FRAME` handler -/

theorem keeps_chunkedFileRead (n : Nat) : Keeps (chunkedFileRead n) := by
  intro p a p' hd h
  rw [chunkedFileRead_run, fileRead_run] at h
  cases h
  exact ⟨by have := hd.1; simp; omega, hd.2⟩

theorem keeps_pyReadFrame (n : Nat) : Keeps (pyReadFrame n) := by
  intro p a p' hd h
  unfold pyReadFrame at h
  rw [pyRun_bind] at h
  cases hcf : (chunkedFileRead n).run p with
  | error _ => rw [hcf] at h; cases h
  | ok r =>
    obtain ⟨d, p1⟩ := r
    rw [hcf] at h; dsimp only at h
    have hd1 := keeps_chunkedFileRead n p d p1 hd hcf
    by_cases hlt : d.length < n
    · rw [if_pos hlt] at h; cases h
    · rw [if_neg hlt] at h
      have hlen : d.length = n := by
        rw [chunkedFileRead_run, fileRead_run] at hcf
        cases hcf
        have := List.length_take_le n (p.inp.drop p.pos)
        omega
      have hsz0 : n = 0 := by
        rw [chunkedFileRead_run, fileRead_run] at hcf
        cases hcf
        have h1 : p.inp.drop p.pos = [] := List.drop_of_length_le hd.1
        rw [h1, List.take_nil, List.length_nil] at hlen
        omega
      subst hsz0
      have hd_nil : d = [] := List.eq_nil_of_length_eq_zero hlen
      subst hd_nil
      cases h
      exact ⟨hd1.1, by simp [FrameDone]⟩

theorem keeps_pyStartFrame (n : Nat) : Keeps (pyStartFrame n) := by
  intro p a p' hd h
  unfold pyStartFrame at h
  rw [pyRun_get_bind] at h
  cases hf : p.frame with
  | none => rw [hf] at h; exact keeps_pyReadFrame n p a p' hd h
  | some fr =>
    obtain ⟨f, fp⟩ := fr
    rw [hf] at h; dsimp only at h
    have hfd : f.length ≤ fp := by have := hd.2; unfold FrameDone at this; rw [hf] at this; exact this
    rw [if_neg (by omega)] at h
    exact keeps_pyReadFrame n { p with frame := some (f, f.length) } a p'
      ⟨hd.1, by simp [FrameDone]⟩ h

theorem cLeaveFrame_false (c : CSt) :
    (cLeaveFrame false).run c = .ok ((), { c with inputLen := c.savedInputLen, frameEnd := none }) := rfl

theorem wsim_frame (p : PySt) (c : CSt) (h : DR p c) :
    WOut (fun _ _ => True) (cLoadFrame.run c) (pyLoadFrame.run p) := by
  unfold pyLoadFrame cLoadFrame
  refine WOut.bind_d (sim_unpack 8) p c h (fun b1 b2 p1 c1 _ _ hab hdr1 => ?_)
    (fun _ => keeps_ite _ (keeps_throw _) (keeps_pyStartFrame _))
  obtain ⟨rfl, _⟩ := hab
  by_cases hgt : leNat b1 > ssizeMaxN
  · rw [if_pos hgt]
    have hnone : calcBinsize b1 = none := by unfold calcBinsize; rw [if_pos hgt]
    rw [cRun_get_bind]
    cases hfe : c1.frameEnd with
    | none => simp [cOpenFrame, hnone, cThrow]; exact trivial
    | some fe =>
      dsimp only; split
      · exact trivial
      · rw [cRun_bind]; simp [cOpenFrame, hnone, cThrow]; exact trivial
  · rw [if_neg hgt]
    have hb : calcBinsize b1 = some (leNat b1) := by unfold calcBinsize; rw [if_neg hgt]
    let size := leNat b1
    have hrr := hdr1.rr
    have hinp := hdr1.inp
    have hopen_case : ∀ (c2 : CSt),
        c2.inp = p1.inp → c2.idx = p1.pos → c2.inputLen = p1.inp.length → c2.frameEnd = none →
        c2.stack = c1.stack → c2.marks = c1.marks → c2.memo = c1.memo → c2.memoDict = c1.memoDict →
        c2.memoLen = c1.memoLen → c2.memoSize = c1.memoSize → c2.heap = c1.heap → c2.proto = c1.proto →
        WOut (fun _ _ => True) ((cOpenFrame b1).run c2) ((pyReadFrame size).run p1) := by
      intro c2 hi2 hidx2 hil2 hfe2 hs2 hmk2 hme2 hmd2 hml2 hms2 hh2 hpr2
      unfold pyReadFrame
      rw [pyRun_bind, chunkedFileRead_run, fileRead_run]; dsimp only
      by_cases hfit : p1.pos + size ≤ p1.inp.length
      · have hlen : ((p1.inp.drop p1.pos).take size).length = size := by
          rw [List.length_take, List.length_drop]; omega
        rw [if_neg (by omega), cOpenFrame_ok hb (by omega)]
        refine ⟨trivial, ?_⟩
        refine ⟨hi2, ?_, hs2.trans hdr1.stack, hmk2.trans hdr1.marks,
          hdr1.memo.trans (by rw [hme2]), hmd2.trans hdr1.memoDict,
          hml2.trans hdr1.memoLen, by dsimp only; rw [hme2, hms2]; exact hdr1.memoKeys,
          by dsimp only; rw [hms2]; exact hdr1.memoSize32, hh2.trans hdr1.heap, hpr2.trans hdr1.proto, hdr1.size⟩
        unfold RR; dsimp only; rw [hlen, hidx2, Nat.add_sub_cancel]
        exact ⟨Nat.zero_le _, hfit, Or.inl ⟨rfl, Nat.le_add_left _ _, rfl, rfl, hil2, rfl⟩⟩
      · have hpos_le : p1.pos ≤ p1.inp.length := by
          cases hf : p1.frame with
          | none => simp only [RR, hf] at hrr; exact hrr.2.2.2
          | some fr => obtain ⟨f, fp⟩ := fr; simp only [RR, hf] at hrr; exact hrr.2.1
        rw [if_pos (by rw [List.length_take, List.length_drop]; omega)]
        obtain ⟨e, _, he⟩ := cRead_noframe c2 size (by omega) hfe2
        rw [cOpenFrame_err hb he]
        exact trivial
    unfold pyStartFrame
    rw [pyRun_get_bind, cRun_get_bind]
    cases hf : p1.frame with
    | none =>
      simp only [RR, hf] at hrr
      obtain ⟨hfe, hidx, hil, _⟩ := hrr
      rw [hfe]; dsimp only
      exact hopen_case c1 hinp hidx hil hfe rfl rfl rfl rfl rfl rfl rfl rfl
    | some fr =>
      obtain ⟨f, fp⟩ := fr
      simp only [RR, hf] at hrr
      obtain ⟨hfp, hpos, hA | hB⟩ := hrr
      · obtain ⟨hfe, hfl, hidx, hil, hsv, _⟩ := hA
        rw [hfe]; dsimp only
        by_cases hlt : fp < f.length
        · rw [if_pos hlt, if_pos (by omega)]; exact trivial
        · have hfpe : fp = f.length := by omega
          rw [pyRun_bind]
          rw [if_neg hlt, if_neg (by omega), cRun_bind]
          change WOut _ ((cOpenFrame b1).run { c1 with inputLen := c1.savedInputLen, frameEnd := none })
            ((pyReadFrame size).run { p1 with frame := some (f, f.length) })
          rw [pyReadFrame_frame_irrel]
          have hidx_eq : c1.idx = p1.pos := by omega
          exact hopen_case { c1 with inputLen := c1.savedInputLen, frameEnd := none }
            hinp hidx_eq (by dsimp only; exact hsv) rfl rfl rfl rfl rfl rfl rfl rfl rfl
      · obtain ⟨hfpe, hfe, hidx, hil⟩ := hB
        rw [hfe, hfpe]; dsimp only
        rw [pyRun_bind]
        rw [if_neg (Nat.lt_irrefl _)]
        change WOut _ ((cOpenFrame b1).run c1) ((pyReadFrame size).run { p1 with frame := some (f, f.length) })
        rw [pyReadFrame_frame_irrel]
        exact hopen_case c1 hinp hidx hil hfe rfl rfl rfl rfl rfl rfl rfl rfl

/-! ## Counted bytes & bytearray handlers -/

theorem pyRead_frame_of_some {n : Nat} {p p1 : PySt} {b f : Bytes} {fp1 : Nat}
    (hq : (pyRead n).run p = .ok (b, p1)) (hf1 : p1.frame = some (f, fp1)) :
    ∃ fp0, p.frame = some (f, fp0) ∧ fp1 = fp0 + n := by
  cases hf : p.frame with
  | none =>
    rw [read_none p hf, fileRead_run] at hq
    cases hq; simp [hf] at hf1
  | some fr =>
    obtain ⟨f0, fp0⟩ := fr
    by_cases hl : ((f0.drop fp0).take n).length = n
    · rw [read_frame_ok p f0 fp0 n hf hl] at hq
      cases hq
      simp only at hf1
      cases hf1
      exact ⟨fp0, rfl, rfl⟩
    · by_cases hd : (f0.drop fp0).take n = []
      · have hn : n ≠ 0 := by intro h0; subst h0; simp at hl
        rw [read_frame_empty p f0 fp0 n hf hd hn, fileRead_run] at hq
        cases hq; simp at hf1
      · have := List.length_take_le n (f0.drop fp0)
        obtain ⟨e, he⟩ := read_frame_short p f0 fp0 n hf hd (by omega)
        rw [he] at hq; cases hq

theorem keeps_pyReadinto (n : Nat) : Keeps (pyReadinto n) := by
  intro p a p' hd h
  unfold pyReadinto at h
  rw [pyRun_get_bind] at h
  cases hf : p.frame with
  | none =>
    rw [hf] at h; dsimp only at h
    rw [pyRun_bind, fileRead_run] at h
    cases h
    exact ⟨by have := hd.1; simp; omega, hd.2⟩
  | some fr =>
    obtain ⟨f, fp⟩ := fr
    rw [hf] at h; dsimp only at h
    have hfd : f.length ≤ fp := by have := hd.2; unfold FrameDone at this; rw [hf] at this; exact this
    have hd0 : (f.drop fp).take n = [] := by rw [List.drop_of_length_le hfd, List.take_nil]
    rw [hd0] at h
    by_cases hn : n = 0
    · subst hn
      simp only [List.length_nil, Nat.add_zero, and_false, if_false, Nat.lt_irrefl] at h
      cases h
      exact ⟨hd.1, by simp [FrameDone, hfd]⟩
    · simp only [List.length_nil, Nat.add_zero, true_and, if_pos hn, pyRun_bind, fileRead_run] at h
      cases h
      exact ⟨by have := hd.1; simp; omega, trivial⟩

theorem keeps_bytearrayLoop : ∀ fuel size cursize b, Keeps (bytearrayLoop fuel size cursize b)
  | 0, _, _, _ => keeps_pure _
  | fuel + 1, size, cursize, b =>
    keeps_ite _ (keeps_bind (keeps_read _) (fun _ => keeps_bytearrayLoop fuel size _ _)) (keeps_pure _)

theorem cReadInto_fit' (c : CSt) (n : Nat) (hn : 0 < n) (hle : c.idx + n ≤ c.inputLen)
    (hl : c.inputLen ≤ c.inp.length) :
    (cReadInto n).run c = .ok ((c.inp.drop c.idx).take n, { c with idx := c.idx + n }) :=
  cReadInto_fit c n hn hle hl

theorem cReadInto_zero_ok (c : CSt) (h : c.idx < c.inputLen) :
    (cReadInto 0).run c = .ok ([], c) := by
  have h0 : c.inputLen - c.idx > 0 := by omega
  simp only [StateT.run, cReadInto, Bind.bind, StateT.bind, Except.bind, get, getThe, MonadStateOf.get,
    StateT.get, set, MonadStateOf.set, StateT.set, pure, Except.pure, StateT.pure,
    if_pos h0, Nat.min_zero, List.take_zero, List.length_nil, Nat.add_zero, and_true, if_pos h0]

theorem cReadInto_zero_leave (c : CSt) (fe : Nat) (h0 : c.inputLen ≤ c.idx)
    (hf : c.frameEnd = some fe) (hs : c.idx < c.savedInputLen) :
    (cReadInto 0).run c = .ok ([], { c with inputLen := c.savedInputLen, frameEnd := none }) := by
  have hz : ¬ c.inputLen - c.idx > 0 := by omega
  have hs' : c.savedInputLen - c.idx > 0 := by omega
  obtain ⟨inp, idx, inputLen, frameEnd, saved, stack, marks, memo, memoSize, memoLen, memoDict, heap, proto⟩ := c
  simp only at h0 hf hs hz hs' ⊢
  subst hf
  simp [StateT.run, cReadInto, cLeaveFrame, Bind.bind, StateT.bind, Except.bind, get, getThe,
    MonadStateOf.get, StateT.get, set, MonadStateOf.set, StateT.set, pure, Except.pure, StateT.pure,
    modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, hz, hs']

theorem cReadInto_zero_err (c : CSt) (h0 : c.inputLen ≤ c.idx)
    (hs : c.frameEnd = none ∨ c.savedInputLen ≤ c.idx) :
    (cReadInto 0).run c = .error truncated := by
  have hz : ¬ c.inputLen - c.idx > 0 := by omega
  obtain ⟨inp, idx, inputLen, frameEnd, saved, stack, marks, memo, memoSize, memoLen, memoDict, heap, proto⟩ := c
  simp only at h0 hs hz ⊢
  rcases hs with hf | hle
  · subst hf
    simp [StateT.run, cReadInto, Bind.bind, StateT.bind, Except.bind, get, getThe, MonadStateOf.get,
      StateT.get, set, MonadStateOf.set, StateT.set, pure, Except.pure, StateT.pure, cThrow, throw,
      throwThe, MonadExceptOf.throw, StateT.lift, hz]
  · cases frameEnd with
    | none =>
      simp [StateT.run, cReadInto, Bind.bind, StateT.bind, Except.bind, get, getThe, MonadStateOf.get,
        StateT.get, set, MonadStateOf.set, StateT.set, pure, Except.pure, StateT.pure, cThrow, throw,
        throwThe, MonadExceptOf.throw, StateT.lift, hz]
    | some fe =>
      have hs' : ¬ saved - idx > 0 := by omega
      simp [StateT.run, cReadInto, cLeaveFrame, Bind.bind, StateT.bind, Except.bind, get, getThe,
        MonadStateOf.get, StateT.get, set, MonadStateOf.set, StateT.set, pure, Except.pure, StateT.pure,
        modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, cThrow, throw, throwThe,
        MonadExceptOf.throw, StateT.lift, hz, hs']

theorem cReadInto_straddle_err (c : CSt) (n fe : Nat) (hf : c.frameEnd = some fe)
    (hpos : 0 < c.inputLen - c.idx) (hlt : c.inputLen - c.idx < n) (hl : c.inputLen ≤ c.inp.length) :
    (cReadInto n).run c = .error (unpicklingError "pickle exhausted before end of frame") := by
  have hmin : min (c.inputLen - c.idx) n = c.inputLen - c.idx := by omega
  have hlen : ((c.inp.drop c.idx).take (c.inputLen - c.idx)).length = c.inputLen - c.idx := by
    rw [List.length_take, List.length_drop]; omega
  have hne : min (c.inputLen - c.idx) (c.inp.length - c.idx) ≠ n := by omega
  obtain ⟨inp, idx, inputLen, frameEnd, saved, stack, marks, memo, memoSize, memoLen, memoDict, heap, proto⟩ := c
  simp only at hf hpos hlt hl hmin hlen hne ⊢
  subst hf
  have hdec : decide (inputLen - idx > 0) = true := decide_eq_true hpos
  have hmin2 : min (inputLen - idx) (inp.length - idx) = inputLen - idx := by omega
  have hne' : inputLen - idx ≠ n := by omega
  simp [StateT.run, cReadInto, cLeaveFrame, Bind.bind, StateT.bind, Except.bind, get, getThe,
    MonadStateOf.get, StateT.get, set, MonadStateOf.set, StateT.set, pure, Except.pure, StateT.pure,
    modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet,
    cThrow, throw, throwThe, MonadExceptOf.throw, StateT.lift, Function.comp,
    hpos, hmin, hmin2, hlen, hne, hne', hdec]

theorem cReadInto_leave_short_err (c : CSt) (n fe : Nat) (hf : c.frameEnd = some fe)
    (h0 : c.inputLen ≤ c.idx) (hgt : c.savedInputLen < c.idx + n) (hl : c.savedInputLen ≤ c.inp.length) :
    (cReadInto n).run c = .error truncated := by
  have hz : ¬ c.inputLen - c.idx > 0 := by omega
  obtain ⟨inp, idx, inputLen, frameEnd, saved, stack, marks, memo, memoSize, memoLen, memoDict, heap, proto⟩ := c
  simp only at hf h0 hgt hl hz ⊢
  subst hf
  by_cases hs : saved - idx > 0
  · have hmin : min (saved - idx) n = saved - idx := by omega
    have hlen : ((inp.drop idx).take (saved - idx)).length = saved - idx := by
      rw [List.length_take, List.length_drop]; omega
    have hmin2 : min (saved - idx) (inp.length - idx) = saved - idx := by omega
    have hmin3 : min (saved - idx) (min n (inp.length - idx)) = saved - idx := by omega
    have hne' : saved - idx ≠ n := by omega
    have hdec : decide (inputLen - idx > 0) = false := decide_eq_false hz
    simp [StateT.run, cReadInto, cLeaveFrame, Bind.bind, StateT.bind, Except.bind, get, getThe,
      MonadStateOf.get, StateT.get, set, MonadStateOf.set, StateT.set, pure, Except.pure,
      modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, cThrow, throw, throwThe,
      MonadExceptOf.throw, StateT.lift, Function.comp,
      hz, hs, hmin, hmin2, hmin3, hlen, hne', hdec, Bool.false_eq_true, ite_false]
  · simp [StateT.run, cReadInto, cLeaveFrame, Bind.bind, StateT.bind, Except.bind, get, getThe,
      MonadStateOf.get, StateT.get, set, MonadStateOf.set, StateT.set, pure, Except.pure, StateT.pure,
      modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, cThrow, throw, throwThe,
      MonadExceptOf.throw, StateT.lift, Function.comp, hz, hs]

theorem cReadInto_noframe_short_err (c : CSt) (n : Nat) (hf : c.frameEnd = none)
    (hgt : c.inputLen < c.idx + n) :
    (cReadInto n).run c = .error truncated := by
  by_cases hpos : c.inputLen - c.idx > 0
  · have hmin : min (c.inputLen - c.idx) n = c.inputLen - c.idx := by omega
    have hlen : ((c.inp.drop c.idx).take (c.inputLen - c.idx)).length ≤ c.inputLen - c.idx :=
      List.length_take_le _ _
    have hne : min (c.inputLen - c.idx) (c.inp.length - c.idx) ≠ n := by omega
    simp [StateT.run, cReadInto, Bind.bind, StateT.bind, Except.bind, get, getThe, MonadStateOf.get,
      StateT.get, set, MonadStateOf.set, StateT.set, pure, Except.pure, StateT.pure, cThrow, throw,
      throwThe, MonadExceptOf.throw, StateT.lift, Function.comp, hf, hpos, hmin, hne]
  · simp [StateT.run, cReadInto, Bind.bind, StateT.bind, Except.bind, get, getThe, MonadStateOf.get,
      StateT.get, set, MonadStateOf.set, StateT.set, pure, Except.pure, StateT.pure, cThrow, throw,
      throwThe, MonadExceptOf.throw, StateT.lift, Function.comp, hf, hpos]

theorem take_add_exact (inp : Bytes) (start prev delta : Nat) (h : start + prev ≤ inp.length) :
    (inp.drop start).take prev ++ (inp.drop (start + prev)).take delta =
      (inp.drop start).take (prev + delta) := by
  rw [List.take_add, List.drop_drop]

theorem cReadChunks_fit : ∀ (fuel size cursize prevsize start : Nat) (acc : Bytes) (c : CSt),
    0 < cursize → prevsize < cursize → cursize ≤ size → size - cursize + 1 ≤ fuel →
    start + size ≤ c.inputLen → c.inputLen ≤ c.inp.length →
    c.idx = start + prevsize → acc = (c.inp.drop start).take prevsize →
    (cReadChunks fuel size cursize prevsize acc).run c =
      .ok ((c.inp.drop start).take size, { c with idx := start + size })
  | 0, _, _, _, _, _, _, _, _, _, hf, _, _, _, _ => by omega
  | fuel + 1, size, cursize, prevsize, start, acc, c, hcpos, hlt, hle, hf, hfit, hil, hidx, hacc => by
    rw [cReadChunks_succ, cRun_bind]
    have hd : 0 < cursize - prevsize := by omega
    rw [cReadInto_fit c (cursize - prevsize) hd (by omega) hil]
    dsimp only
    rw [hidx, hacc, take_add_exact c.inp start prevsize (cursize - prevsize) (by omega),
      show prevsize + (cursize - prevsize) = cursize by omega,
      show start + prevsize + (cursize - prevsize) = start + cursize by omega]
    by_cases hdone : cursize ≥ size
    · rw [if_pos hdone]
      have heq : cursize = size := by omega
      subst heq; rfl
    · rw [if_neg hdone]
      exact cReadChunks_fit fuel size (cursize + min cursize (size - cursize)) cursize start _
        { c with idx := start + cursize } (by omega) (by omega) (by omega) (by omega) hfit hil rfl rfl

theorem cReadChunks_flat_short : ∀ (fuel size cursize prevsize start : Nat) (acc : Bytes) (c : CSt),
    0 < cursize → prevsize < cursize → cursize ≤ size → size - cursize + 1 ≤ fuel →
    c.frameEnd = none → c.inp.length < start + size → c.inputLen = c.inp.length →
    c.idx = start + prevsize →
    (cReadChunks fuel size cursize prevsize acc).run c = .error truncated
  | 0, _, _, _, _, _, _, _, _, _, hf, _, _, _, _ => by omega
  | fuel + 1, size, cursize, prevsize, start, acc, c, hcpos, hlt, hle, hf, hfe, hshort, hil, hidx => by
    rw [cReadChunks_succ, cRun_bind]
    have hd : 0 < cursize - prevsize := by omega
    by_cases hfit : start + cursize ≤ c.inputLen
    · rw [cReadInto_fit c (cursize - prevsize) hd (by omega) (Nat.le_of_eq hil)]
      dsimp only
      have hnd : ¬ cursize ≥ size := by omega
      rw [hidx, show start + prevsize + (cursize - prevsize) = start + cursize by omega, if_neg hnd]
      exact cReadChunks_flat_short fuel size (cursize + min cursize (size - cursize)) cursize start _
        { c with idx := start + cursize } (by omega) (by omega) (by omega) (by omega) hfe hshort hil rfl
    · rw [cReadInto_noframe_short_err c (cursize - prevsize) hfe (by omega)]

theorem bytearrayLoop_flat : ∀ (fuel size cursize start : Nat) (b : Bytes) (p : PySt),
    p.frame = none → b = (p.inp.drop start).take cursize → p.pos = start + b.length →
    cursize ≤ size → size - cursize ≤ fuel → (cursize = 0 → size = 0) →
    (bytearrayLoop fuel size cursize b).run p =
      .ok ((p.inp.drop start).take size,
        { p with pos := start + ((p.inp.drop start).take size).length })
  | 0, size, cursize, start, b, p, _, hb, hp, hle, hf, _ => by
    have he : cursize = size := by omega
    subst he; subst hb; show Except.ok _ = _; rw [with_pos p _ hp]
  | fuel + 1, size, cursize, start, b, p, hfr, hb, hp, hle, hf, hc => by
    by_cases hcond : cursize < size ∧ b.length = cursize
    · have hd : min cursize (size - cursize) ≠ 0 := by have := hc; omega
      generalize hdelta : min cursize (size - cursize) = delta at hd
      rw [show (bytearrayLoop (fuel + 1) size cursize b).run p =
          (do let d ← pyRead delta; bytearrayLoop fuel size (cursize + delta) (b ++ d)).run p by
        simp only [bytearrayLoop]; rw [if_pos hcond, hdelta]]
      rw [pyRun_bind, read_none p hfr, fileRead_run]; dsimp only
      subst hb
      have hkey := fileRead_append p.inp start cursize delta
      rw [← hp] at hkey
      exact bytearrayLoop_flat fuel size (cursize + delta) start _ _ hfr hkey
        (by show p.pos + _ = _; rw [List.length_append]; omega) (by omega) (by omega) (by omega)
    · rw [show (bytearrayLoop (fuel + 1) size cursize b).run p = .ok (b, p) by
        simp only [bytearrayLoop]; rw [if_neg hcond]; rfl]
      have hb2 : b = (p.inp.drop start).take size := by
        by_cases hlt : cursize < size
        · have hsh : b.length ≠ cursize := fun e => hcond ⟨hlt, e⟩
          subst hb
          have h1 : ((p.inp.drop start).take cursize).length < cursize := by
            have := List.length_take_le cursize (p.inp.drop start); omega
          rw [List.length_take] at h1
          rw [List.take_of_length_le (by omega), List.take_of_length_le (by omega)]
        · have he : cursize = size := by omega
          subst he; exact hb
      rw [← hb2, with_pos p _ hp]

theorem bytearrayLoop_inFrame : ∀ (fuel size cursize start : Nat) (f b : Bytes) (p : PySt),
    p.frame = some (f, start + cursize) → b = (f.drop start).take cursize →
    start + size ≤ f.length → cursize ≤ size → size - cursize ≤ fuel → (cursize = 0 → size = 0) →
    (bytearrayLoop fuel size cursize b).run p =
      .ok ((f.drop start).take size, { p with frame := some (f, start + size) })
  | 0, size, cursize, start, f, b, p, hfr, hb, hfit, hle, hf, _ => by
    have he : cursize = size := by omega
    subst he; subst hb; show Except.ok _ = _
    cases p; simp only at hfr; subst hfr; rfl
  | fuel + 1, size, cursize, start, f, b, p, hfr, hb, hfit, hle, hf, hc => by
    by_cases hcond : cursize < size ∧ b.length = cursize
    · have hd : min cursize (size - cursize) ≠ 0 := by have := hc; omega
      generalize hdelta : min cursize (size - cursize) = delta at hd
      rw [show (bytearrayLoop (fuel + 1) size cursize b).run p =
          (do let d ← pyRead delta; bytearrayLoop fuel size (cursize + delta) (b ++ d)).run p by
        simp only [bytearrayLoop]; rw [if_pos hcond, hdelta]]
      have hlen : ((f.drop (start + cursize)).take delta).length = delta := by
        rw [List.length_take, List.length_drop]; omega
      rw [pyRun_bind, read_frame_ok p f (start + cursize) delta hfr hlen]; dsimp only
      have hkey := take_add_exact f start cursize delta (by omega)
      rw [← hb] at hkey
      exact bytearrayLoop_inFrame fuel size (cursize + delta) start f _ _
        (by show some (f, start + cursize + delta) = _; rw [Nat.add_assoc]) hkey hfit
        (by omega) (by omega) (by omega)
    · rw [show (bytearrayLoop (fuel + 1) size cursize b).run p = .ok (b, p) by
        simp only [bytearrayLoop]; rw [if_neg hcond]; rfl]
      have hbl : b.length = cursize := by rw [hb, List.length_take, List.length_drop]; omega
      have he : cursize = size := by omega
      subst he; subst hb
      cases p; simp only at hfr; subst hfr; rfl

theorem wsim_read_chunks (p : PySt) (c : CSt) (size : Nat) (h : DR p c)
    (hstrad : ∀ f fp, p.frame = some (f, fp) → fp < f.length → f.length < fp + size → size < minReadBufSize) :
    WOut (fun a b => a = b ∧ b.length = size)
      ((cReadChunks (size + 1) size (min size cMinReadBufSize) 0 []).run c)
      ((pyRead size).run p) := by
  have hcm : cMinReadBufSize = minReadBufSize := rfl
  have hmpos : 0 < minReadBufSize := by decide
  have hinp := h.inp
  have hlen_inp : c.inp.length = p.inp.length := congrArg List.length hinp
  have hrr := h.rr
  by_cases hz : size = 0
  · subst hz
    rw [show min 0 cMinReadBufSize = 0 by simp, cReadChunks_succ, cRun_bind, Nat.sub_zero]
    cases hf : p.frame with
    | none =>
      simp only [RR, hf] at hrr; obtain ⟨hfe, hidx, hil, hpos⟩ := hrr
      rw [read_none p hf, fileRead_run]; simp only [List.take_zero, List.length_nil, Nat.add_zero]
      by_cases hlt : c.idx < c.inputLen
      · rw [cReadInto_zero_ok c hlt]; dsimp only; rw [if_pos (Nat.le_refl _)]
        exact ⟨⟨rfl, rfl⟩, h.rd (by unfold RR; dsimp only; rw [hf]; exact ⟨hfe, hidx, hil, hpos⟩)⟩
      · rw [cReadInto_zero_err c (by omega) (Or.inl hfe)]
        exact ⟨by dsimp only; omega, by simp [FrameDone, hf]⟩
    | some fr =>
      obtain ⟨f, fp⟩ := fr
      simp only [RR, hf] at hrr; obtain ⟨hfp, hpos, hA | hB⟩ := hrr
      · obtain ⟨hfe, hfl, hidx, hil, hsv, hfs⟩ := hA
        rw [read_frame_ok p f fp 0 hf (by simp)]; simp only [List.take_zero, Nat.add_zero]
        by_cases hlt : c.idx < c.inputLen
        · rw [cReadInto_zero_ok c hlt]; dsimp only; rw [if_pos (Nat.le_refl _)]
          exact ⟨⟨rfl, rfl⟩, h.rd (by simp only [RR]; exact ⟨hfp, hpos, Or.inl ⟨hfe, hfl, hidx, hil, hsv, hfs⟩⟩)⟩
        · have hfpe : fp = f.length := by omega
          by_cases hs : c.idx < c.savedInputLen
          · rw [cReadInto_zero_leave c p.pos (by omega) hfe hs]; dsimp only; rw [if_pos (Nat.le_refl _)]
            exact ⟨⟨rfl, rfl⟩, h.rd (by unfold RR; dsimp only; exact ⟨hfp, hpos, Or.inr ⟨hfpe, rfl, by omega, hsv⟩⟩)⟩
          · rw [cReadInto_zero_err c (by omega) (Or.inr (by omega))]
            exact ⟨by dsimp only; omega, by simp [hf, FrameDone, hfpe]⟩
      · obtain ⟨hfpe, hfe, hidx, hil⟩ := hB
        rw [read_frame_ok p f fp 0 hf (by simp)]; simp only [List.take_zero, Nat.add_zero]
        by_cases hlt : c.idx < c.inputLen
        · rw [cReadInto_zero_ok c hlt]; dsimp only; rw [if_pos (Nat.le_refl _)]
          exact ⟨⟨rfl, rfl⟩, h.rd (by simp only [RR]; exact ⟨hfp, hpos, Or.inr ⟨hfpe, hfe, hidx, hil⟩⟩)⟩
        · rw [cReadInto_zero_err c (by omega) (Or.inl hfe)]
          exact ⟨by dsimp only; omega, by simp [hf, FrameDone, hfpe]⟩
  · -- size > 0
    have hcm_val : cMinReadBufSize = 1048576 := by decide
    have hm_val : minReadBufSize = 1048576 := by decide
    let cur := min size cMinReadBufSize
    have hcur_def : min size cMinReadBufSize = cur := rfl
    have hcur_pos : 0 < cur := by simp only [cur, hcm_val]; omega
    cases hf : p.frame with
    | none =>
      simp only [RR, hf] at hrr; obtain ⟨hfe, hidx, hil, hpos⟩ := hrr
      rw [read_none p hf, fileRead_run]
      by_cases hfit : p.pos + size ≤ p.inp.length
      · rw [hcur_def, cReadChunks_fit (size + 1) size cur 0 c.idx [] c hcur_pos hcur_pos (by omega) (by omega)
          (by omega) (by omega) rfl rfl]
        have hlen : ((p.inp.drop p.pos).take size).length = size := by
          rw [List.length_take, List.length_drop]; omega
        refine ⟨⟨by rw [hinp, hidx], by rw [hinp, hidx]; exact hlen⟩, ?_⟩
        exact h.rd (by unfold RR; dsimp only; rw [hf]; exact ⟨hfe, by omega, hil, by omega⟩)
      · rw [hcur_def, cReadChunks_flat_short (size + 1) size cur 0 c.idx [] c hcur_pos hcur_pos (by omega) (by omega)
          hfe (by omega) (by omega) rfl]
        exact ⟨by dsimp only; rw [List.length_take, List.length_drop]; omega, by simp [FrameDone, hf]⟩
    | some fr =>
      obtain ⟨f, fp⟩ := fr
      simp only [RR, hf] at hrr; obtain ⟨hfp, hpos, hA | hB⟩ := hrr
      · obtain ⟨hfe, hfl, hidx, hil, hsv, hfs⟩ := hA
        by_cases hfit : fp + size ≤ f.length
        · have hlen : ((f.drop fp).take size).length = size := by
            rw [List.length_take, List.length_drop]; omega
          rw [read_frame_ok p f fp size hf hlen, hcur_def,
            cReadChunks_fit (size + 1) size cur 0 c.idx [] c hcur_pos hcur_pos (by omega) (by omega)
              (by omega) (by omega) rfl rfl]
          have htk : (f.drop fp).take size = (c.inp.drop c.idx).take size := by
            rw [hinp]; exact frame_take hfs hfp hfl hidx (by omega)
          refine ⟨⟨htk, by rw [← htk]; exact hlen⟩, ?_⟩
          exact h.rd (by simp only [RR]; exact ⟨by omega, hpos, Or.inl ⟨hfe, hfl, by omega, hil, hsv, hfs⟩⟩)
        · by_cases hmid : fp < f.length
          · have hltm := hstrad f fp hf hmid (by omega)
            have hcur_eq : cur = size := by simp only [cur, hcm_val]; omega
            have hne : (f.drop fp).take size ≠ [] := by
              intro e; have := congrArg List.length e
              rw [List.length_take, List.length_drop] at this; simp at this; omega
            have hsh : ((f.drop fp).take size).length < size := by
              rw [List.length_take, List.length_drop]; omega
            obtain ⟨ep, hep⟩ := read_frame_short p f fp size hf hne hsh
            rw [hep, cReadChunks_succ, cRun_bind, Nat.sub_zero, hcur_def, hcur_eq,
              cReadInto_straddle_err c size p.pos hfe (by omega) (by omega) (by omega)]
            exact trivial
          · have hfpe : fp = f.length := by omega
            have hd : (f.drop fp).take size = [] := by rw [hfpe, List.drop_length, List.take_nil]
            rw [read_frame_empty p f fp size hf hd hz, fileRead_run]
            rw [cReadChunks_succ, cRun_bind, Nat.sub_zero, hcur_def]
            by_cases hfit1 : p.pos + cur ≤ p.inp.length
            · rw [cReadInto_at_end c cur p.pos hcur_pos (by omega) hfe (by omega) (by omega)]
              simp only [List.nil_append]
              by_cases hfit2 : p.pos + size ≤ p.inp.length
              · by_cases hdone : cur ≥ size
                · rw [if_pos hdone]
                  have heq : cur = size := by simp only [cur] at hdone ⊢; omega
                  have hlen : ((p.inp.drop p.pos).take size).length = size := by
                    rw [List.length_take, List.length_drop]; omega
                  refine ⟨⟨by rw [hinp, show c.idx = p.pos by omega, heq],
                           by rw [hinp, show c.idx = p.pos by omega, heq]; exact hlen⟩, ?_⟩
                  exact h.rd (by unfold RR; dsimp only; exact ⟨rfl, by omega, hsv, by rw [hlen]; omega⟩)
                · rw [if_neg hdone]
                  have hc_fit := cReadChunks_fit size size (cur + min cur (size - cur)) cur c.idx
                    ((c.inp.drop c.idx).take cur)
                    { c with inputLen := c.savedInputLen, frameEnd := none, idx := c.idx + cur }
                    (by omega) (by omega) (by omega) (by omega) (by dsimp only; omega) (by dsimp only; omega) rfl rfl
                  rw [hc_fit]
                  have hlen : ((p.inp.drop p.pos).take size).length = size := by
                    rw [List.length_take, List.length_drop]; omega
                  refine ⟨⟨by rw [hinp, show c.idx = p.pos by omega],
                           by rw [hinp, show c.idx = p.pos by omega]; exact hlen⟩, ?_⟩
                  exact h.rd (by unfold RR; dsimp only; exact ⟨rfl, by omega, hsv, by rw [hlen]; omega⟩)
              · by_cases hdone : cur ≥ size
                · simp only [cur] at hdone; omega
                · rw [if_neg hdone]
                  rw [cReadChunks_flat_short size size (cur + min cur (size - cur)) cur c.idx
                    ((c.inp.drop c.idx).take cur)
                    { c with inputLen := c.savedInputLen, frameEnd := none, idx := c.idx + cur }
                    (by omega) (by omega) (by omega) (by omega) rfl (by dsimp only; omega) (hsv.trans hlen_inp.symm) rfl]
                  exact ⟨by dsimp only; rw [List.length_take, List.length_drop]; omega, by simp [FrameDone, hf]⟩
            · rw [cReadInto_leave_short_err c cur p.pos hfe (by omega) (by omega) (by omega)]
              exact ⟨by dsimp only; rw [List.length_take, List.length_drop]; omega, by simp [FrameDone, hf]⟩
      · obtain ⟨hfpe, hfe, hidx, hil⟩ := hB
        have hd : (f.drop fp).take size = [] := by rw [hfpe, List.drop_length, List.take_nil]
        rw [read_frame_empty p f fp size hf hd hz, fileRead_run]
        by_cases hfit : p.pos + size ≤ p.inp.length
        · rw [hcur_def, cReadChunks_fit (size + 1) size cur 0 c.idx [] c hcur_pos hcur_pos (by omega) (by omega)
            (by omega) (by omega) rfl rfl]
          have hlen : ((p.inp.drop p.pos).take size).length = size := by
            rw [List.length_take, List.length_drop]; omega
          refine ⟨⟨by rw [hinp, hidx], by rw [hinp, hidx]; exact hlen⟩, ?_⟩
          exact h.rd (by unfold RR; dsimp only; exact ⟨hfe, by omega, hil, by omega⟩)
        · rw [hcur_def, cReadChunks_flat_short (size + 1) size cur 0 c.idx [] c hcur_pos hcur_pos (by omega) (by omega)
            hfe (by omega) (by omega) rfl]
          exact ⟨by dsimp only; rw [List.length_take, List.length_drop]; omega, by simp [FrameDone, hf]⟩

theorem wsim_bytearray_chunks (p : PySt) (c : CSt) (size : Nat) (h : DR p c)
    (hstrad : ∀ f fp, p.frame = some (f, fp) → fp < f.length → f.length < fp + size → size < minReadBufSize) :
    WOut (fun a b => a = b ∧ b.length = size)
      ((cReadChunks (size + 1) size (min size cMinReadBufSize) 0 []).run c)
      ((do let cur := min size minReadBufSize
           let (b, r) ← pyReadinto cur
           if r = cur then bytearrayLoop size size cur b else pure b).run p) := by
  have hcm : cMinReadBufSize = minReadBufSize := rfl
  have hm_val : minReadBufSize = 1048576 := by decide
  have hmpos : 0 < minReadBufSize := by decide
  have hinp := h.inp
  have hlen_inp : c.inp.length = p.inp.length := congrArg List.length hinp
  have hrr := h.rr
  let cur := min size minReadBufSize
  have hcur_def : min size cMinReadBufSize = cur := by rw [hcm]
  by_cases hz : size = 0
  · subst hz
    have hpy : (do let cur := min 0 minReadBufSize; let (b, r) ← pyReadinto cur; if r = cur then bytearrayLoop 0 0 cur b else pure b).run p =
        (pyRead 0).run p := by
      have hm0 : min 0 minReadBufSize = 0 := by simp
      rw [hm0]
      cases hf : p.frame with
      | none =>
        rw [read_none p hf, fileRead_run]; unfold pyReadinto
        rw [pyRun_bind, pyRun_get_bind, hf]; dsimp only
        rw [pyRun_bind, fileRead_run]; dsimp only
        rw [pyRun_pure]; dsimp only; rw [if_pos rfl]
        cases p; simp only at hf; subst hf; rfl
      | some fr =>
        obtain ⟨f, fp⟩ := fr
        rw [read_frame_ok p f fp 0 hf (by simp)]; unfold pyReadinto
        rw [pyRun_bind, pyRun_get_bind, hf]; dsimp only
        simp only [Nat.zero_eq, List.take_zero, List.length_nil, Nat.add_zero, and_false, ite_false,
          Nat.lt_irrefl, pyRun_pure, ite_true, bytearrayLoop, hf]
        cases p; simp only at hf; subst hf; rfl
    rw [hpy]
    exact wsim_read_chunks p c 0 h hstrad
  · have hcur_pos : 0 < cur := by simp only [cur, hm_val]; omega
    rw [pyRun_bind]
    cases hf : p.frame with
    | none =>
      simp only [RR, hf] at hrr; obtain ⟨hfe, hidx, hil, hpos⟩ := hrr
      have hri : (pyReadinto cur).run p = .ok (((p.inp.drop p.pos).take cur, cur),
          { p with pos := p.pos + ((p.inp.drop p.pos).take cur).length }) := by
        unfold pyReadinto; rw [pyRun_get_bind, hf]; dsimp only
        rw [pyRun_bind, fileRead_run]; dsimp only
        rw [pyRun_pure]; cases p; simp only at hf; subst hf; rfl
      rw [hri]; dsimp only; rw [if_pos rfl]
      have hbl := bytearrayLoop_flat size size cur p.pos ((p.inp.drop p.pos).take cur)
        { p with pos := p.pos + ((p.inp.drop p.pos).take cur).length } hf rfl rfl (by omega) (by omega) (by omega)
      dsimp only [cur] at hbl
      rw [hbl]
      by_cases hfit : p.pos + size ≤ p.inp.length
      · rw [hcur_def, cReadChunks_fit (size + 1) size cur 0 c.idx [] c hcur_pos hcur_pos (by omega) (by omega)
          (by omega) (by omega) rfl rfl]
        have hlen : ((p.inp.drop p.pos).take size).length = size := by
          rw [List.length_take, List.length_drop]; omega
        refine ⟨⟨by rw [hinp, hidx], by rw [hinp, hidx]; exact hlen⟩, ?_⟩
        exact h.rd (by unfold RR; dsimp only; rw [hf]; exact ⟨hfe, by omega, hil, by omega⟩)
      · rw [hcur_def, cReadChunks_flat_short (size + 1) size cur 0 c.idx [] c hcur_pos hcur_pos (by omega) (by omega)
          hfe (by omega) (by omega) rfl]
        exact ⟨by dsimp only; rw [List.length_take, List.length_drop]; omega, by simp [FrameDone, hf]⟩
    | some fr =>
      obtain ⟨f, fp⟩ := fr
      simp only [RR, hf] at hrr; obtain ⟨hfp, hpos, hA | hB⟩ := hrr
      · obtain ⟨hfe, hfl, hidx, hil, hsv, hfs⟩ := hA
        by_cases hfit : fp + size ≤ f.length
        · have hcl : ((f.drop fp).take cur).length = cur := by
            rw [List.length_take, List.length_drop]; omega
          have hri : (pyReadinto cur).run p = .ok (((f.drop fp).take cur, cur),
              { p with frame := some (f, fp + cur) }) := by
            unfold pyReadinto; rw [pyRun_get_bind, hf]; dsimp only
            simp [hcl, show ¬ ((f.drop fp).take cur).length < cur by omega,
              show ¬ (((f.drop fp).take cur).length = 0 ∧ cur ≠ 0) by omega]
            rfl
          rw [hri]; dsimp only; rw [if_pos rfl]
          rw [bytearrayLoop_inFrame size size cur fp f _ _ rfl rfl hfit (by omega) (by omega) (by omega)]
          rw [hcur_def, cReadChunks_fit (size + 1) size cur 0 c.idx [] c hcur_pos hcur_pos (by omega) (by omega)
            (by omega) (by omega) rfl rfl]
          have htk : (f.drop fp).take size = (c.inp.drop c.idx).take size := by
            rw [hinp]; exact frame_take hfs hfp hfl hidx (by omega)
          have hlen : ((f.drop fp).take size).length = size := by
            rw [List.length_take, List.length_drop]; omega
          refine ⟨⟨htk, by rw [← htk]; exact hlen⟩, ?_⟩
          exact h.rd (by unfold RR; dsimp only; exact ⟨by omega, hpos, Or.inl ⟨hfe, hfl, by omega, hil, hsv, hfs⟩⟩)
        · by_cases hmid : fp < f.length
          · have hltm := hstrad f fp hf hmid (by omega)
            have hcur_eq : cur = size := by omega
            have hcl_pos : 0 < ((f.drop fp).take cur).length := by
              rw [List.length_take, List.length_drop]; omega
            have hcl_lt : ((f.drop fp).take cur).length < cur := by
              rw [List.length_take, List.length_drop]; omega
            have hri : ∃ e, (pyReadinto cur).run p = .error e := by
              refine ⟨unpicklingError "pickle exhausted before end of frame", ?_⟩
              unfold pyReadinto; rw [pyRun_get_bind, hf]; dsimp only
              simp only [List.length_take, List.length_drop]
              rw [if_neg (by omega), if_pos (by omega)]
              rfl
            obtain ⟨e, he⟩ := hri
            rw [he, cReadChunks_succ, cRun_bind, Nat.sub_zero,
              show min size cMinReadBufSize = size by rw [hcm]; exact hcur_eq,
              cReadInto_straddle_err c size p.pos hfe (by omega) (by omega) (by omega)]
            exact trivial
          · have hfpe : fp = f.length := by omega
            have hd : (f.drop fp).take cur = [] := by rw [hfpe, List.drop_length, List.take_nil]
            have hri : (pyReadinto cur).run p = .ok (((p.inp.drop p.pos).take cur, cur),
                { p with frame := none, pos := p.pos + ((p.inp.drop p.pos).take cur).length }) :=
              pyReadinto_empty_frame p f fp cur hf hd (by omega)
            rw [hri]; dsimp only; rw [if_pos rfl]
            have hbl := bytearrayLoop_flat size size cur p.pos ((p.inp.drop p.pos).take cur)
              { p with frame := none, pos := p.pos + ((p.inp.drop p.pos).take cur).length }
              rfl rfl rfl (by omega) (by omega) (by omega)
            dsimp only [cur] at hbl
            rw [hbl]
            rw [cReadChunks_succ, cRun_bind, Nat.sub_zero,
              show min size cMinReadBufSize = cur by rw [hcm]]
            by_cases hfit1 : p.pos + cur ≤ p.inp.length
            · rw [cReadInto_at_end c cur p.pos hcur_pos (by omega) hfe (by omega) (by omega)]
              simp only [List.nil_append]
              by_cases hfit2 : p.pos + size ≤ p.inp.length
              · by_cases hdone : cur ≥ size
                · rw [if_pos hdone]
                  have heq : cur = size := by omega
                  have hlen : ((p.inp.drop p.pos).take size).length = size := by
                    rw [List.length_take, List.length_drop]; omega
                  refine ⟨⟨by rw [hinp, show c.idx = p.pos by omega, heq],
                           by rw [hinp, show c.idx = p.pos by omega, heq]; exact hlen⟩, ?_⟩
                  exact h.rd (by unfold RR; dsimp only; exact ⟨rfl, by omega, hsv, by rw [hlen]; omega⟩)
                · rw [if_neg hdone]
                  rw [cReadChunks_fit size size (cur + min cur (size - cur)) cur c.idx
                    ((c.inp.drop c.idx).take cur)
                    { c with inputLen := c.savedInputLen, frameEnd := none, idx := c.idx + cur }
                    (by omega) (by omega) (by omega) (by omega) (by dsimp only; omega) (by dsimp only; omega) rfl rfl]
                  have hlen : ((p.inp.drop p.pos).take size).length = size := by
                    rw [List.length_take, List.length_drop]; omega
                  refine ⟨⟨by rw [hinp, show c.idx = p.pos by omega],
                           by rw [hinp, show c.idx = p.pos by omega]; exact hlen⟩, ?_⟩
                  exact h.rd (by unfold RR; dsimp only; exact ⟨rfl, by omega, hsv, by rw [hlen]; omega⟩)
              · by_cases hdone : cur ≥ size
                · omega
                · rw [if_neg hdone]
                  rw [cReadChunks_flat_short size size (cur + min cur (size - cur)) cur c.idx
                    ((c.inp.drop c.idx).take cur)
                    { c with inputLen := c.savedInputLen, frameEnd := none, idx := c.idx + cur }
                    (by omega) (by omega) (by omega) (by omega) rfl (by dsimp only; omega) (hsv.trans hlen_inp.symm) rfl]
                  exact ⟨by dsimp only; rw [List.length_take, List.length_drop]; omega, by simp [FrameDone, hf]⟩
            · rw [cReadInto_leave_short_err c cur p.pos hfe (by omega) (by omega) (by omega)]
              exact ⟨by dsimp only; rw [List.length_take, List.length_drop]; omega, by simp [FrameDone, hf]⟩
      · obtain ⟨hfpe, hfe, hidx, hil⟩ := hB
        have hd : (f.drop fp).take cur = [] := by rw [hfpe, List.drop_length, List.take_nil]
        have hri : (pyReadinto cur).run p = .ok (((p.inp.drop p.pos).take cur, cur),
            { p with frame := none, pos := p.pos + ((p.inp.drop p.pos).take cur).length }) :=
          pyReadinto_empty_frame p f fp cur hf hd (by omega)
        rw [hri]; dsimp only; rw [if_pos rfl]
        have hbl := bytearrayLoop_flat size size cur p.pos ((p.inp.drop p.pos).take cur)
          { p with frame := none, pos := p.pos + ((p.inp.drop p.pos).take cur).length }
          rfl rfl rfl (by omega) (by omega) (by omega)
        dsimp only [cur] at hbl
        rw [hbl]
        by_cases hfit : p.pos + size ≤ p.inp.length
        · rw [hcur_def, cReadChunks_fit (size + 1) size cur 0 c.idx [] c hcur_pos hcur_pos (by omega) (by omega)
            (by omega) (by omega) rfl rfl]
          have hlen : ((p.inp.drop p.pos).take size).length = size := by
            rw [List.length_take, List.length_drop]; omega
          refine ⟨⟨by rw [hinp, hidx], by rw [hinp, hidx]; exact hlen⟩, ?_⟩
          exact h.rd (by unfold RR; dsimp only; exact ⟨hfe, by omega, hil, by omega⟩)
        · rw [hcur_def, cReadChunks_flat_short (size + 1) size cur 0 c.idx [] c hcur_pos hcur_pos (by omega) (by omega)
            hfe (by omega) (by omega) rfl]
          exact ⟨by dsimp only; rw [List.length_take, List.length_drop]; omega, by simp [FrameDone, hf]⟩

theorem wsim_shortBinbytes (p : PySt) (c : CSt) (h : DR p c) :
    WOut (fun _ _ => True) ((cLoadCountedBinbytes 1).run c) (pyLoadShortBinbytes.run p) := by
  unfold pyLoadShortBinbytes cLoadCountedBinbytes
  refine WOut.bind_d sim_read1 p c h (fun a b p1 c1 _ _ hab hdr1 => ?_) (fun _ => by keeps_tac)
  obtain ⟨rfl, hl⟩ := hab
  rw [calcBinsize_small (by omega)]
  have hlt : leNat b < minReadBufSize := by
    cases b with
    | nil => simp [leNat, minReadBufSize]
    | cons x r =>
      cases r with
      | nil => have := x.toNat_lt; simp [leNat, minReadBufSize]; omega
      | cons _ _ => simp at hl
  refine WOut.bind_at p1 c1 (wsim_read_chunks p1 c1 _ hdr1 (fun _ _ _ _ _ => hlt))
    (fun d1 d2 p2 c2 _ _ hd hdr2 => ?_) (fun _ => by keeps_tac)
  rw [hd.1]; exact WOut.of_dOut (sim_push (.bytes d2) p2 c2 hdr2)

theorem wsim_binbytes (p : PySt) (c : CSt) (h : DR p c) (hno : ¬ Hazard oBINBYTES p) :
    WOut (fun _ _ => True) ((cLoadCountedBinbytes 4).run c) (pyLoadBinbytes.run p) := by
  unfold pyLoadBinbytes cLoadCountedBinbytes
  refine WOut.bind_d (sim_unpack 4) p c h (fun a b p1 c1 hqp _ hab hdr1 => ?_) (fun _ => by keeps_tac)
  obtain ⟨rfl, hl⟩ := hab
  rw [calcBinsize_small (by omega)]
  have hstrad : ∀ f fp, p1.frame = some (f, fp) → fp < f.length → f.length < fp + leNat a → leNat a < minReadBufSize := by
    intro f fp hf1 hmid hlt
    obtain ⟨fp0, hf0, hfp1⟩ := pyRead_frame_of_some (b := a) (by
      unfold pyUnpack at hqp; rw [pyRun_bind] at hqp
      cases hr : (pyRead 4).run p with
      | error _ => rw [hr] at hqp; cases hqp
      | ok r => obtain ⟨d, p'⟩ := r; rw [hr] at hqp; dsimp only at hqp
                by_cases hdl : d.length = 4
                · rw [if_pos hdl] at hqp; cases hqp; exact rfl
                · rw [if_neg hdl] at hqp; cases hqp) hf1
    have hcs : countedSize oBINBYTES p = some (leNat a) := by unfold countedSize; simp [hqp]
    by_cases hge : minReadBufSize ≤ leNat a
    · exact absurd (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨leNat a, f, fp0, hcs, hf0, hge, by omega, by omega⟩))))) hno
    · omega
  refine WOut.bind_at p1 c1 (wsim_read_chunks p1 c1 _ hdr1 hstrad)
    (fun d1 d2 p2 c2 _ _ hd hdr2 => ?_) (fun _ => by keeps_tac)
  rw [hd.1]; exact WOut.of_dOut (sim_push (.bytes d2) p2 c2 hdr2)

theorem wsim_binbytes8 (p : PySt) (c : CSt) (h : DR p c) (hno : ¬ Hazard oBINBYTES8 p) :
    WOut (fun _ _ => True) ((cLoadCountedBinbytes 8).run c) (pyLoadBinbytes8.run p) := by
  unfold pyLoadBinbytes8 cLoadCountedBinbytes
  refine WOut.bind_d (sim_unpack 8) p c h (fun a b p1 c1 hqp _ hab hdr1 => ?_) (fun _ => by keeps_tac)
  obtain ⟨rfl, _⟩ := hab
  by_cases hgt : leNat a > ssizeMaxN
  · unfold calcBinsize; rw [if_pos hgt, if_pos hgt]; exact trivial
  · unfold calcBinsize; rw [if_neg hgt, if_neg hgt]
    have hstrad : ∀ f fp, p1.frame = some (f, fp) → fp < f.length → f.length < fp + leNat a → leNat a < minReadBufSize := by
      intro f fp hf1 hmid hlt
      obtain ⟨fp0, hf0, hfp1⟩ := pyRead_frame_of_some (b := a) (by
        unfold pyUnpack at hqp; rw [pyRun_bind] at hqp
        cases hr : (pyRead 8).run p with
        | error _ => rw [hr] at hqp; cases hqp
        | ok r => obtain ⟨d, p'⟩ := r; rw [hr] at hqp; dsimp only at hqp
                  by_cases hdl : d.length = 8
                  · rw [if_pos hdl] at hqp; cases hqp; exact rfl
                  · rw [if_neg hdl] at hqp; cases hqp) hf1
      have hcs : countedSize oBINBYTES8 p = some (leNat a) := by
        unfold countedSize; simp [show oBINBYTES8 ≠ oBINBYTES by decide, hqp]
      by_cases hge : minReadBufSize ≤ leNat a
      · exact absurd (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨leNat a, f, fp0, hcs, hf0, hge, by omega, by omega⟩))))) hno
      · omega
    refine WOut.bind_at p1 c1 (wsim_read_chunks p1 c1 _ hdr1 hstrad)
      (fun d1 d2 p2 c2 _ _ hd hdr2 => ?_) (fun _ => by keeps_tac)
    rw [hd.1]; exact WOut.of_dOut (sim_push (.bytes d2) p2 c2 hdr2)

theorem wsim_bytearray8 (p : PySt) (c : CSt) (h : DR p c) (hno : ¬ Hazard oBYTEARRAY8 p) :
    WOut (fun _ _ => True) (cLoadCountedBytearray.run c) (pyLoadBytearray8.run p) := by
  unfold pyLoadBytearray8 cLoadCountedBytearray
  refine WOut.bind_d (sim_unpack 8) p c h (fun a b p1 c1 hqp _ hab hdr1 => ?_)
    (fun a => keeps_ite _ (keeps_throw _)
      (keeps_bind (keeps_pyReadinto _) (fun br =>
        keeps_ite _
          (keeps_bind (keeps_bytearrayLoop _ _ _ _) (fun _ => keeps_bind (keeps_alloc _) (fun _ => keeps_push _)))
          (keeps_bind (keeps_pure _) (fun _ => keeps_bind (keeps_alloc _) (fun _ => keeps_push _))))))
  obtain ⟨rfl, _⟩ := hab
  by_cases hgt : leNat a > ssizeMaxN
  · unfold calcBinsize; rw [if_pos hgt, if_pos hgt]; exact trivial
  · unfold calcBinsize; rw [if_neg hgt, if_neg hgt]
    have hstrad : ∀ f fp, p1.frame = some (f, fp) → fp < f.length → f.length < fp + leNat a → leNat a < minReadBufSize := by
      intro f fp hf1 hmid hlt
      obtain ⟨fp0, hf0, hfp1⟩ := pyRead_frame_of_some (b := a) (by
        unfold pyUnpack at hqp; rw [pyRun_bind] at hqp
        cases hr : (pyRead 8).run p with
        | error _ => rw [hr] at hqp; cases hqp
        | ok r => obtain ⟨d, p'⟩ := r; rw [hr] at hqp; dsimp only at hqp
                  by_cases hdl : d.length = 8
                  · rw [if_pos hdl] at hqp; cases hqp; exact rfl
                  · rw [if_neg hdl] at hqp; cases hqp) hf1
      have hcs : countedSize oBYTEARRAY8 p = some (leNat a) := by
        unfold countedSize; simp [show oBYTEARRAY8 ≠ oBINBYTES by decide, hqp]
      by_cases hge : minReadBufSize ≤ leNat a
      · exact absurd (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨leNat a, f, fp0, hcs, hf0, hge, by omega, by omega⟩))))) hno
      · omega
    have hch := wsim_bytearray_chunks p1 c1 (leNat a) hdr1 hstrad
    let size := leNat a
    let cur := min size minReadBufSize
    let pyChunk : PyM Bytes := do
      let br ← pyReadinto cur
      if br.2 = cur then bytearrayLoop size size cur br.1 else pure br.1
    have hassoc :
        (do let br ← pyReadinto cur
            let b' ← if br.2 = cur then bytearrayLoop size size cur br.1 else pure br.1
            push (← pyAlloc (.bytearray b'))).run p1 =
        (pyChunk >>= fun b' => do push (← pyAlloc (.bytearray b'))).run p1 := by
      simp only [pyChunk, bind_assoc, pyRun_bind]
      cases (pyReadinto cur).run p1 with
      | error _ => rfl
      | ok r =>
        obtain ⟨⟨b0, r0⟩, p'⟩ := r
        dsimp only
        by_cases heq : r0 = cur
        · simp only [if_pos heq, pyRun_bind, pyRun_pure]
        · simp only [if_neg heq, pyRun_bind, pyRun_pure]
    have hstep := WOut.bind_at p1 c1 hch
      (fc := fun d2 => do let v ← cAlloc (.bytearray d2); cPush v)
      (fp := fun b' => do push (← pyAlloc (.bytearray b')))
      (fun d1 d2 p2 c2 _ _ hd hdr2 => by
        rw [hd.1]
        exact WOut.bind_d (sim_alloc (.bytearray d2)) p2 c2 hdr2
          (fun v1 v2 p3 c3 _ _ hv hdr3 => by subst hv; exact WOut.of_dOut (sim_push v1 p3 c3 hdr3))
          (fun _ => keeps_push _))
      (fun _ => keeps_bind (keeps_alloc _) (fun _ => keeps_push _))
    dsimp only [pyChunk] at hassoc hstep
    change WOut _ _ _
    rw [hassoc]
    exact hstep

end PyLean.Pickle
