import PyLean.Datetime.OpenProps
import PyLean.Datetime.DtProps

/-!
Proofs of open entries in `PyLean.Datetime`.
-/

namespace PyLean.Datetime.OpenProofs

open PyLean PyLean.Datetime

private theorem dtFromTotal_totalUs' (T : Int) (tz : Option Tz)
    (h1 : 1 ≤ T / 86400000000) (h2 : T / 86400000000 ≤ MAXORDINAL) :
    (dtFromTotal T tz).totalUs = T := by
  obtain ⟨-, ho, -⟩ := ord2ymd_valid (T / 86400000000) h1 h2
  unfold dtFromTotal DT.totalUs
  simp only [ho]; omega

theorem tzinfoFromutcFixedDst_proven : TzinfoFromutcFixedDst := by
  intro env tz i dt d henv hv htz hdst hd1 hd2
  have hdv : d.Valid := henv.2 i (some dt) d (hdst (some dt))
  unfold tzinfoFromutcPy tzinfoFromutcC
  have hmap : dt.tz.map (·.oid) = some tz := by simp [htz]
  simp only [hmap, ne_eq, not_true_eq_false, ↓reduceIte, bind, Except.bind]
  have hoff_tw : dt.utcoffsetPy env = dt.utcoffsetC env :=
    dt_utcoffset_twin env henv dt hv.2.2.2.2.2.2.2.2.2.2
  have hdst_eq : ∀ x : DT, x.tz = some ⟨tz, .custom i⟩ →
      x.dstPy env = .ok (some d) ∧ x.dstC env = .ok (some d) := by
    intro x hx
    have hraw : tzDstRaw env ⟨tz, .custom i⟩ (some x) = .ok (.delta d) := hdst (some x)
    have hchk_py : checkUtcOffset "dst" (.delta d) = .ok (some d) := by
      unfold checkUtcOffset; dsimp only; rw [ite_eq_right (fun h => h ⟨hd1, hd2⟩)]
    have hchk_c : callTzinfoCheckC "dst" (.delta d) = .ok (some d) := by
      rw [← check_twin "dst" (.delta d) (fun d' h => by cases h; exact hdv)]
      exact hchk_py
    exact ⟨by simp [DT.dstPy, hx, hraw, hchk_py, bind, Except.bind],
           by simp [DT.dstC, hx, hraw, hchk_c, bind, Except.bind]⟩
  rw [hoff_tw]
  cases ho : dt.utcoffsetC env with
  | error e => simp [SameOutcome]
  | ok mo =>
    cases mo with
    | none => simp only [throw, throwThe, MonadExceptOf.throw, SameOutcome, PyExc.className]
    | some off =>
      have hov_and_range : off.Valid ∧ -86400000000 < off.toUs ∧ off.toUs < 86400000000 := by
        unfold DT.utcoffsetC at ho
        simp only [htz, bind, Except.bind] at ho
        cases hr : tzUtcoffsetRaw env ⟨tz, .custom i⟩ (some dt) with
        | error e => simp [hr] at ho
        | ok r =>
          simp [hr] at ho
          have hrv := raw_off_valid env henv ⟨tz, .custom i⟩ trivial (some dt)
          cases r with
          | none => simp [callTzinfoCheckC] at ho
          | other ty => simp [callTzinfoCheckC] at ho
          | delta x =>
            simp only [callTzinfoCheckC] at ho
            split at ho
            · cases ho
            · cases ho; rename_i hrng
              have hvoff := hrv off hr
              refine ⟨hvoff, ?_⟩
              unfold Delta.Valid MAX_DELTA_DAYS at hvoff; unfold Delta.toUs; omega
      have hov := hov_and_range.1
      have horange := hov_and_range.2
      have ⟨hdP, hdC⟩ := hdst_eq dt htz
      simp only [hdP, hdC]
      have hsub_ok : ∃ delta, off.subPy d = .ok delta ∧ off.subC d = .ok delta ∧ delta.Valid := by
        have htot : MIN_US ≤ off.toUs - d.toUs ∧ off.toUs - d.toUs < END_US := by
          unfold MIN_US END_US; omega
        let delta := canon (off.toUs - d.toUs)
        have hdel : mkDeltaPy (off.toUs - d.toUs) = .ok delta := mkDeltaPy_in _ htot.1 htot.2
        have hcv := canon_valid (off.toUs - d.toUs) htot.1 htot.2
        have htu : totalUs (off.days - d.days) (off.seconds - d.seconds) (off.us - d.us) 0 0 0 0 =
            off.toUs - d.toUs := by
          unfold totalUs Delta.toUs; omega
        have hsubP : off.subPy d = .ok delta := by
          unfold Delta.subPy; rw [deltaPy_eq, htu, hdel]
        have hsubC : off.subC d = .ok delta := by
          unfold Delta.subC newDeltaNormC
          have hn := normalizeDSUsC_spec (off.days - d.days) (off.seconds - d.seconds) (off.us - d.us)
          have hco := canon_toUs (off.toUs - d.toUs)
          have h1 : normalizeDSUsC (off.days - d.days) (off.seconds - d.seconds) (off.us - d.us) =
              (delta.days, delta.seconds, delta.us) := by
            have hd_eq : (normalizeDSUsC (off.days - d.days) (off.seconds - d.seconds) (off.us - d.us)).1 = delta.days ∧
                (normalizeDSUsC (off.days - d.days) (off.seconds - d.seconds) (off.us - d.us)).2.1 = delta.seconds ∧
                (normalizeDSUsC (off.days - d.days) (off.seconds - d.seconds) (off.us - d.us)).2.2 = delta.us := by
              have htu_off : ((off.days - d.days) * 86400 + (off.seconds - d.seconds)) * 1000000 + (off.us - d.us) = off.toUs - d.toUs := by unfold Delta.toUs; omega
              rw [htu_off] at hn
              have hdv' : (0 ≤ delta.seconds ∧ delta.seconds < 86400 ∧ 0 ≤ delta.us ∧ delta.us < 1000000) := ⟨hcv.1, hcv.2.1, hcv.2.2.1, hcv.2.2.2.1⟩
              have htu_d : (delta.days * 86400 + delta.seconds) * 1000000 + delta.us = off.toUs - d.toUs := hco
              omega
            exact Prod.ext hd_eq.1 (Prod.ext hd_eq.2.1 hd_eq.2.2)
          rw [h1]; dsimp only; unfold checkDeltaDayRange
          rw [ite_eq_left ⟨hcv.2.2.2.2.1, hcv.2.2.2.2.2⟩]; rfl
        exact ⟨delta, hsubP, hsubC, hcv⟩
      obtain ⟨delta, hsubP, hsubC, hdelv⟩ := hsub_ok
      simp only [hsubP, hsubC]
      have hadd1 := datetimeAddTimedelta_proven dt delta hv hdelv
      simp only at hadd1
      cases hdb : delta.bool
      · simp only [Bool.false_eq_true, ↓reduceIte]
        have hdel0 : delta.toUs = 0 := by unfold Delta.bool at hdb; unfold Delta.toUs; simp_all
        have hr1 : 1 ≤ (dt.totalUs + delta.toUs) / 86400000000 ∧
            (dt.totalUs + delta.toUs) / 86400000000 ≤ MAXORDINAL := by
          rw [hdel0, Int.add_zero]
          have hb := totalUs_bounds dt hv
          unfold MAXORDINAL at *; omega
        rw [(hadd1.1 hr1).2]; dsimp only
        let mid := dtFromTotal (dt.totalUs + delta.toUs) dt.tz
        have hmid_tz : mid.tz = some ⟨tz, .custom i⟩ := by simp [mid, dtFromTotal, htz]
        have hmid_v : mid.Valid := dtFromTotal_valid _ _ hr1.1 hr1.2 hv.2.2.2.2.2.2.2.2.2.2
        have ⟨_, hdC2⟩ := hdst_eq mid hmid_tz
        have hmid_tu : mid.totalUs = dt.totalUs := by
          have := dtFromTotal_totalUs' (dt.totalUs + delta.toUs) dt.tz hr1.1 hr1.2
          change mid.totalUs = _ at this
          rw [this, hdel0, Int.add_zero]
        have haddP := datetimeAddTimedelta_proven dt d hv hdv
        have haddC := datetimeAddTimedelta_proven mid d hmid_v hdv
        simp only at haddP haddC
        rw [show dtFromTotal (dt.totalUs + delta.toUs) dt.tz = mid from rfl, hdC2]; dsimp only
        cases hdb2 : d.bool
        · simp only [Bool.false_eq_true, ↓reduceIte]
          have hd0 : d.toUs = 0 := by unfold Delta.bool at hdb2; unfold Delta.toUs; simp_all
          have hr2 : 1 ≤ (dt.totalUs + d.toUs) / 86400000000 ∧
              (dt.totalUs + d.toUs) / 86400000000 ≤ MAXORDINAL := by rwa [hd0, ← hdel0]
          rw [(haddP.1 hr2).1]
          have heq : dtFromTotal (dt.totalUs + d.toUs) dt.tz = mid := by
            dsimp only [mid]; rw [hd0, hdel0]
          rw [heq]; exact sameOutcome_refl _
        · simp only [↓reduceIte]
          by_cases hr2 : 1 ≤ (dt.totalUs + d.toUs) / 86400000000 ∧
              (dt.totalUs + d.toUs) / 86400000000 ≤ MAXORDINAL
          · have hr2' : 1 ≤ (mid.totalUs + d.toUs) / 86400000000 ∧
                (mid.totalUs + d.toUs) / 86400000000 ≤ MAXORDINAL := by rwa [hmid_tu]
            rw [(haddP.1 hr2).1, (haddC.1 hr2').2, hmid_tu, hmid_tz, htz]
            exact sameOutcome_refl _
          · have hr2' : ¬ (1 ≤ (mid.totalUs + d.toUs) / 86400000000 ∧
                (mid.totalUs + d.toUs) / 86400000000 ≤ MAXORDINAL) := by rwa [hmid_tu]
            obtain ⟨⟨e1, h1, c1⟩, _⟩ := haddP.2 hr2
            obtain ⟨_, ⟨e2, h2, c2⟩⟩ := haddC.2 hr2'
            rw [h1, h2]; simp [SameOutcome, c1, c2]
      · simp only [↓reduceIte]
        by_cases hr1 : 1 ≤ (dt.totalUs + delta.toUs) / 86400000000 ∧
            (dt.totalUs + delta.toUs) / 86400000000 ≤ MAXORDINAL
        · obtain ⟨hp1, hc1⟩ := hadd1.1 hr1
          rw [hp1, hc1]; dsimp only
          let mid := dtFromTotal (dt.totalUs + delta.toUs) dt.tz
          have hmid_tz : mid.tz = some ⟨tz, .custom i⟩ := by simp [mid, dtFromTotal, htz]
          have hmid_v : mid.Valid := dtFromTotal_valid _ _ hr1.1 hr1.2 hv.2.2.2.2.2.2.2.2.2.2
          have ⟨hdP2, hdC2⟩ := hdst_eq mid hmid_tz
          have hadd2 := datetimeAddTimedelta_proven mid d hmid_v hdv
          simp only at hadd2
          rw [show dtFromTotal (dt.totalUs + delta.toUs) dt.tz = mid from rfl, hdP2, hdC2]; dsimp only
          cases hdb2 : d.bool
          · simp only [Bool.false_eq_true, ↓reduceIte]
            have hd0 : d.toUs = 0 := by unfold Delta.bool at hdb2; unfold Delta.toUs; simp_all
            have hmid_tu : mid.totalUs = dt.totalUs + delta.toUs :=
              dtFromTotal_totalUs' (dt.totalUs + delta.toUs) dt.tz hr1.1 hr1.2
            have hr2 : 1 ≤ (mid.totalUs + d.toUs) / 86400000000 ∧
                (mid.totalUs + d.toUs) / 86400000000 ≤ MAXORDINAL := by
              rw [hd0, Int.add_zero, hmid_tu]; exact hr1
            rw [(hadd2.1 hr2).1]
            have heq : dtFromTotal (mid.totalUs + d.toUs) mid.tz = mid := by
              rw [hd0, Int.add_zero, hmid_tu]; rfl
            rw [heq]; exact sameOutcome_refl _
          · simp only [↓reduceIte]
            by_cases hr2 : 1 ≤ (mid.totalUs + d.toUs) / 86400000000 ∧
                (mid.totalUs + d.toUs) / 86400000000 ≤ MAXORDINAL
            · obtain ⟨hp2, hc2⟩ := hadd2.1 hr2; rw [hp2, hc2]; exact sameOutcome_refl _
            · obtain ⟨⟨e1, h1, c1⟩, ⟨e2, h2, c2⟩⟩ := hadd2.2 hr2; rw [h1, h2]; simp [SameOutcome, c1, c2]
        · obtain ⟨⟨e1, h1, c1⟩, ⟨e2, h2, c2⟩⟩ := hadd1.2 hr1
          rw [h1, h2]; simp [SameOutcome, c1, c2]

end PyLean.Datetime.OpenProofs
