import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave9f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/pytime.c:890-893` (`_PyTime_AsTimeval`). -/
def c_Python_pytime_c__PyTime_AsTimeval_L890_fn : CFunc :=
  { name := "_PyTime_AsTimeval"
    pyFile := "Python/pytime.c"
    lineStart := 890
    lineEnd := 893
    params := ["t", "tv", "round"]
    body := (.ret (.call "pytime_as_timeval_struct" [(.var "t"), (.var "tv"), (.var "round"), (.int 1)])) }

def c_Python_pytime_c__PyTime_AsTimeval_L890_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal) (a_tv : CVal) (a_round : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_AsTimeval_L890_fn [a_t, a_tv, a_round] h = (defaultCEnv "pytime_as_timeval_struct" [a_t, a_tv, a_round, (.int 1)] h).1

theorem c_Python_pytime_c__PyTime_AsTimeval_L890_thm : c_Python_pytime_c__PyTime_AsTimeval_L890_spec := by unfold c_Python_pytime_c__PyTime_AsTimeval_L890_spec c_Python_pytime_c__PyTime_AsTimeval_L890_fn; c_wp

/-- Mirror of `Python/pytime.c:897-900` (`_PyTime_AsTimeval_clamp`). -/
def c_Python_pytime_c__PyTime_AsTimeval_clamp_L897_fn : CFunc :=
  { name := "_PyTime_AsTimeval_clamp"
    pyFile := "Python/pytime.c"
    lineStart := 897
    lineEnd := 900
    params := ["t", "tv", "round"]
    body := (.exprStmt (.call "pytime_as_timeval_struct" [(.var "t"), (.var "tv"), (.var "round"), (.int 0)])) }

def c_Python_pytime_c__PyTime_AsTimeval_clamp_L897_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal) (a_tv : CVal) (a_round : CVal),
    (callCFuncHeap c_Python_pytime_c__PyTime_AsTimeval_clamp_L897_fn [a_t, a_tv, a_round] h).fields = ((defaultCEnv "pytime_as_timeval_struct" [a_t, a_tv, a_round, (.int 0)] h).2).fields ∧
    (callCFuncHeap c_Python_pytime_c__PyTime_AsTimeval_clamp_L897_fn [a_t, a_tv, a_round] h).exc = ((defaultCEnv "pytime_as_timeval_struct" [a_t, a_tv, a_round, (.int 0)] h).2).exc

theorem c_Python_pytime_c__PyTime_AsTimeval_clamp_L897_thm : c_Python_pytime_c__PyTime_AsTimeval_clamp_L897_spec := by unfold c_Python_pytime_c__PyTime_AsTimeval_clamp_L897_spec c_Python_pytime_c__PyTime_AsTimeval_clamp_L897_fn; c_wp

/-- Mirror of `Python/pytime.c:904-918` (`_PyTime_AsTimevalTime_t`). -/
def c_Python_pytime_c__PyTime_AsTimevalTime_t_L904_fn : CFunc :=
  { name := "_PyTime_AsTimevalTime_t"
    pyFile := "Python/pytime.c"
    lineStart := 904
    lineEnd := 918
    params := ["t", "p_secs", "us", "round"]
    body := (.seq (.ifElse (.binop .lt (.call "pytime_as_timeval" [(.var "t"), (.unop .addr (.var "secs")), (.var "us"), (.var "round")]) (.int 0)) (.seq (.exprStmt (.call "pytime_time_t_overflow" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyTime_AsTime_t" [(.var "secs"), (.var "p_secs")]) (.int 0)) (.seq (.exprStmt (.call "pytime_time_t_overflow" [])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))) }

def c_Python_pytime_c__PyTime_AsTimevalTime_t_L904_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal) (a_p_secs : CVal) (a_us : CVal) (a_round : CVal),
    (((evalBinOp .lt (defaultCEnv "pytime_as_timeval" [a_t, (evalUnOp .addr .null), a_us, a_round] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pytime_c__PyTime_AsTimevalTime_t_L904_fn [a_t, a_p_secs, a_us, a_round] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "pytime_as_timeval" [a_t, (evalUnOp .addr .null), a_us, a_round] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyTime_AsTime_t" [.null, a_p_secs] (defaultCEnv "pytime_as_timeval" [a_t, (evalUnOp .addr .null), a_us, a_round] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pytime_c__PyTime_AsTimevalTime_t_L904_fn [a_t, a_p_secs, a_us, a_round] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "pytime_as_timeval" [a_t, (evalUnOp .addr .null), a_us, a_round] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyTime_AsTime_t" [.null, a_p_secs] (defaultCEnv "pytime_as_timeval" [a_t, (evalUnOp .addr .null), a_us, a_round] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pytime_c__PyTime_AsTimevalTime_t_L904_fn [a_t, a_p_secs, a_us, a_round] h = (.int 0)))

theorem c_Python_pytime_c__PyTime_AsTimevalTime_t_L904_thm : c_Python_pytime_c__PyTime_AsTimevalTime_t_L904_spec := by unfold c_Python_pytime_c__PyTime_AsTimevalTime_t_L904_spec c_Python_pytime_c__PyTime_AsTimevalTime_t_L904_fn; c_wp

/-- Mirror of `Python/pytime.c:942-945` (`_PyTime_AsTimespec_clamp`). -/
def c_Python_pytime_c__PyTime_AsTimespec_clamp_L942_fn : CFunc :=
  { name := "_PyTime_AsTimespec_clamp"
    pyFile := "Python/pytime.c"
    lineStart := 942
    lineEnd := 945
    params := ["t", "ts"]
    body := (.exprStmt (.call "pytime_as_timespec" [(.var "t"), (.var "ts"), (.int 0)])) }

def c_Python_pytime_c__PyTime_AsTimespec_clamp_L942_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal) (a_ts : CVal),
    (callCFuncHeap c_Python_pytime_c__PyTime_AsTimespec_clamp_L942_fn [a_t, a_ts] h).fields = ((defaultCEnv "pytime_as_timespec" [a_t, a_ts, (.int 0)] h).2).fields ∧
    (callCFuncHeap c_Python_pytime_c__PyTime_AsTimespec_clamp_L942_fn [a_t, a_ts] h).exc = ((defaultCEnv "pytime_as_timespec" [a_t, a_ts, (.int 0)] h).2).exc

theorem c_Python_pytime_c__PyTime_AsTimespec_clamp_L942_thm : c_Python_pytime_c__PyTime_AsTimespec_clamp_L942_spec := by unfold c_Python_pytime_c__PyTime_AsTimespec_clamp_L942_spec c_Python_pytime_c__PyTime_AsTimespec_clamp_L942_fn; c_wp

/-- Mirror of `Python/pytime.c:948-951` (`_PyTime_AsTimespec`). -/
def c_Python_pytime_c__PyTime_AsTimespec_L948_fn : CFunc :=
  { name := "_PyTime_AsTimespec"
    pyFile := "Python/pytime.c"
    lineStart := 948
    lineEnd := 951
    params := ["t", "ts"]
    body := (.ret (.call "pytime_as_timespec" [(.var "t"), (.var "ts"), (.int 1)])) }

def c_Python_pytime_c__PyTime_AsTimespec_L948_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal) (a_ts : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_AsTimespec_L948_fn [a_t, a_ts] h = (defaultCEnv "pytime_as_timespec" [a_t, a_ts, (.int 1)] h).1

theorem c_Python_pytime_c__PyTime_AsTimespec_L948_thm : c_Python_pytime_c__PyTime_AsTimespec_L948_spec := by unfold c_Python_pytime_c__PyTime_AsTimespec_L948_spec c_Python_pytime_c__PyTime_AsTimespec_L948_fn; c_wp

/-- Mirror of `Python/pytime.c:1063-1070` (`PyTime_Time`). -/
def c_Python_pytime_c_PyTime_Time_L1063_fn : CFunc :=
  { name := "PyTime_Time"
    pyFile := "Python/pytime.c"
    lineStart := 1063
    lineEnd := 1070
    params := ["result"]
    body := (.seq (.ifElse (.binop .lt (.call "py_get_system_clock" [(.var "result"), (.int 0), (.int 1)]) (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))) }

def c_Python_pytime_c_PyTime_Time_L1063_spec : Prop :=
  ∀ (h : CHeap) (a_result : CVal),
    (((evalBinOp .lt (defaultCEnv "py_get_system_clock" [a_result, (.int 0), (.int 1)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pytime_c_PyTime_Time_L1063_fn [a_result] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "py_get_system_clock" [a_result, (.int 0), (.int 1)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pytime_c_PyTime_Time_L1063_fn [a_result] h = (.int 0)))

theorem c_Python_pytime_c_PyTime_Time_L1063_thm : c_Python_pytime_c_PyTime_Time_L1063_spec := by unfold c_Python_pytime_c_PyTime_Time_L1063_spec c_Python_pytime_c_PyTime_Time_L1063_fn; c_wp

/-- Mirror of `Python/pytime.c:369-377` (`pytime_round_half_even`). -/
def c_Python_pytime_c_pytime_round_half_even_L369_fn : CFunc :=
  { name := "pytime_round_half_even"
    pyFile := "Python/pytime.c"
    lineStart := 369
    lineEnd := 377
    params := ["x"]
    body := (.seq (.callAssign "rounded" "round" [(.var "x")]) (.seq (.ifElse (.binop .eq (.call "fabs" [(.binop .sub (.var "x") (.var "rounded"))]) (.opaque "float_0.5" [])) (.assignLocal "rounded" (.binop .mul (.opaque "float_2" []) (.call "round" [(.binop .div (.var "x") (.opaque "float_2" []))]))) .nop) (.ret (.var "rounded")))) }

def c_Python_pytime_c_pytime_round_half_even_L369_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal),
    (((evalBinOp .eq (defaultCEnv "fabs" [(evalBinOp .sub a_x (defaultCEnv "round" [a_x] h).1)] (defaultCEnv "round" [a_x] h).2).1 (.opaque "float_0.5" []))).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_round_half_even_L369_fn [a_x] h = (evalBinOp .mul (.opaque "float_2" []) (defaultCEnv "round" [(evalBinOp .div a_x (.opaque "float_2" []))] (defaultCEnv "fabs" [(evalBinOp .sub a_x (defaultCEnv "round" [a_x] h).1)] (defaultCEnv "round" [a_x] h).2).2).1))) ∧
    (((evalBinOp .eq (defaultCEnv "fabs" [(evalBinOp .sub a_x (defaultCEnv "round" [a_x] h).1)] (defaultCEnv "round" [a_x] h).2).1 (.opaque "float_0.5" []))).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_round_half_even_L369_fn [a_x] h = (defaultCEnv "round" [a_x] h).1))

theorem c_Python_pytime_c_pytime_round_half_even_L369_thm : c_Python_pytime_c_pytime_round_half_even_L369_spec := by unfold c_Python_pytime_c_pytime_round_half_even_L369_spec c_Python_pytime_c_pytime_round_half_even_L369_fn; c_wp

/-- Mirror of `Python/pytime.c:522-526` (`_PyTime_ObjectToTimespec`). -/
def c_Python_pytime_c__PyTime_ObjectToTimespec_L522_fn : CFunc :=
  { name := "_PyTime_ObjectToTimespec"
    pyFile := "Python/pytime.c"
    lineStart := 522
    lineEnd := 526
    params := ["obj", "sec", "nsec", "round"]
    body := (.ret (.call "pytime_object_to_denominator" [(.var "obj"), (.var "sec"), (.var "nsec"), (.binop .mul (.int 1000) (.binop .mul (.int 1000) (.int 1000))), (.var "round")])) }

def c_Python_pytime_c__PyTime_ObjectToTimespec_L522_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_sec : CVal) (a_nsec : CVal) (a_round : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_ObjectToTimespec_L522_fn [a_obj, a_sec, a_nsec, a_round] h = (defaultCEnv "pytime_object_to_denominator" [a_obj, a_sec, a_nsec, (evalBinOp .mul (.int 1000) (evalBinOp .mul (.int 1000) (.int 1000))), a_round] h).1

theorem c_Python_pytime_c__PyTime_ObjectToTimespec_L522_thm : c_Python_pytime_c__PyTime_ObjectToTimespec_L522_spec := by unfold c_Python_pytime_c__PyTime_ObjectToTimespec_L522_spec c_Python_pytime_c__PyTime_ObjectToTimespec_L522_fn; c_wp

/-- Mirror of `Python/pytime.c:530-534` (`_PyTime_ObjectToTimeval`). -/
def c_Python_pytime_c__PyTime_ObjectToTimeval_L530_fn : CFunc :=
  { name := "_PyTime_ObjectToTimeval"
    pyFile := "Python/pytime.c"
    lineStart := 530
    lineEnd := 534
    params := ["obj", "sec", "usec", "round"]
    body := (.ret (.call "pytime_object_to_denominator" [(.var "obj"), (.var "sec"), (.var "usec"), (.binop .mul (.int 1000) (.int 1000)), (.var "round")])) }

def c_Python_pytime_c__PyTime_ObjectToTimeval_L530_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_sec : CVal) (a_usec : CVal) (a_round : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_ObjectToTimeval_L530_fn [a_obj, a_sec, a_usec, a_round] h = (defaultCEnv "pytime_object_to_denominator" [a_obj, a_sec, a_usec, (evalBinOp .mul (.int 1000) (.int 1000)), a_round] h).1

theorem c_Python_pytime_c__PyTime_ObjectToTimeval_L530_thm : c_Python_pytime_c__PyTime_ObjectToTimeval_L530_spec := by unfold c_Python_pytime_c__PyTime_ObjectToTimeval_L530_spec c_Python_pytime_c__PyTime_ObjectToTimeval_L530_fn; c_wp

/-- Mirror of `Python/pytime.c:538-551` (`_PyTime_FromSeconds`). -/
def c_Python_pytime_c__PyTime_FromSeconds_L538_fn : CFunc :=
  { name := "_PyTime_FromSeconds"
    pyFile := "Python/pytime.c"
    lineStart := 538
    lineEnd := 551
    params := ["seconds"]
    body := (.seq (.assignLocal "t" (.var "seconds")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "t" (.binop .mul (.var "t") (.binop .mul (.int 1000) (.binop .mul (.int 1000) (.int 1000))))) (.ret (.var "t"))))) }

def c_Python_pytime_c__PyTime_FromSeconds_L538_spec : Prop :=
  ∀ (h : CHeap) (a_seconds : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_FromSeconds_L538_fn [a_seconds] h = (evalBinOp .mul a_seconds (evalBinOp .mul (.int 1000) (evalBinOp .mul (.int 1000) (.int 1000))))

theorem c_Python_pytime_c__PyTime_FromSeconds_L538_thm : c_Python_pytime_c__PyTime_FromSeconds_L538_spec := by unfold c_Python_pytime_c__PyTime_FromSeconds_L538_spec c_Python_pytime_c__PyTime_FromSeconds_L538_fn; c_wp

/-- Mirror of `Python/pytime.c:555-559` (`_PyTime_FromMicrosecondsClamp`). -/
def c_Python_pytime_c__PyTime_FromMicrosecondsClamp_L555_fn : CFunc :=
  { name := "_PyTime_FromMicrosecondsClamp"
    pyFile := "Python/pytime.c"
    lineStart := 555
    lineEnd := 559
    params := ["us"]
    body := (.seq (.callAssign "ns" "_PyTime_Mul" [(.var "us"), (.int 1000)]) (.ret (.var "ns"))) }

def c_Python_pytime_c__PyTime_FromMicrosecondsClamp_L555_spec : Prop :=
  ∀ (h : CHeap) (a_us : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_FromMicrosecondsClamp_L555_fn [a_us] h = (defaultCEnv "_PyTime_Mul" [a_us, (.int 1000)] h).1

theorem c_Python_pytime_c__PyTime_FromMicrosecondsClamp_L555_thm : c_Python_pytime_c__PyTime_FromMicrosecondsClamp_L555_spec := by unfold c_Python_pytime_c__PyTime_FromMicrosecondsClamp_L555_spec c_Python_pytime_c__PyTime_FromMicrosecondsClamp_L555_fn; c_wp

/-- Mirror of `Python/pytime.c:587-590` (`_PyTime_FromTimespec`). -/
def c_Python_pytime_c__PyTime_FromTimespec_L587_fn : CFunc :=
  { name := "_PyTime_FromTimespec"
    pyFile := "Python/pytime.c"
    lineStart := 587
    lineEnd := 590
    params := ["tp", "ts"]
    body := (.ret (.call "pytime_fromtimespec" [(.var "tp"), (.var "ts"), (.int 1)])) }

def c_Python_pytime_c__PyTime_FromTimespec_L587_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_ts : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_FromTimespec_L587_fn [a_tp, a_ts] h = (defaultCEnv "pytime_fromtimespec" [a_tp, a_ts, (.int 1)] h).1

theorem c_Python_pytime_c__PyTime_FromTimespec_L587_thm : c_Python_pytime_c__PyTime_FromTimespec_L587_spec := by unfold c_Python_pytime_c__PyTime_FromTimespec_L587_spec c_Python_pytime_c__PyTime_FromTimespec_L587_fn; c_wp

/-- Mirror of `Python/pytime.c:618-621` (`_PyTime_FromTimeval`). -/
def c_Python_pytime_c__PyTime_FromTimeval_L618_fn : CFunc :=
  { name := "_PyTime_FromTimeval"
    pyFile := "Python/pytime.c"
    lineStart := 618
    lineEnd := 621
    params := ["tp", "tv"]
    body := (.ret (.call "pytime_fromtimeval" [(.var "tp"), (.var "tv"), (.int 1)])) }

def c_Python_pytime_c__PyTime_FromTimeval_L618_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_tv : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_FromTimeval_L618_fn [a_tp, a_tv] h = (defaultCEnv "pytime_fromtimeval" [a_tp, a_tv, (.int 1)] h).1

theorem c_Python_pytime_c__PyTime_FromTimeval_L618_thm : c_Python_pytime_c__PyTime_FromTimeval_L618_spec := by unfold c_Python_pytime_c__PyTime_FromTimeval_L618_spec c_Python_pytime_c__PyTime_FromTimeval_L618_fn; c_wp

/-- Mirror of `Python/pytime.c:626-647` (`pytime_from_double`). -/
def c_Python_pytime_c_pytime_from_double_L626_fn : CFunc :=
  { name := "pytime_from_double"
    pyFile := "Python/pytime.c"
    lineStart := 626
    lineEnd := 647
    params := ["tp", "value", "round", "unit_to_ns"]
    body := (.seq (.assignLocal "d" (.var "value")) (.seq (.assignLocal "d" (.binop .mul (.var "d") (.var "unit_to_ns"))) (.seq (.callAssign "d" "pytime_round" [(.var "d"), (.var "round")]) (.seq (.ifElse (.unop .not (.binop .and (.binop .le (.binop .sub (.unop .neg (.int 9223372036854775807)) (.int 1)) (.var "d")) (.binop .lt (.var "d") (.unop .neg (.binop .sub (.unop .neg (.int 9223372036854775807)) (.int 1)))))) (.seq (.exprStmt (.call "pytime_overflow" [])) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.assignLocal "ns" (.var "d")) (.seq (.exprStmt (.var "ns")) (.ret (.int 0)))))))) }

def c_Python_pytime_c_pytime_from_double_L626_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_value : CVal) (a_round : CVal) (a_unit_to_ns : CVal),
    (((evalUnOp .not (evalBinOp .and (evalBinOp .le (evalBinOp .sub (evalUnOp .neg (.int 9223372036854775807)) (.int 1)) (defaultCEnv "pytime_round" [(evalBinOp .mul a_value a_unit_to_ns), a_round] h).1) (evalBinOp .lt (defaultCEnv "pytime_round" [(evalBinOp .mul a_value a_unit_to_ns), a_round] h).1 (evalUnOp .neg (evalBinOp .sub (evalUnOp .neg (.int 9223372036854775807)) (.int 1))))))).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_from_double_L626_fn [a_tp, a_value, a_round, a_unit_to_ns] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (evalBinOp .and (evalBinOp .le (evalBinOp .sub (evalUnOp .neg (.int 9223372036854775807)) (.int 1)) (defaultCEnv "pytime_round" [(evalBinOp .mul a_value a_unit_to_ns), a_round] h).1) (evalBinOp .lt (defaultCEnv "pytime_round" [(evalBinOp .mul a_value a_unit_to_ns), a_round] h).1 (evalUnOp .neg (evalBinOp .sub (evalUnOp .neg (.int 9223372036854775807)) (.int 1))))))).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_from_double_L626_fn [a_tp, a_value, a_round, a_unit_to_ns] h = (.int 0)))

theorem c_Python_pytime_c_pytime_from_double_L626_thm : c_Python_pytime_c_pytime_from_double_L626_spec := by unfold c_Python_pytime_c_pytime_from_double_L626_spec c_Python_pytime_c_pytime_from_double_L626_fn; c_wp

/-- Mirror of `Python/pytime.c:690-693` (`_PyTime_FromSecondsObject`). -/
def c_Python_pytime_c__PyTime_FromSecondsObject_L690_fn : CFunc :=
  { name := "_PyTime_FromSecondsObject"
    pyFile := "Python/pytime.c"
    lineStart := 690
    lineEnd := 693
    params := ["tp", "obj", "round"]
    body := (.ret (.call "pytime_from_object" [(.var "tp"), (.var "obj"), (.var "round"), (.binop .mul (.int 1000) (.binop .mul (.int 1000) (.int 1000)))])) }

def c_Python_pytime_c__PyTime_FromSecondsObject_L690_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_obj : CVal) (a_round : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_FromSecondsObject_L690_fn [a_tp, a_obj, a_round] h = (defaultCEnv "pytime_from_object" [a_tp, a_obj, a_round, (evalBinOp .mul (.int 1000) (evalBinOp .mul (.int 1000) (.int 1000)))] h).1

theorem c_Python_pytime_c__PyTime_FromSecondsObject_L690_thm : c_Python_pytime_c__PyTime_FromSecondsObject_L690_spec := by unfold c_Python_pytime_c__PyTime_FromSecondsObject_L690_spec c_Python_pytime_c__PyTime_FromSecondsObject_L690_fn; c_wp

/-- Mirror of `Python/pytime.c:697-700` (`_PyTime_FromMillisecondsObject`). -/
def c_Python_pytime_c__PyTime_FromMillisecondsObject_L697_fn : CFunc :=
  { name := "_PyTime_FromMillisecondsObject"
    pyFile := "Python/pytime.c"
    lineStart := 697
    lineEnd := 700
    params := ["tp", "obj", "round"]
    body := (.ret (.call "pytime_from_object" [(.var "tp"), (.var "obj"), (.var "round"), (.binop .mul (.int 1000) (.int 1000))])) }

def c_Python_pytime_c__PyTime_FromMillisecondsObject_L697_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_obj : CVal) (a_round : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_FromMillisecondsObject_L697_fn [a_tp, a_obj, a_round] h = (defaultCEnv "pytime_from_object" [a_tp, a_obj, a_round, (evalBinOp .mul (.int 1000) (.int 1000))] h).1

theorem c_Python_pytime_c__PyTime_FromMillisecondsObject_L697_thm : c_Python_pytime_c__PyTime_FromMillisecondsObject_L697_spec := by unfold c_Python_pytime_c__PyTime_FromMillisecondsObject_L697_spec c_Python_pytime_c__PyTime_FromMillisecondsObject_L697_fn; c_wp

/-- Mirror of `Python/pytime.c:704-720` (`PyTime_AsSecondsDouble`). -/
def c_Python_pytime_c_PyTime_AsSecondsDouble_L704_fn : CFunc :=
  { name := "PyTime_AsSecondsDouble"
    pyFile := "Python/pytime.c"
    lineStart := 704
    lineEnd := 720
    params := ["ns"]
    body := (.seq (.ifElse (.binop .eq (.binop .mod (.var "ns") (.binop .mul (.int 1000) (.binop .mul (.int 1000) (.int 1000)))) (.int 0)) (.seq (.assignLocal "secs" (.binop .div (.var "ns") (.binop .mul (.int 1000) (.binop .mul (.int 1000) (.int 1000))))) (.assignLocal "d" (.var "secs"))) (.seq (.assignLocal "d" (.var "ns")) (.assignLocal "d" (.binop .div (.var "d") (.opaque "float_1.0E+9" []))))) (.ret (.var "d"))) }

def c_Python_pytime_c_PyTime_AsSecondsDouble_L704_spec : Prop :=
  ∀ (h : CHeap) (a_ns : CVal),
    (((evalBinOp .eq (evalBinOp .mod a_ns (evalBinOp .mul (.int 1000) (evalBinOp .mul (.int 1000) (.int 1000)))) (.int 0))).truthy = true → (callCFuncRet c_Python_pytime_c_PyTime_AsSecondsDouble_L704_fn [a_ns] h = (evalBinOp .div a_ns (evalBinOp .mul (.int 1000) (evalBinOp .mul (.int 1000) (.int 1000)))))) ∧
    (((evalBinOp .eq (evalBinOp .mod a_ns (evalBinOp .mul (.int 1000) (evalBinOp .mul (.int 1000) (.int 1000)))) (.int 0))).truthy = false → (callCFuncRet c_Python_pytime_c_PyTime_AsSecondsDouble_L704_fn [a_ns] h = (evalBinOp .div a_ns (.opaque "float_1.0E+9" []))))

theorem c_Python_pytime_c_PyTime_AsSecondsDouble_L704_thm : c_Python_pytime_c_PyTime_AsSecondsDouble_L704_spec := by unfold c_Python_pytime_c_PyTime_AsSecondsDouble_L704_spec c_Python_pytime_c_PyTime_AsSecondsDouble_L704_fn; c_wp

/-- Mirror of `Python/pytime.c:1412-1418` (`_PyDeadline_Get`). -/
def c_Python_pytime_c__PyDeadline_Get_L1412_fn : CFunc :=
  { name := "_PyDeadline_Get"
    pyFile := "Python/pytime.c"
    lineStart := 1412
    lineEnd := 1418
    params := ["deadline"]
    body := (.seq (.exprStmt (.call "PyTime_MonotonicRaw" [(.unop .addr (.var "now"))])) (.ret (.binop .sub (.var "deadline") (.var "now")))) }

def c_Python_pytime_c__PyDeadline_Get_L1412_spec : Prop :=
  ∀ (h : CHeap) (a_deadline : CVal),
    callCFuncRet c_Python_pytime_c__PyDeadline_Get_L1412_fn [a_deadline] h = (evalBinOp .sub a_deadline .null)

theorem c_Python_pytime_c__PyDeadline_Get_L1412_thm : c_Python_pytime_c__PyDeadline_Get_L1412_spec := by unfold c_Python_pytime_c__PyDeadline_Get_L1412_spec c_Python_pytime_c__PyDeadline_Get_L1412_fn; c_wp

/-- Mirror of `Python/pytime.c:1074-1081` (`PyTime_TimeRaw`). -/
def c_Python_pytime_c_PyTime_TimeRaw_L1074_fn : CFunc :=
  { name := "PyTime_TimeRaw"
    pyFile := "Python/pytime.c"
    lineStart := 1074
    lineEnd := 1081
    params := ["result"]
    body := (.seq (.ifElse (.binop .lt (.call "py_get_system_clock" [(.var "result"), (.int 0), (.int 0)]) (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))) }

def c_Python_pytime_c_PyTime_TimeRaw_L1074_spec : Prop :=
  ∀ (h : CHeap) (a_result : CVal),
    (((evalBinOp .lt (defaultCEnv "py_get_system_clock" [a_result, (.int 0), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pytime_c_PyTime_TimeRaw_L1074_fn [a_result] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "py_get_system_clock" [a_result, (.int 0), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pytime_c_PyTime_TimeRaw_L1074_fn [a_result] h = (.int 0)))

theorem c_Python_pytime_c_PyTime_TimeRaw_L1074_thm : c_Python_pytime_c_PyTime_TimeRaw_L1074_spec := by unfold c_Python_pytime_c_PyTime_TimeRaw_L1074_spec c_Python_pytime_c_PyTime_TimeRaw_L1074_fn; c_wp

/-- Mirror of `Python/pytime.c:1085-1088` (`_PyTime_TimeWithInfo`). -/
def c_Python_pytime_c__PyTime_TimeWithInfo_L1085_fn : CFunc :=
  { name := "_PyTime_TimeWithInfo"
    pyFile := "Python/pytime.c"
    lineStart := 1085
    lineEnd := 1088
    params := ["t", "info"]
    body := (.ret (.call "py_get_system_clock" [(.var "t"), (.var "info"), (.int 1)])) }

def c_Python_pytime_c__PyTime_TimeWithInfo_L1085_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal) (a_info : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_TimeWithInfo_L1085_fn [a_t, a_info] h = (defaultCEnv "py_get_system_clock" [a_t, a_info, (.int 1)] h).1

theorem c_Python_pytime_c__PyTime_TimeWithInfo_L1085_thm : c_Python_pytime_c__PyTime_TimeWithInfo_L1085_spec := by unfold c_Python_pytime_c__PyTime_TimeWithInfo_L1085_spec c_Python_pytime_c__PyTime_TimeWithInfo_L1085_fn; c_wp

/-- Mirror of `Python/pytime.c:1178-1187` (`_PyTime_Init`). -/
def c_Python_pytime_c__PyTime_Init_L1178_fn : CFunc :=
  { name := "_PyTime_Init"
    pyFile := "Python/pytime.c"
    lineStart := 1178
    lineEnd := 1187
    params := ["state"]
    body := (.ret (.call "PyStatus_Ok" [])) }

def c_Python_pytime_c__PyTime_Init_L1178_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_Init_L1178_fn [a_state] h = (defaultCEnv "PyStatus_Ok" [] h).1

theorem c_Python_pytime_c__PyTime_Init_L1178_thm : c_Python_pytime_c__PyTime_Init_L1178_spec := by unfold c_Python_pytime_c__PyTime_Init_L1178_spec c_Python_pytime_c__PyTime_Init_L1178_fn; c_wp

/-- Mirror of `Python/pytime.c:1277-1284` (`PyTime_Monotonic`). -/
def c_Python_pytime_c_PyTime_Monotonic_L1277_fn : CFunc :=
  { name := "PyTime_Monotonic"
    pyFile := "Python/pytime.c"
    lineStart := 1277
    lineEnd := 1284
    params := ["result"]
    body := (.seq (.ifElse (.binop .lt (.call "py_get_monotonic_clock" [(.var "result"), (.int 0), (.int 1)]) (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))) }

def c_Python_pytime_c_PyTime_Monotonic_L1277_spec : Prop :=
  ∀ (h : CHeap) (a_result : CVal),
    (((evalBinOp .lt (defaultCEnv "py_get_monotonic_clock" [a_result, (.int 0), (.int 1)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pytime_c_PyTime_Monotonic_L1277_fn [a_result] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "py_get_monotonic_clock" [a_result, (.int 0), (.int 1)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pytime_c_PyTime_Monotonic_L1277_fn [a_result] h = (.int 0)))

theorem c_Python_pytime_c_PyTime_Monotonic_L1277_thm : c_Python_pytime_c_PyTime_Monotonic_L1277_spec := by unfold c_Python_pytime_c_PyTime_Monotonic_L1277_spec c_Python_pytime_c_PyTime_Monotonic_L1277_fn; c_wp

/-- Mirror of `Python/pytime.c:1288-1295` (`PyTime_MonotonicRaw`). -/
def c_Python_pytime_c_PyTime_MonotonicRaw_L1288_fn : CFunc :=
  { name := "PyTime_MonotonicRaw"
    pyFile := "Python/pytime.c"
    lineStart := 1288
    lineEnd := 1295
    params := ["result"]
    body := (.seq (.ifElse (.binop .lt (.call "py_get_monotonic_clock" [(.var "result"), (.int 0), (.int 0)]) (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))) }

def c_Python_pytime_c_PyTime_MonotonicRaw_L1288_spec : Prop :=
  ∀ (h : CHeap) (a_result : CVal),
    (((evalBinOp .lt (defaultCEnv "py_get_monotonic_clock" [a_result, (.int 0), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pytime_c_PyTime_MonotonicRaw_L1288_fn [a_result] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "py_get_monotonic_clock" [a_result, (.int 0), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pytime_c_PyTime_MonotonicRaw_L1288_fn [a_result] h = (.int 0)))

theorem c_Python_pytime_c_PyTime_MonotonicRaw_L1288_thm : c_Python_pytime_c_PyTime_MonotonicRaw_L1288_spec := by unfold c_Python_pytime_c_PyTime_MonotonicRaw_L1288_spec c_Python_pytime_c_PyTime_MonotonicRaw_L1288_fn; c_wp

/-- Mirror of `Python/pytime.c:1299-1302` (`_PyTime_MonotonicWithInfo`). -/
def c_Python_pytime_c__PyTime_MonotonicWithInfo_L1299_fn : CFunc :=
  { name := "_PyTime_MonotonicWithInfo"
    pyFile := "Python/pytime.c"
    lineStart := 1299
    lineEnd := 1302
    params := ["tp", "info"]
    body := (.ret (.call "py_get_monotonic_clock" [(.var "tp"), (.var "info"), (.int 1)])) }

def c_Python_pytime_c__PyTime_MonotonicWithInfo_L1299_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_info : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_MonotonicWithInfo_L1299_fn [a_tp, a_info] h = (defaultCEnv "py_get_monotonic_clock" [a_tp, a_info, (.int 1)] h).1

theorem c_Python_pytime_c__PyTime_MonotonicWithInfo_L1299_thm : c_Python_pytime_c__PyTime_MonotonicWithInfo_L1299_spec := by unfold c_Python_pytime_c__PyTime_MonotonicWithInfo_L1299_spec c_Python_pytime_c__PyTime_MonotonicWithInfo_L1299_fn; c_wp

/-- Mirror of `Python/pytime.c:1306-1309` (`_PyTime_PerfCounterWithInfo`). -/
def c_Python_pytime_c__PyTime_PerfCounterWithInfo_L1306_fn : CFunc :=
  { name := "_PyTime_PerfCounterWithInfo"
    pyFile := "Python/pytime.c"
    lineStart := 1306
    lineEnd := 1309
    params := ["t", "info"]
    body := (.ret (.call "_PyTime_MonotonicWithInfo" [(.var "t"), (.var "info")])) }

def c_Python_pytime_c__PyTime_PerfCounterWithInfo_L1306_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal) (a_info : CVal),
    callCFuncRet c_Python_pytime_c__PyTime_PerfCounterWithInfo_L1306_fn [a_t, a_info] h = (defaultCEnv "_PyTime_MonotonicWithInfo" [a_t, a_info] h).1

theorem c_Python_pytime_c__PyTime_PerfCounterWithInfo_L1306_thm : c_Python_pytime_c__PyTime_PerfCounterWithInfo_L1306_spec := by unfold c_Python_pytime_c__PyTime_PerfCounterWithInfo_L1306_spec c_Python_pytime_c__PyTime_PerfCounterWithInfo_L1306_fn; c_wp

/-- Mirror of `Python/pytime.c:1313-1316` (`PyTime_PerfCounter`). -/
def c_Python_pytime_c_PyTime_PerfCounter_L1313_fn : CFunc :=
  { name := "PyTime_PerfCounter"
    pyFile := "Python/pytime.c"
    lineStart := 1313
    lineEnd := 1316
    params := ["result"]
    body := (.ret (.call "PyTime_Monotonic" [(.var "result")])) }

def c_Python_pytime_c_PyTime_PerfCounter_L1313_spec : Prop :=
  ∀ (h : CHeap) (a_result : CVal),
    callCFuncRet c_Python_pytime_c_PyTime_PerfCounter_L1313_fn [a_result] h = (defaultCEnv "PyTime_Monotonic" [a_result] h).1

theorem c_Python_pytime_c_PyTime_PerfCounter_L1313_thm : c_Python_pytime_c_PyTime_PerfCounter_L1313_spec := by unfold c_Python_pytime_c_PyTime_PerfCounter_L1313_spec c_Python_pytime_c_PyTime_PerfCounter_L1313_fn; c_wp

/-- Mirror of `Python/pytime.c:1320-1323` (`PyTime_PerfCounterRaw`). -/
def c_Python_pytime_c_PyTime_PerfCounterRaw_L1320_fn : CFunc :=
  { name := "PyTime_PerfCounterRaw"
    pyFile := "Python/pytime.c"
    lineStart := 1320
    lineEnd := 1323
    params := ["result"]
    body := (.ret (.call "PyTime_MonotonicRaw" [(.var "result")])) }

def c_Python_pytime_c_PyTime_PerfCounterRaw_L1320_spec : Prop :=
  ∀ (h : CHeap) (a_result : CVal),
    callCFuncRet c_Python_pytime_c_PyTime_PerfCounterRaw_L1320_fn [a_result] h = (defaultCEnv "PyTime_MonotonicRaw" [a_result] h).1

theorem c_Python_pytime_c_PyTime_PerfCounterRaw_L1320_thm : c_Python_pytime_c_PyTime_PerfCounterRaw_L1320_spec := by unfold c_Python_pytime_c_PyTime_PerfCounterRaw_L1320_spec c_Python_pytime_c_PyTime_PerfCounterRaw_L1320_fn; c_wp

/-- Mirror of `Python/pytime.c:1327-1366` (`_PyTime_localtime`). -/
def c_Python_pytime_c__PyTime_localtime_L1327_fn : CFunc :=
  { name := "_PyTime_localtime"
    pyFile := "Python/pytime.c"
    lineStart := 1327
    lineEnd := 1366
    params := ["t", "tm"]
    body := (.seq (.exprStmt (.int 0)) (.seq (.ifElse (.binop .eq (.call "localtime_r" [(.unop .addr (.var "t")), (.var "tm")]) (.int 0)) (.seq (.ifElse (.binop .eq (.unop .deref (.call "__errno_location" [])) (.int 0)) (.exprStmt (.int 22)) .nop) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.int 0)))) }

def c_Python_pytime_c__PyTime_localtime_L1327_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal) (a_tm : CVal),
    (((evalBinOp .eq (defaultCEnv "localtime_r" [(evalUnOp .addr a_t), a_tm] h).1 (.int 0))).truthy = true → ((evalBinOp .eq (evalUnOp .deref (defaultCEnv "__errno_location" [] (defaultCEnv "localtime_r" [(evalUnOp .addr a_t), a_tm] h).2).1) (.int 0))).truthy = true → (callCFuncRet c_Python_pytime_c__PyTime_localtime_L1327_fn [a_t, a_tm] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "localtime_r" [(evalUnOp .addr a_t), a_tm] h).1 (.int 0))).truthy = true → ((evalBinOp .eq (evalUnOp .deref (defaultCEnv "__errno_location" [] (defaultCEnv "localtime_r" [(evalUnOp .addr a_t), a_tm] h).2).1) (.int 0))).truthy = false → (callCFuncRet c_Python_pytime_c__PyTime_localtime_L1327_fn [a_t, a_tm] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "localtime_r" [(evalUnOp .addr a_t), a_tm] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pytime_c__PyTime_localtime_L1327_fn [a_t, a_tm] h = (.int 0)))

theorem c_Python_pytime_c__PyTime_localtime_L1327_thm : c_Python_pytime_c__PyTime_localtime_L1327_spec := by unfold c_Python_pytime_c__PyTime_localtime_L1327_spec c_Python_pytime_c__PyTime_localtime_L1327_fn; c_wp

/-- Mirror of `Python/pytime.c:1370-1398` (`_PyTime_gmtime`). -/
def c_Python_pytime_c__PyTime_gmtime_L1370_fn : CFunc :=
  { name := "_PyTime_gmtime"
    pyFile := "Python/pytime.c"
    lineStart := 1370
    lineEnd := 1398
    params := ["t", "tm"]
    body := (.seq (.ifElse (.binop .eq (.call "gmtime_r" [(.unop .addr (.var "t")), (.var "tm")]) (.int 0)) (.seq (.ifElse (.binop .eq (.unop .deref (.call "__errno_location" [])) (.int 0)) (.exprStmt (.int 22)) .nop) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.int 0))) }

def c_Python_pytime_c__PyTime_gmtime_L1370_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal) (a_tm : CVal),
    (((evalBinOp .eq (defaultCEnv "gmtime_r" [(evalUnOp .addr a_t), a_tm] h).1 (.int 0))).truthy = true → ((evalBinOp .eq (evalUnOp .deref (defaultCEnv "__errno_location" [] (defaultCEnv "gmtime_r" [(evalUnOp .addr a_t), a_tm] h).2).1) (.int 0))).truthy = true → (callCFuncRet c_Python_pytime_c__PyTime_gmtime_L1370_fn [a_t, a_tm] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "gmtime_r" [(evalUnOp .addr a_t), a_tm] h).1 (.int 0))).truthy = true → ((evalBinOp .eq (evalUnOp .deref (defaultCEnv "__errno_location" [] (defaultCEnv "gmtime_r" [(evalUnOp .addr a_t), a_tm] h).2).1) (.int 0))).truthy = false → (callCFuncRet c_Python_pytime_c__PyTime_gmtime_L1370_fn [a_t, a_tm] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "gmtime_r" [(evalUnOp .addr a_t), a_tm] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pytime_c__PyTime_gmtime_L1370_fn [a_t, a_tm] h = (.int 0)))

theorem c_Python_pytime_c__PyTime_gmtime_L1370_thm : c_Python_pytime_c__PyTime_gmtime_L1370_spec := by unfold c_Python_pytime_c__PyTime_gmtime_L1370_spec c_Python_pytime_c__PyTime_gmtime_L1370_fn; c_wp

/-- Mirror of `Python/pytime.c:1402-1408` (`_PyDeadline_Init`). -/
def c_Python_pytime_c__PyDeadline_Init_L1402_fn : CFunc :=
  { name := "_PyDeadline_Init"
    pyFile := "Python/pytime.c"
    lineStart := 1402
    lineEnd := 1408
    params := ["timeout"]
    body := (.seq (.exprStmt (.call "PyTime_MonotonicRaw" [(.unop .addr (.var "now"))])) (.ret (.call "_PyTime_Add" [(.var "now"), (.var "timeout")]))) }

def c_Python_pytime_c__PyDeadline_Init_L1402_spec : Prop :=
  ∀ (h : CHeap) (a_timeout : CVal),
    callCFuncRet c_Python_pytime_c__PyDeadline_Init_L1402_fn [a_timeout] h = (defaultCEnv "_PyTime_Add" [.null, a_timeout] (defaultCEnv "PyTime_MonotonicRaw" [(evalUnOp .addr .null)] h).2).1

theorem c_Python_pytime_c__PyDeadline_Init_L1402_thm : c_Python_pytime_c__PyDeadline_Init_L1402_spec := by unfold c_Python_pytime_c__PyDeadline_Init_L1402_spec c_Python_pytime_c__PyDeadline_Init_L1402_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-pytime-c-PyTime-AsTimeval-L890"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_AsTimeval"]
    statement := "_PyTime_AsTimeval satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:890-893"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_AsTimeval_L890_spec
    thm := some ``c_Python_pytime_c__PyTime_AsTimeval_L890_thm },
  { id := "c-wp-Python-pytime-c-PyTime-AsTimeval-clamp-L897"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_AsTimeval_clamp"]
    statement := "_PyTime_AsTimeval_clamp satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pytime.c:897-900"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_AsTimeval_clamp_L897_spec
    thm := some ``c_Python_pytime_c__PyTime_AsTimeval_clamp_L897_thm },
  { id := "c-wp-Python-pytime-c-PyTime-AsTimevalTime-t-L904"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_AsTimevalTime_t"]
    statement := "_PyTime_AsTimevalTime_t satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pytime.c:904-918"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_AsTimevalTime_t_L904_spec
    thm := some ``c_Python_pytime_c__PyTime_AsTimevalTime_t_L904_thm },
  { id := "c-wp-Python-pytime-c-PyTime-AsTimespec-clamp-L942"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_AsTimespec_clamp"]
    statement := "_PyTime_AsTimespec_clamp satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pytime.c:942-945"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_AsTimespec_clamp_L942_spec
    thm := some ``c_Python_pytime_c__PyTime_AsTimespec_clamp_L942_thm },
  { id := "c-wp-Python-pytime-c-PyTime-AsTimespec-L948"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_AsTimespec"]
    statement := "_PyTime_AsTimespec satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:948-951"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_AsTimespec_L948_spec
    thm := some ``c_Python_pytime_c__PyTime_AsTimespec_L948_thm },
  { id := "c-wp-Python-pytime-c-PyTime-Time-L1063"
    pyFile := "Python/pytime.c"
    pyFns := ["PyTime_Time"]
    statement := "PyTime_Time satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pytime.c:1063-1070"
    status := .proven
    prop := ``c_Python_pytime_c_PyTime_Time_L1063_spec
    thm := some ``c_Python_pytime_c_PyTime_Time_L1063_thm },
  { id := "c-wp-Python-pytime-c-pytime-round-half-even-L369"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_round_half_even"]
    statement := "pytime_round_half_even satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pytime.c:369-377"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_round_half_even_L369_spec
    thm := some ``c_Python_pytime_c_pytime_round_half_even_L369_thm },
  { id := "c-wp-Python-pytime-c-PyTime-ObjectToTimespec-L522"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_ObjectToTimespec"]
    statement := "_PyTime_ObjectToTimespec satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:522-526"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_ObjectToTimespec_L522_spec
    thm := some ``c_Python_pytime_c__PyTime_ObjectToTimespec_L522_thm },
  { id := "c-wp-Python-pytime-c-PyTime-ObjectToTimeval-L530"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_ObjectToTimeval"]
    statement := "_PyTime_ObjectToTimeval satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:530-534"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_ObjectToTimeval_L530_spec
    thm := some ``c_Python_pytime_c__PyTime_ObjectToTimeval_L530_thm },
  { id := "c-wp-Python-pytime-c-PyTime-FromSeconds-L538"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_FromSeconds"]
    statement := "_PyTime_FromSeconds satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:538-551"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_FromSeconds_L538_spec
    thm := some ``c_Python_pytime_c__PyTime_FromSeconds_L538_thm },
  { id := "c-wp-Python-pytime-c-PyTime-FromMicrosecondsClamp-L555"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_FromMicrosecondsClamp"]
    statement := "_PyTime_FromMicrosecondsClamp satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:555-559"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_FromMicrosecondsClamp_L555_spec
    thm := some ``c_Python_pytime_c__PyTime_FromMicrosecondsClamp_L555_thm },
  { id := "c-wp-Python-pytime-c-PyTime-FromTimespec-L587"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_FromTimespec"]
    statement := "_PyTime_FromTimespec satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:587-590"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_FromTimespec_L587_spec
    thm := some ``c_Python_pytime_c__PyTime_FromTimespec_L587_thm },
  { id := "c-wp-Python-pytime-c-PyTime-FromTimeval-L618"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_FromTimeval"]
    statement := "_PyTime_FromTimeval satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:618-621"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_FromTimeval_L618_spec
    thm := some ``c_Python_pytime_c__PyTime_FromTimeval_L618_thm },
  { id := "c-wp-Python-pytime-c-pytime-from-double-L626"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_from_double"]
    statement := "pytime_from_double satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pytime.c:626-647"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_from_double_L626_spec
    thm := some ``c_Python_pytime_c_pytime_from_double_L626_thm },
  { id := "c-wp-Python-pytime-c-PyTime-FromSecondsObject-L690"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_FromSecondsObject"]
    statement := "_PyTime_FromSecondsObject satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:690-693"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_FromSecondsObject_L690_spec
    thm := some ``c_Python_pytime_c__PyTime_FromSecondsObject_L690_thm },
  { id := "c-wp-Python-pytime-c-PyTime-FromMillisecondsObject-L697"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_FromMillisecondsObject"]
    statement := "_PyTime_FromMillisecondsObject satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:697-700"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_FromMillisecondsObject_L697_spec
    thm := some ``c_Python_pytime_c__PyTime_FromMillisecondsObject_L697_thm },
  { id := "c-wp-Python-pytime-c-PyTime-AsSecondsDouble-L704"
    pyFile := "Python/pytime.c"
    pyFns := ["PyTime_AsSecondsDouble"]
    statement := "PyTime_AsSecondsDouble satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pytime.c:704-720"
    status := .proven
    prop := ``c_Python_pytime_c_PyTime_AsSecondsDouble_L704_spec
    thm := some ``c_Python_pytime_c_PyTime_AsSecondsDouble_L704_thm },
  { id := "c-wp-Python-pytime-c-PyDeadline-Get-L1412"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyDeadline_Get"]
    statement := "_PyDeadline_Get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:1412-1418"
    status := .proven
    prop := ``c_Python_pytime_c__PyDeadline_Get_L1412_spec
    thm := some ``c_Python_pytime_c__PyDeadline_Get_L1412_thm },
  { id := "c-wp-Python-pytime-c-PyTime-TimeRaw-L1074"
    pyFile := "Python/pytime.c"
    pyFns := ["PyTime_TimeRaw"]
    statement := "PyTime_TimeRaw satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pytime.c:1074-1081"
    status := .proven
    prop := ``c_Python_pytime_c_PyTime_TimeRaw_L1074_spec
    thm := some ``c_Python_pytime_c_PyTime_TimeRaw_L1074_thm },
  { id := "c-wp-Python-pytime-c-PyTime-TimeWithInfo-L1085"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_TimeWithInfo"]
    statement := "_PyTime_TimeWithInfo satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:1085-1088"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_TimeWithInfo_L1085_spec
    thm := some ``c_Python_pytime_c__PyTime_TimeWithInfo_L1085_thm },
  { id := "c-wp-Python-pytime-c-PyTime-Init-L1178"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_Init"]
    statement := "_PyTime_Init satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:1178-1187"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_Init_L1178_spec
    thm := some ``c_Python_pytime_c__PyTime_Init_L1178_thm },
  { id := "c-wp-Python-pytime-c-PyTime-Monotonic-L1277"
    pyFile := "Python/pytime.c"
    pyFns := ["PyTime_Monotonic"]
    statement := "PyTime_Monotonic satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pytime.c:1277-1284"
    status := .proven
    prop := ``c_Python_pytime_c_PyTime_Monotonic_L1277_spec
    thm := some ``c_Python_pytime_c_PyTime_Monotonic_L1277_thm },
  { id := "c-wp-Python-pytime-c-PyTime-MonotonicRaw-L1288"
    pyFile := "Python/pytime.c"
    pyFns := ["PyTime_MonotonicRaw"]
    statement := "PyTime_MonotonicRaw satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pytime.c:1288-1295"
    status := .proven
    prop := ``c_Python_pytime_c_PyTime_MonotonicRaw_L1288_spec
    thm := some ``c_Python_pytime_c_PyTime_MonotonicRaw_L1288_thm },
  { id := "c-wp-Python-pytime-c-PyTime-MonotonicWithInfo-L1299"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_MonotonicWithInfo"]
    statement := "_PyTime_MonotonicWithInfo satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:1299-1302"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_MonotonicWithInfo_L1299_spec
    thm := some ``c_Python_pytime_c__PyTime_MonotonicWithInfo_L1299_thm },
  { id := "c-wp-Python-pytime-c-PyTime-PerfCounterWithInfo-L1306"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_PerfCounterWithInfo"]
    statement := "_PyTime_PerfCounterWithInfo satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:1306-1309"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_PerfCounterWithInfo_L1306_spec
    thm := some ``c_Python_pytime_c__PyTime_PerfCounterWithInfo_L1306_thm },
  { id := "c-wp-Python-pytime-c-PyTime-PerfCounter-L1313"
    pyFile := "Python/pytime.c"
    pyFns := ["PyTime_PerfCounter"]
    statement := "PyTime_PerfCounter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:1313-1316"
    status := .proven
    prop := ``c_Python_pytime_c_PyTime_PerfCounter_L1313_spec
    thm := some ``c_Python_pytime_c_PyTime_PerfCounter_L1313_thm },
  { id := "c-wp-Python-pytime-c-PyTime-PerfCounterRaw-L1320"
    pyFile := "Python/pytime.c"
    pyFns := ["PyTime_PerfCounterRaw"]
    statement := "PyTime_PerfCounterRaw satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:1320-1323"
    status := .proven
    prop := ``c_Python_pytime_c_PyTime_PerfCounterRaw_L1320_spec
    thm := some ``c_Python_pytime_c_PyTime_PerfCounterRaw_L1320_thm },
  { id := "c-wp-Python-pytime-c-PyTime-localtime-L1327"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_localtime"]
    statement := "_PyTime_localtime satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pytime.c:1327-1366"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_localtime_L1327_spec
    thm := some ``c_Python_pytime_c__PyTime_localtime_L1327_thm },
  { id := "c-wp-Python-pytime-c-PyTime-gmtime-L1370"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_gmtime"]
    statement := "_PyTime_gmtime satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pytime.c:1370-1398"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_gmtime_L1370_spec
    thm := some ``c_Python_pytime_c__PyTime_gmtime_L1370_thm },
  { id := "c-wp-Python-pytime-c-PyDeadline-Init-L1402"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyDeadline_Init"]
    statement := "_PyDeadline_Init satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pytime.c:1402-1408"
    status := .proven
    prop := ``c_Python_pytime_c__PyDeadline_Init_L1402_spec
    thm := some ``c_Python_pytime_c__PyDeadline_Init_L1402_thm }
]

end PyLean.CWP.CWave9f
