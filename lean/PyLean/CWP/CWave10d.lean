import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave10d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/fileutils.c:2181-2201` (`_Py_isabs`). -/
def c_Python_fileutils_c__Py_isabs_L2181_fn : CFunc :=
  { name := "_Py_isabs"
    pyFile := "Python/fileutils.c"
    lineStart := 2181
    lineEnd := 2201
    params := ["path"]
    body := (.ret (.binop .eq (.index (.var "path") (.int 0)) (.int 47))) }

def c_Python_fileutils_c__Py_isabs_L2181_spec : Prop :=
  ∀ (h : CHeap) (o_path : Nat),
    callCFuncRet c_Python_fileutils_c__Py_isabs_L2181_fn [(.ptr o_path)] h = (evalBinOp .eq (h.arr o_path 0) (.int 47))

theorem c_Python_fileutils_c__Py_isabs_L2181_thm : c_Python_fileutils_c__Py_isabs_L2181_spec := by unfold c_Python_fileutils_c__Py_isabs_L2181_spec c_Python_fileutils_c__Py_isabs_L2181_fn; c_wp

/-- Mirror of `Python/fileutils.c:2495-2500` (`_Py_add_relfile`). -/
def c_Python_fileutils_c__Py_add_relfile_L2495_fn : CFunc :=
  { name := "_Py_add_relfile"
    pyFile := "Python/fileutils.c"
    lineStart := 2495
    lineEnd := 2500
    params := ["dirname", "relfile", "bufsize"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "join_relfile" [(.var "dirname"), (.var "bufsize"), (.var "dirname"), (.var "relfile")])))) }

def c_Python_fileutils_c__Py_add_relfile_L2495_spec : Prop :=
  ∀ (h : CHeap) (a_dirname : CVal) (a_relfile : CVal) (a_bufsize : CVal),
    callCFuncRet c_Python_fileutils_c__Py_add_relfile_L2495_fn [a_dirname, a_relfile, a_bufsize] h = (defaultCEnv "join_relfile" [a_dirname, a_bufsize, a_dirname, a_relfile] h).1

theorem c_Python_fileutils_c__Py_add_relfile_L2495_thm : c_Python_fileutils_c__Py_add_relfile_L2495_spec := by unfold c_Python_fileutils_c__Py_add_relfile_L2495_spec c_Python_fileutils_c__Py_add_relfile_L2495_fn; c_wp

/-- Mirror of `Python/fileutils.c:2641-2645` (`_Py_normpath`). -/
def c_Python_fileutils_c__Py_normpath_L2641_fn : CFunc :=
  { name := "_Py_normpath"
    pyFile := "Python/fileutils.c"
    lineStart := 2641
    lineEnd := 2645
    params := ["path", "size"]
    body := (.ret (.call "_Py_normpath_and_size" [(.var "path"), (.var "size"), (.unop .addr (.var "norm_length"))])) }

def c_Python_fileutils_c__Py_normpath_L2641_spec : Prop :=
  ∀ (h : CHeap) (a_path : CVal) (a_size : CVal),
    callCFuncRet c_Python_fileutils_c__Py_normpath_L2641_fn [a_path, a_size] h = (defaultCEnv "_Py_normpath_and_size" [a_path, a_size, (evalUnOp .addr .null)] h).1

theorem c_Python_fileutils_c__Py_normpath_L2641_thm : c_Python_fileutils_c__Py_normpath_L2641_spec := by unfold c_Python_fileutils_c__Py_normpath_L2641_spec c_Python_fileutils_c__Py_normpath_L2641_fn; c_wp

/-- Mirror of `Python/fileutils.c:2654-2678` (`_Py_wgetcwd`). -/
def c_Python_fileutils_c__Py_wgetcwd_L2654_fn : CFunc :=
  { name := "_Py_wgetcwd"
    pyFile := "Python/fileutils.c"
    lineStart := 2654
    lineEnd := 2678
    params := ["buf", "buflen"]
    body := (.seq (.ifElse (.binop .eq (.call "getcwd" [(.var "fname"), (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "wname" "Py_DecodeLocale" [(.var "fname"), (.unop .addr (.var "len"))]) (.seq (.ifElse (.binop .eq (.var "wname") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .le (.var "buflen") (.var "len")) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "wname")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "wcsncpy" [(.var "buf"), (.var "wname"), (.var "buflen")])) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "wname")])) (.ret (.var "buf")))))))) }

def c_Python_fileutils_c__Py_wgetcwd_L2654_spec : Prop :=
  ∀ (h : CHeap) (a_buf : CVal) (a_buflen : CVal),
    (((evalBinOp .eq (defaultCEnv "getcwd" [.null, (evalBinOp .add (evalBinOp .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_wgetcwd_L2654_fn [a_buf, a_buflen] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "getcwd" [.null, (evalBinOp .add (evalBinOp .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "Py_DecodeLocale" [.null, (evalUnOp .addr .null)] (defaultCEnv "getcwd" [.null, (evalBinOp .add (evalBinOp .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_wgetcwd_L2654_fn [a_buf, a_buflen] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "getcwd" [.null, (evalBinOp .add (evalBinOp .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "Py_DecodeLocale" [.null, (evalUnOp .addr .null)] (defaultCEnv "getcwd" [.null, (evalBinOp .add (evalBinOp .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))] h).2).1 (.int 0))).truthy = false → ((evalBinOp .le a_buflen .null)).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_wgetcwd_L2654_fn [a_buf, a_buflen] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "getcwd" [.null, (evalBinOp .add (evalBinOp .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "Py_DecodeLocale" [.null, (evalUnOp .addr .null)] (defaultCEnv "getcwd" [.null, (evalBinOp .add (evalBinOp .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))] h).2).1 (.int 0))).truthy = false → ((evalBinOp .le a_buflen .null)).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_wgetcwd_L2654_fn [a_buf, a_buflen] h = a_buf))

theorem c_Python_fileutils_c__Py_wgetcwd_L2654_thm : c_Python_fileutils_c__Py_wgetcwd_L2654_spec := by unfold c_Python_fileutils_c__Py_wgetcwd_L2654_spec c_Python_fileutils_c__Py_wgetcwd_L2654_fn; c_wp

/-- Mirror of `Python/fileutils.c:2686-2749` (`_Py_dup`). -/
def c_Python_fileutils_c__Py_dup_L2686_fn : CFunc :=
  { name := "_Py_dup"
    pyFile := "Python/fileutils.c"
    lineStart := 2686
    lineEnd := 2749
    params := ["fd"]
    body := (.seq (.exprStmt (.call "_Py_AssertHoldsTstateFunc" [(.str "__func__")])) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "fd" "fcntl" [(.var "fd"), (.int 1030), (.int 0)]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.ifElse (.binop .lt (.var "fd") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.var "fd"))))) }

def c_Python_fileutils_c__Py_dup_L2686_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal),
    (((evalBinOp .lt (defaultCEnv "fcntl" [a_fd, (.int 1030), (.int 0)] (defaultCEnv "PyEval_SaveThread" [] (defaultCEnv "_Py_AssertHoldsTstateFunc" [(.str "__func__")] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_dup_L2686_fn [a_fd] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "fcntl" [a_fd, (.int 1030), (.int 0)] (defaultCEnv "PyEval_SaveThread" [] (defaultCEnv "_Py_AssertHoldsTstateFunc" [(.str "__func__")] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_dup_L2686_fn [a_fd] h = (defaultCEnv "fcntl" [a_fd, (.int 1030), (.int 0)] (defaultCEnv "PyEval_SaveThread" [] (defaultCEnv "_Py_AssertHoldsTstateFunc" [(.str "__func__")] h).2).2).1))

theorem c_Python_fileutils_c__Py_dup_L2686_thm : c_Python_fileutils_c__Py_dup_L2686_spec := by unfold c_Python_fileutils_c__Py_dup_L2686_spec c_Python_fileutils_c__Py_dup_L2686_fn; c_wp

/-- Mirror of `Python/fileutils.c:2756-2768` (`_Py_get_blocking`). -/
def c_Python_fileutils_c__Py_get_blocking_L2756_fn : CFunc :=
  { name := "_Py_get_blocking"
    pyFile := "Python/fileutils.c"
    lineStart := 2756
    lineEnd := 2768
    params := ["fd"]
    body := (.seq (.callAssign "flags" "fcntl" [(.var "fd"), (.int 3), (.int 0)]) (.seq (.ifElse (.binop .lt (.var "flags") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.unop .not (.binop .band (.var "flags") (.int 2048)))))) }

def c_Python_fileutils_c__Py_get_blocking_L2756_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal),
    (((evalBinOp .lt (defaultCEnv "fcntl" [a_fd, (.int 3), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_get_blocking_L2756_fn [a_fd] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "fcntl" [a_fd, (.int 3), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_get_blocking_L2756_fn [a_fd] h = (evalUnOp .not (evalBinOp .band (defaultCEnv "fcntl" [a_fd, (.int 3), (.int 0)] h).1 (.int 2048)))))

theorem c_Python_fileutils_c__Py_get_blocking_L2756_thm : c_Python_fileutils_c__Py_get_blocking_L2756_spec := by unfold c_Python_fileutils_c__Py_get_blocking_L2756_spec c_Python_fileutils_c__Py_get_blocking_L2756_fn; c_wp

/-- Mirror of `Python/fileutils.c:2777-2810` (`_Py_set_blocking`). -/
def c_Python_fileutils_c__Py_set_blocking_L2777_fn : CFunc :=
  { name := "_Py_set_blocking"
    pyFile := "Python/fileutils.c"
    lineStart := 2777
    lineEnd := 2810
    params := ["fd", "blocking"]
    body := (.seq (.assignLocal "arg" (.unop .not (.var "blocking"))) (.seq (.ifElse (.binop .lt (.call "ioctl" [(.var "fd"), (.int 21537), (.unop .addr (.var "arg"))]) (.int 0)) .nop .nop) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1))))))) }

def c_Python_fileutils_c__Py_set_blocking_L2777_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal) (a_blocking : CVal),
    (((evalBinOp .lt (defaultCEnv "ioctl" [a_fd, (.int 21537), (evalUnOp .addr (evalUnOp .not a_blocking))] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_set_blocking_L2777_fn [a_fd, a_blocking] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "ioctl" [a_fd, (.int 21537), (evalUnOp .addr (evalUnOp .not a_blocking))] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_set_blocking_L2777_fn [a_fd, a_blocking] h = (.int 0)))

theorem c_Python_fileutils_c__Py_set_blocking_L2777_thm : c_Python_fileutils_c__Py_set_blocking_L2777_spec := by unfold c_Python_fileutils_c__Py_set_blocking_L2777_spec c_Python_fileutils_c__Py_set_blocking_L2777_fn; c_wp

/-- Mirror of `Python/fileutils.c:3108-3124` (`_Py_GetTicksPerSecond`). -/
def c_Python_fileutils_c__Py_GetTicksPerSecond_L3108_fn : CFunc :=
  { name := "_Py_GetTicksPerSecond"
    pyFile := "Python/fileutils.c"
    lineStart := 3108
    lineEnd := 3124
    params := ["ticks_per_second"]
    body := (.seq (.callAssign "value" "sysconf" [(.var "_SC_CLK_TCK")]) (.seq (.ifElse (.binop .lt (.var "value") (.int 1)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.var "value")) (.ret (.int 0))))) }

def c_Python_fileutils_c__Py_GetTicksPerSecond_L3108_spec : Prop :=
  ∀ (h : CHeap) (a_ticks_per_second : CVal),
    (((evalBinOp .lt (defaultCEnv "sysconf" [.null] h).1 (.int 1))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_GetTicksPerSecond_L3108_fn [a_ticks_per_second] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "sysconf" [.null] h).1 (.int 1))).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_GetTicksPerSecond_L3108_fn [a_ticks_per_second] h = (.int 0)))

theorem c_Python_fileutils_c__Py_GetTicksPerSecond_L3108_thm : c_Python_fileutils_c__Py_GetTicksPerSecond_L3108_spec := by unfold c_Python_fileutils_c__Py_GetTicksPerSecond_L3108_spec c_Python_fileutils_c__Py_GetTicksPerSecond_L3108_fn; c_wp

/-- Mirror of `Python/fileutils.c:3131-3174` (`_Py_IsValidFD`). -/
def c_Python_fileutils_c__Py_IsValidFD_L3131_fn : CFunc :=
  { name := "_Py_IsValidFD"
    pyFile := "Python/fileutils.c"
    lineStart := 3131
    lineEnd := 3174
    params := ["fd"]
    body := (.seq (.ifElse (.binop .lt (.var "fd") (.int 0)) (.ret (.int 0)) .nop) (.ret (.binop .ge (.call "fcntl" [(.var "fd"), (.int 1)]) (.int 0)))) }

def c_Python_fileutils_c__Py_IsValidFD_L3131_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal),
    (((evalBinOp .lt a_fd (.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_IsValidFD_L3131_fn [a_fd] h = (.int 0))) ∧
    (((evalBinOp .lt a_fd (.int 0))).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_IsValidFD_L3131_fn [a_fd] h = (evalBinOp .ge (defaultCEnv "fcntl" [a_fd, (.int 1)] h).1 (.int 0))))

theorem c_Python_fileutils_c__Py_IsValidFD_L3131_thm : c_Python_fileutils_c__Py_IsValidFD_L3131_spec := by unfold c_Python_fileutils_c__Py_IsValidFD_L3131_spec c_Python_fileutils_c__Py_IsValidFD_L3131_fn; c_wp

/-- Mirror of `Python/fileutils.c:3183-3268` (`_Py_strerror`). -/
def c_Python_fileutils_c__Py_strerror_L3183_fn : CFunc :=
  { name := "_Py_strerror"
    pyFile := "Python/fileutils.c"
    lineStart := 3183
    lineEnd := 3268
    params := ["code"]
    body := (.seq (.assignLocal "errors" (.str "surrogateescape")) (.seq (.callAssign "message" "strerror_r" [(.var "code"), (.var "buffer"), (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "PyUnicode_DecodeLocale" [(.var "message"), (.var "errors")]))))) }

def c_Python_fileutils_c__Py_strerror_L3183_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal),
    callCFuncRet c_Python_fileutils_c__Py_strerror_L3183_fn [a_code] h = (defaultCEnv "PyUnicode_DecodeLocale" [(defaultCEnv "strerror_r" [a_code, .null, (evalBinOp .add (evalBinOp .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))] h).1, (.str "surrogateescape")] (defaultCEnv "strerror_r" [a_code, .null, (evalBinOp .add (evalBinOp .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))] h).2).1

theorem c_Python_fileutils_c__Py_strerror_L3183_thm : c_Python_fileutils_c__Py_strerror_L3183_spec := by unfold c_Python_fileutils_c__Py_strerror_L3183_spec c_Python_fileutils_c__Py_strerror_L3183_fn; c_wp

/-- Mirror of `Python/specialize.c:347-351` (`set_counter`). -/
def c_Python_specialize_c_set_counter_L347_fn : CFunc :=
  { name := "set_counter"
    pyFile := "Python/specialize.c"
    lineStart := 347
    lineEnd := 351
    params := ["counter", "value"]
    body := (.assignField (.var "counter") "value_and_backoff" (.field (.var "value") "value_and_backoff")) }

def c_Python_specialize_c_set_counter_L347_spec : Prop :=
  ∀ (h : CHeap) (o_counter : Nat) (o_value : Nat),
    (callCFuncHeap c_Python_specialize_c_set_counter_L347_fn [(.ptr o_counter), (.ptr o_value)] h).fields o_counter "value_and_backoff" = (h.fields o_value "value_and_backoff") ∧
    (∀ f' : String, f' ≠ "value_and_backoff" → (callCFuncHeap c_Python_specialize_c_set_counter_L347_fn [(.ptr o_counter), (.ptr o_value)] h).fields o_counter f' = h.fields o_counter f')

theorem c_Python_specialize_c_set_counter_L347_thm : c_Python_specialize_c_set_counter_L347_spec := by unfold c_Python_specialize_c_set_counter_L347_spec c_Python_specialize_c_set_counter_L347_fn; c_wp

/-- Mirror of `Python/specialize.c:354-360` (`load_counter`). -/
def c_Python_specialize_c_load_counter_L354_fn : CFunc :=
  { name := "load_counter"
    pyFile := "Python/specialize.c"
    lineStart := 354
    lineEnd := 360
    params := ["counter"]
    body := (.seq (.assignLocal "result" (.opaque "init_list" [(.field (.var "counter") "value_and_backoff")])) (.ret (.var "result"))) }

def c_Python_specialize_c_load_counter_L354_spec : Prop :=
  ∀ (h : CHeap) (o_counter : Nat),
    callCFuncRet c_Python_specialize_c_load_counter_L354_fn [(.ptr o_counter)] h = (.opaque "init_list" [(h.fields o_counter "value_and_backoff")])

theorem c_Python_specialize_c_load_counter_L354_thm : c_Python_specialize_c_load_counter_L354_spec := by unfold c_Python_specialize_c_load_counter_L354_spec c_Python_specialize_c_load_counter_L354_fn; c_wp

/-- Mirror of `Python/specialize.c:449-464` (`specialize_module_load_attr`). -/
def c_Python_specialize_c_specialize_module_load_attr_L449_fn : CFunc :=
  { name := "specialize_module_load_attr"
    pyFile := "Python/specialize.c"
    lineStart := 449
    lineEnd := 464
    params := ["owner", "instr", "name"]
    body := (.seq (.assignLocal "m" (.var "owner")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .band (.field (.call "__cwp_Py_TYPE" [(.var "owner")]) "tp_flags") (.binop .shl (.int 1) (.int 4))) (.int 0))])) (.seq (.assignLocal "dict" (.field (.var "m") "md_dict")) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "dict")])) (.seq (.callAssign "result" "specialize_module_load_attr_lock_held" [(.var "dict"), (.var "instr"), (.var "name")]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.var "result"))))))))) }

def c_Python_specialize_c_specialize_module_load_attr_L449_spec : Prop :=
  ∀ (h : CHeap) (o_owner : Nat) (a_instr : CVal) (a_name : CVal),
    (((evalBinOp .eq (h.fields o_owner "md_dict") (.int 0))).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_module_load_attr_L449_fn [(.ptr o_owner), a_instr, a_name] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (h.fields o_owner "md_dict") (.int 0))).truthy = false → (callCFuncRet c_Python_specialize_c_specialize_module_load_attr_L449_fn [(.ptr o_owner), a_instr, a_name] h = (defaultCEnv "specialize_module_load_attr_lock_held" [(h.fields o_owner "md_dict"), a_instr, a_name] h).1))

theorem c_Python_specialize_c_specialize_module_load_attr_L449_thm : c_Python_specialize_c_specialize_module_load_attr_L449_spec := by unfold c_Python_specialize_c_specialize_module_load_attr_L449_spec c_Python_specialize_c_specialize_module_load_attr_L449_fn; c_wp

/-- Mirror of `Python/specialize.c:469-488` (`_Py_Specialize_LoadSuperAttr`). -/
def c_Python_specialize_c__Py_Specialize_LoadSuperAttr_L469_fn : CFunc :=
  { name := "_Py_Specialize_LoadSuperAttr"
    pyFile := "Python/specialize.c"
    lineStart := 469
    lineEnd := 488
    params := ["global_super_st", "cls_st", "instr", "load_method"]
    body := (.seq (.callAssign "global_super" "PyStackRef_AsPyObjectBorrow" [(.var "global_super_st")]) (.seq (.callAssign "cls" "PyStackRef_AsPyObjectBorrow" [(.var "cls_st")]) (.seq (.exprStmt (.call "__cwp_assert" [(.int 1)])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "_PyOpcode_Caches") (.int 95)) (.binop .div (.opaque "sizeof__PySuperAttrCache" []) (.opaque "sizeof__Py_CODEUNIT" [])))])) (.seq (.ifElse (.binop .ne (.var "global_super") (.unop .addr (.var "PySuper_Type"))) .nop .nop) (.seq (.ifElse (.unop .not (.call "PyType_Check" [(.var "cls")])) .nop .nop) (.seq (.assignLocal "load_code" (.ite (.var "load_method") (.int 199) (.int 198))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.var "load_code")])) (.seq (.ret .void) (.exprStmt (.call "unspecialize" [(.var "instr")]))))))))))) }

def c_Python_specialize_c__Py_Specialize_LoadSuperAttr_L469_spec : Prop :=
  ∀ (h : CHeap) (a_global_super_st : CVal) (a_cls_st : CVal) (a_instr : CVal) (a_load_method : CVal),
    (((evalBinOp .ne (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_global_super_st] h).1 (evalUnOp .addr .null))).truthy = true → ((evalUnOp .not (defaultCEnv "PyType_Check" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_cls_st] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_global_super_st] h).2).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_cls_st] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_global_super_st] h).2).2).1)).truthy = true → (callCFuncRet c_Python_specialize_c__Py_Specialize_LoadSuperAttr_L469_fn [a_global_super_st, a_cls_st, a_instr, a_load_method] h = .void)) ∧
    (((evalBinOp .ne (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_global_super_st] h).1 (evalUnOp .addr .null))).truthy = true → ((evalUnOp .not (defaultCEnv "PyType_Check" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_cls_st] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_global_super_st] h).2).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_cls_st] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_global_super_st] h).2).2).1)).truthy = false → (callCFuncRet c_Python_specialize_c__Py_Specialize_LoadSuperAttr_L469_fn [a_global_super_st, a_cls_st, a_instr, a_load_method] h = .void)) ∧
    (((evalBinOp .ne (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_global_super_st] h).1 (evalUnOp .addr .null))).truthy = false → ((evalUnOp .not (defaultCEnv "PyType_Check" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_cls_st] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_global_super_st] h).2).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_cls_st] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_global_super_st] h).2).2).1)).truthy = true → (callCFuncRet c_Python_specialize_c__Py_Specialize_LoadSuperAttr_L469_fn [a_global_super_st, a_cls_st, a_instr, a_load_method] h = .void)) ∧
    (((evalBinOp .ne (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_global_super_st] h).1 (evalUnOp .addr .null))).truthy = false → ((evalUnOp .not (defaultCEnv "PyType_Check" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_cls_st] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_global_super_st] h).2).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_cls_st] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_global_super_st] h).2).2).1)).truthy = false → (callCFuncRet c_Python_specialize_c__Py_Specialize_LoadSuperAttr_L469_fn [a_global_super_st, a_cls_st, a_instr, a_load_method] h = .void))

theorem c_Python_specialize_c__Py_Specialize_LoadSuperAttr_L469_thm : c_Python_specialize_c__Py_Specialize_LoadSuperAttr_L469_spec := by unfold c_Python_specialize_c__Py_Specialize_LoadSuperAttr_L469_spec c_Python_specialize_c__Py_Specialize_LoadSuperAttr_L469_fn; c_wp

/-- Mirror of `Python/specialize.c:551-555` (`descriptor_is_class`). -/
def c_Python_specialize_c_descriptor_is_class_L551_fn : CFunc :=
  { name := "descriptor_is_class"
    pyFile := "Python/specialize.c"
    lineStart := 551
    lineEnd := 555
    params := ["descriptor", "name"]
    body := (.ret (.binop .and (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "name"), (.str "__class__")]) (.int 0)) (.binop .eq (.var "descriptor") (.call "_PyType_Lookup" [(.unop .addr (.var "PyBaseObject_Type")), (.var "name")])))) }

def c_Python_specialize_c_descriptor_is_class_L551_spec : Prop :=
  ∀ (h : CHeap) (a_descriptor : CVal) (a_name : CVal),
    callCFuncRet c_Python_specialize_c_descriptor_is_class_L551_fn [a_descriptor, a_name] h = (evalBinOp .and (evalBinOp .eq (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (.str "__class__")] h).1 (.int 0)) (evalBinOp .eq a_descriptor (defaultCEnv "_PyType_Lookup" [(evalUnOp .addr .null), a_name] (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (.str "__class__")] h).2).1))

theorem c_Python_specialize_c_descriptor_is_class_L551_thm : c_Python_specialize_c_descriptor_is_class_L551_spec := by unfold c_Python_specialize_c_descriptor_is_class_L551_spec c_Python_specialize_c_descriptor_is_class_L551_fn; c_wp

/-- Mirror of `Python/specialize.c:618-630` (`analyze_descriptor_store`). -/
def c_Python_specialize_c_analyze_descriptor_store_L618_fn : CFunc :=
  { name := "analyze_descriptor_store"
    pyFile := "Python/specialize.c"
    lineStart := 618
    lineEnd := 630
    params := ["type", "name", "descr", "tp_version"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "type") "tp_setattro") (.var "PyObject_GenericSetAttr")) (.seq (.exprStmt (.int 0)) (.ret (.var "GETSET_OVERRIDDEN"))) .nop) (.seq (.callAssign "descriptor" "_PyType_LookupRefAndVersion" [(.var "type"), (.var "name"), (.var "tp_version")]) (.seq (.exprStmt (.var "descriptor")) (.seq (.ifElse (.call "descriptor_is_class" [(.var "descriptor"), (.var "name")]) (.ret (.var "DUNDER_CLASS")) .nop) (.ret (.call "classify_descriptor" [(.var "descriptor"), (.int 0)])))))) }

def c_Python_specialize_c_analyze_descriptor_store_L618_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (a_name : CVal) (a_descr : CVal) (a_tp_version : CVal),
    (((evalBinOp .ne (h.fields o_type "tp_setattro") .null)).truthy = true → (callCFuncRet c_Python_specialize_c_analyze_descriptor_store_L618_fn [(.ptr o_type), a_name, a_descr, a_tp_version] h = .null)) ∧
    (((evalBinOp .ne (h.fields o_type "tp_setattro") .null)).truthy = false → ((defaultCEnv "descriptor_is_class" [(defaultCEnv "_PyType_LookupRefAndVersion" [(.ptr o_type), a_name, a_tp_version] h).1, a_name] (defaultCEnv "_PyType_LookupRefAndVersion" [(.ptr o_type), a_name, a_tp_version] h).2).1).truthy = true → (callCFuncRet c_Python_specialize_c_analyze_descriptor_store_L618_fn [(.ptr o_type), a_name, a_descr, a_tp_version] h = .null)) ∧
    (((evalBinOp .ne (h.fields o_type "tp_setattro") .null)).truthy = false → ((defaultCEnv "descriptor_is_class" [(defaultCEnv "_PyType_LookupRefAndVersion" [(.ptr o_type), a_name, a_tp_version] h).1, a_name] (defaultCEnv "_PyType_LookupRefAndVersion" [(.ptr o_type), a_name, a_tp_version] h).2).1).truthy = false → (callCFuncRet c_Python_specialize_c_analyze_descriptor_store_L618_fn [(.ptr o_type), a_name, a_descr, a_tp_version] h = (defaultCEnv "classify_descriptor" [(defaultCEnv "_PyType_LookupRefAndVersion" [(.ptr o_type), a_name, a_tp_version] h).1, (.int 0)] (defaultCEnv "descriptor_is_class" [(defaultCEnv "_PyType_LookupRefAndVersion" [(.ptr o_type), a_name, a_tp_version] h).1, a_name] (defaultCEnv "_PyType_LookupRefAndVersion" [(.ptr o_type), a_name, a_tp_version] h).2).2).1))

theorem c_Python_specialize_c_analyze_descriptor_store_L618_thm : c_Python_specialize_c_analyze_descriptor_store_L618_spec := by unfold c_Python_specialize_c_analyze_descriptor_store_L618_spec c_Python_specialize_c_analyze_descriptor_store_L618_fn; c_wp

/-- Mirror of `Python/specialize.c:1454-1469` (`_Py_Specialize_LoadGlobal`). -/
def c_Python_specialize_c__Py_Specialize_LoadGlobal_L1454_fn : CFunc :=
  { name := "_Py_Specialize_LoadGlobal"
    pyFile := "Python/specialize.c"
    lineStart := 1454
    lineEnd := 1469
    params := ["globals", "builtins", "instr", "name"]
    body := (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION2" [(.var "globals"), (.var "builtins")])) (.seq (.exprStmt (.call "specialize_load_global_lock_held" [(.var "globals"), (.var "builtins"), (.var "instr"), (.var "name")])) (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION2" [])))) }

def c_Python_specialize_c__Py_Specialize_LoadGlobal_L1454_spec : Prop :=
  ∀ (h : CHeap) (a_globals : CVal) (a_builtins : CVal) (a_instr : CVal) (a_name : CVal),
    (callCFuncHeap c_Python_specialize_c__Py_Specialize_LoadGlobal_L1454_fn [a_globals, a_builtins, a_instr, a_name] h).fields = ((defaultCEnv "specialize_load_global_lock_held" [a_globals, a_builtins, a_instr, a_name] h).2).fields ∧
    (callCFuncHeap c_Python_specialize_c__Py_Specialize_LoadGlobal_L1454_fn [a_globals, a_builtins, a_instr, a_name] h).exc = ((defaultCEnv "specialize_load_global_lock_held" [a_globals, a_builtins, a_instr, a_name] h).2).exc

theorem c_Python_specialize_c__Py_Specialize_LoadGlobal_L1454_thm : c_Python_specialize_c__Py_Specialize_LoadGlobal_L1454_spec := by unfold c_Python_specialize_c__Py_Specialize_LoadGlobal_L1454_spec c_Python_specialize_c__Py_Specialize_LoadGlobal_L1454_fn; c_wp

/-- Mirror of `Python/specialize.c:1472-1481` (`function_kind`). -/
def c_Python_specialize_c_function_kind_L1472_fn : CFunc :=
  { name := "function_kind"
    pyFile := "Python/specialize.c"
    lineStart := 1472
    lineEnd := 1481
    params := ["code"]
    body := (.seq (.assignLocal "flags" (.field (.var "code") "co_flags")) (.seq (.ifElse (.binop .or (.binop .band (.var "flags") (.binop .bor (.int 8) (.int 4))) (.field (.var "code") "co_kwonlyargcount")) (.ret (.int 7)) .nop) (.seq (.ifElse (.binop .eq (.binop .band (.var "flags") (.int 1)) (.int 0)) (.ret (.int 8)) .nop) (.ret (.int 0))))) }

def c_Python_specialize_c_function_kind_L1472_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat),
    (((evalBinOp .or (evalBinOp .band (h.fields o_code "co_flags") (evalBinOp .bor (.int 8) (.int 4))) (h.fields o_code "co_kwonlyargcount"))).truthy = true → (callCFuncRet c_Python_specialize_c_function_kind_L1472_fn [(.ptr o_code)] h = (.int 7))) ∧
    (((evalBinOp .or (evalBinOp .band (h.fields o_code "co_flags") (evalBinOp .bor (.int 8) (.int 4))) (h.fields o_code "co_kwonlyargcount"))).truthy = false → ((evalBinOp .eq (evalBinOp .band (h.fields o_code "co_flags") (.int 1)) (.int 0))).truthy = true → (callCFuncRet c_Python_specialize_c_function_kind_L1472_fn [(.ptr o_code)] h = (.int 8))) ∧
    (((evalBinOp .or (evalBinOp .band (h.fields o_code "co_flags") (evalBinOp .bor (.int 8) (.int 4))) (h.fields o_code "co_kwonlyargcount"))).truthy = false → ((evalBinOp .eq (evalBinOp .band (h.fields o_code "co_flags") (.int 1)) (.int 0))).truthy = false → (callCFuncRet c_Python_specialize_c_function_kind_L1472_fn [(.ptr o_code)] h = (.int 0)))

theorem c_Python_specialize_c_function_kind_L1472_thm : c_Python_specialize_c_function_kind_L1472_spec := by unfold c_Python_specialize_c_function_kind_L1472_spec c_Python_specialize_c_function_kind_L1472_fn; c_wp

/-- Mirror of `Python/fileutils.c:146-168` (`is_valid_wide_char`). -/
def c_Python_fileutils_c_is_valid_wide_char_L146_fn : CFunc :=
  { name := "is_valid_wide_char"
    pyFile := "Python/fileutils.c"
    lineStart := 146
    lineEnd := 168
    params := ["ch"]
    body := (.seq (.ifElse (.call "Py_UNICODE_IS_SURROGATE" [(.var "ch")]) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .gt (.var "ch") (.int 1114111)) (.ret (.int 0)) .nop) (.ret (.int 1)))) }

def c_Python_fileutils_c_is_valid_wide_char_L146_spec : Prop :=
  ∀ (h : CHeap) (a_ch : CVal),
    (((defaultCEnv "Py_UNICODE_IS_SURROGATE" [a_ch] h).1).truthy = true → (callCFuncRet c_Python_fileutils_c_is_valid_wide_char_L146_fn [a_ch] h = (.int 0))) ∧
    (((defaultCEnv "Py_UNICODE_IS_SURROGATE" [a_ch] h).1).truthy = false → ((evalBinOp .gt a_ch (.int 1114111))).truthy = true → (callCFuncRet c_Python_fileutils_c_is_valid_wide_char_L146_fn [a_ch] h = (.int 0))) ∧
    (((defaultCEnv "Py_UNICODE_IS_SURROGATE" [a_ch] h).1).truthy = false → ((evalBinOp .gt a_ch (.int 1114111))).truthy = false → (callCFuncRet c_Python_fileutils_c_is_valid_wide_char_L146_fn [a_ch] h = (.int 1)))

theorem c_Python_fileutils_c_is_valid_wide_char_L146_thm : c_Python_fileutils_c_is_valid_wide_char_L146_spec := by unfold c_Python_fileutils_c_is_valid_wide_char_L146_spec c_Python_fileutils_c_is_valid_wide_char_L146_fn; c_wp

/-- Mirror of `Python/fileutils.c:189-199` (`_Py_mbrtowc`). -/
def c_Python_fileutils_c__Py_mbrtowc_L189_fn : CFunc :=
  { name := "_Py_mbrtowc"
    pyFile := "Python/fileutils.c"
    lineStart := 189
    lineEnd := 199
    params := ["pwc", "str", "len", "pmbs"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "count" "mbrtowc" [(.var "pwc"), (.var "str"), (.var "len"), (.var "pmbs")]) (.seq (.ifElse (.binop .and (.binop .and (.binop .ne (.var "count") (.int 0)) (.binop .ne (.var "count") (.var "DECODE_ERROR"))) (.binop .ne (.var "count") (.var "INCOMPLETE_CHARACTER"))) (.ifElse (.unop .not (.call "is_valid_wide_char" [(.unop .deref (.var "pwc"))])) (.ret (.var "DECODE_ERROR")) .nop) .nop) (.ret (.var "count"))))) }

def c_Python_fileutils_c__Py_mbrtowc_L189_spec : Prop :=
  ∀ (h : CHeap) (a_pwc : CVal) (a_str : CVal) (a_len : CVal) (a_pmbs : CVal),
    (((evalBinOp .and (evalBinOp .and (evalBinOp .ne (defaultCEnv "mbrtowc" [a_pwc, a_str, a_len, a_pmbs] h).1 (.int 0)) (evalBinOp .ne (defaultCEnv "mbrtowc" [a_pwc, a_str, a_len, a_pmbs] h).1 .null)) (evalBinOp .ne (defaultCEnv "mbrtowc" [a_pwc, a_str, a_len, a_pmbs] h).1 .null))).truthy = true → ((evalUnOp .not (defaultCEnv "is_valid_wide_char" [(evalUnOp .deref a_pwc)] (defaultCEnv "mbrtowc" [a_pwc, a_str, a_len, a_pmbs] h).2).1)).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_mbrtowc_L189_fn [a_pwc, a_str, a_len, a_pmbs] h = .null)) ∧
    (((evalBinOp .and (evalBinOp .and (evalBinOp .ne (defaultCEnv "mbrtowc" [a_pwc, a_str, a_len, a_pmbs] h).1 (.int 0)) (evalBinOp .ne (defaultCEnv "mbrtowc" [a_pwc, a_str, a_len, a_pmbs] h).1 .null)) (evalBinOp .ne (defaultCEnv "mbrtowc" [a_pwc, a_str, a_len, a_pmbs] h).1 .null))).truthy = true → ((evalUnOp .not (defaultCEnv "is_valid_wide_char" [(evalUnOp .deref a_pwc)] (defaultCEnv "mbrtowc" [a_pwc, a_str, a_len, a_pmbs] h).2).1)).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_mbrtowc_L189_fn [a_pwc, a_str, a_len, a_pmbs] h = (defaultCEnv "mbrtowc" [a_pwc, a_str, a_len, a_pmbs] h).1)) ∧
    (((evalBinOp .and (evalBinOp .and (evalBinOp .ne (defaultCEnv "mbrtowc" [a_pwc, a_str, a_len, a_pmbs] h).1 (.int 0)) (evalBinOp .ne (defaultCEnv "mbrtowc" [a_pwc, a_str, a_len, a_pmbs] h).1 .null)) (evalBinOp .ne (defaultCEnv "mbrtowc" [a_pwc, a_str, a_len, a_pmbs] h).1 .null))).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_mbrtowc_L189_fn [a_pwc, a_str, a_len, a_pmbs] h = (defaultCEnv "mbrtowc" [a_pwc, a_str, a_len, a_pmbs] h).1))

theorem c_Python_fileutils_c__Py_mbrtowc_L189_thm : c_Python_fileutils_c__Py_mbrtowc_L189_spec := by unfold c_Python_fileutils_c__Py_mbrtowc_L189_spec c_Python_fileutils_c__Py_mbrtowc_L189_fn; c_wp

/-- Mirror of `Python/fileutils.c:685-699` (`Py_DecodeLocale`). -/
def c_Python_fileutils_c_Py_DecodeLocale_L685_fn : CFunc :=
  { name := "Py_DecodeLocale"
    pyFile := "Python/fileutils.c"
    lineStart := 685
    lineEnd := 699
    params := ["arg", "wlen"]
    body := (.seq (.callAssign "res" "_Py_DecodeLocaleEx" [(.var "arg"), (.unop .addr (.var "wstr")), (.var "wlen"), (.int 0), (.int 0), (.var "_Py_ERROR_SURROGATEESCAPE")]) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .ne (.var "wlen") (.int 0)) (.exprStmt (.var "res")) .nop) (.ret (.int 0)))) .nop) (.ret (.var "wstr")))) }

def c_Python_fileutils_c_Py_DecodeLocale_L685_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal) (a_wlen : CVal),
    (((evalBinOp .ne (defaultCEnv "_Py_DecodeLocaleEx" [a_arg, (evalUnOp .addr .null), a_wlen, (.int 0), (.int 0), .null] h).1 (.int 0))).truthy = true → ((evalBinOp .ne a_wlen (.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c_Py_DecodeLocale_L685_fn [a_arg, a_wlen] h = (.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "_Py_DecodeLocaleEx" [a_arg, (evalUnOp .addr .null), a_wlen, (.int 0), (.int 0), .null] h).1 (.int 0))).truthy = true → ((evalBinOp .ne a_wlen (.int 0))).truthy = false → (callCFuncRet c_Python_fileutils_c_Py_DecodeLocale_L685_fn [a_arg, a_wlen] h = (.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "_Py_DecodeLocaleEx" [a_arg, (evalUnOp .addr .null), a_wlen, (.int 0), (.int 0), .null] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_fileutils_c_Py_DecodeLocale_L685_fn [a_arg, a_wlen] h = .null))

theorem c_Python_fileutils_c_Py_DecodeLocale_L685_thm : c_Python_fileutils_c_Py_DecodeLocale_L685_spec := by unfold c_Python_fileutils_c_Py_DecodeLocale_L685_spec c_Python_fileutils_c_Py_DecodeLocale_L685_fn; c_wp

/-- Mirror of `Python/fileutils.c:858-872` (`encode_locale`). -/
def c_Python_fileutils_c_encode_locale_L858_fn : CFunc :=
  { name := "encode_locale"
    pyFile := "Python/fileutils.c"
    lineStart := 858
    lineEnd := 872
    params := ["text", "error_pos", "raw_malloc", "current_locale"]
    body := (.seq (.callAssign "res" "encode_locale_ex" [(.var "text"), (.unop .addr (.var "str")), (.var "error_pos"), (.int 0), (.var "raw_malloc"), (.var "current_locale"), (.var "_Py_ERROR_SURROGATEESCAPE")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "res") (.unop .neg (.int 2))) (.var "error_pos")) (.exprStmt (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.ret (.var "str"))))) }

def c_Python_fileutils_c_encode_locale_L858_spec : Prop :=
  ∀ (h : CHeap) (a_text : CVal) (a_error_pos : CVal) (a_raw_malloc : CVal) (a_current_locale : CVal),
    (((evalBinOp .and (evalBinOp .ne (defaultCEnv "encode_locale_ex" [a_text, (evalUnOp .addr .null), a_error_pos, (.int 0), a_raw_malloc, a_current_locale, .null] h).1 (evalUnOp .neg (.int 2))) a_error_pos)).truthy = true → ((evalBinOp .ne (defaultCEnv "encode_locale_ex" [a_text, (evalUnOp .addr .null), a_error_pos, (.int 0), a_raw_malloc, a_current_locale, .null] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c_encode_locale_L858_fn [a_text, a_error_pos, a_raw_malloc, a_current_locale] h = (.int 0))) ∧
    (((evalBinOp .and (evalBinOp .ne (defaultCEnv "encode_locale_ex" [a_text, (evalUnOp .addr .null), a_error_pos, (.int 0), a_raw_malloc, a_current_locale, .null] h).1 (evalUnOp .neg (.int 2))) a_error_pos)).truthy = true → ((evalBinOp .ne (defaultCEnv "encode_locale_ex" [a_text, (evalUnOp .addr .null), a_error_pos, (.int 0), a_raw_malloc, a_current_locale, .null] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_fileutils_c_encode_locale_L858_fn [a_text, a_error_pos, a_raw_malloc, a_current_locale] h = .null)) ∧
    (((evalBinOp .and (evalBinOp .ne (defaultCEnv "encode_locale_ex" [a_text, (evalUnOp .addr .null), a_error_pos, (.int 0), a_raw_malloc, a_current_locale, .null] h).1 (evalUnOp .neg (.int 2))) a_error_pos)).truthy = false → ((evalBinOp .ne (defaultCEnv "encode_locale_ex" [a_text, (evalUnOp .addr .null), a_error_pos, (.int 0), a_raw_malloc, a_current_locale, .null] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c_encode_locale_L858_fn [a_text, a_error_pos, a_raw_malloc, a_current_locale] h = (.int 0))) ∧
    (((evalBinOp .and (evalBinOp .ne (defaultCEnv "encode_locale_ex" [a_text, (evalUnOp .addr .null), a_error_pos, (.int 0), a_raw_malloc, a_current_locale, .null] h).1 (evalUnOp .neg (.int 2))) a_error_pos)).truthy = false → ((evalBinOp .ne (defaultCEnv "encode_locale_ex" [a_text, (evalUnOp .addr .null), a_error_pos, (.int 0), a_raw_malloc, a_current_locale, .null] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_fileutils_c_encode_locale_L858_fn [a_text, a_error_pos, a_raw_malloc, a_current_locale] h = .null))

theorem c_Python_fileutils_c_encode_locale_L858_thm : c_Python_fileutils_c_encode_locale_L858_spec := by unfold c_Python_fileutils_c_encode_locale_L858_spec c_Python_fileutils_c_encode_locale_L858_fn; c_wp

/-- Mirror of `Python/fileutils.c:887-890` (`Py_EncodeLocale`). -/
def c_Python_fileutils_c_Py_EncodeLocale_L887_fn : CFunc :=
  { name := "Py_EncodeLocale"
    pyFile := "Python/fileutils.c"
    lineStart := 887
    lineEnd := 890
    params := ["text", "error_pos"]
    body := (.ret (.call "encode_locale" [(.var "text"), (.var "error_pos"), (.int 0), (.int 0)])) }

def c_Python_fileutils_c_Py_EncodeLocale_L887_spec : Prop :=
  ∀ (h : CHeap) (a_text : CVal) (a_error_pos : CVal),
    callCFuncRet c_Python_fileutils_c_Py_EncodeLocale_L887_fn [a_text, a_error_pos] h = (defaultCEnv "encode_locale" [a_text, a_error_pos, (.int 0), (.int 0)] h).1

theorem c_Python_fileutils_c_Py_EncodeLocale_L887_thm : c_Python_fileutils_c_Py_EncodeLocale_L887_spec := by unfold c_Python_fileutils_c_Py_EncodeLocale_L887_spec c_Python_fileutils_c_Py_EncodeLocale_L887_fn; c_wp

/-- Mirror of `Python/fileutils.c:896-899` (`_Py_EncodeLocaleRaw`). -/
def c_Python_fileutils_c__Py_EncodeLocaleRaw_L896_fn : CFunc :=
  { name := "_Py_EncodeLocaleRaw"
    pyFile := "Python/fileutils.c"
    lineStart := 896
    lineEnd := 899
    params := ["text", "error_pos"]
    body := (.ret (.call "encode_locale" [(.var "text"), (.var "error_pos"), (.int 1), (.int 0)])) }

def c_Python_fileutils_c__Py_EncodeLocaleRaw_L896_spec : Prop :=
  ∀ (h : CHeap) (a_text : CVal) (a_error_pos : CVal),
    callCFuncRet c_Python_fileutils_c__Py_EncodeLocaleRaw_L896_fn [a_text, a_error_pos] h = (defaultCEnv "encode_locale" [a_text, a_error_pos, (.int 1), (.int 0)] h).1

theorem c_Python_fileutils_c__Py_EncodeLocaleRaw_L896_thm : c_Python_fileutils_c__Py_EncodeLocaleRaw_L896_spec := by unfold c_Python_fileutils_c__Py_EncodeLocaleRaw_L896_spec c_Python_fileutils_c__Py_EncodeLocaleRaw_L896_fn; c_wp

/-- Mirror of `Python/fileutils.c:903-909` (`_Py_EncodeLocaleEx`). -/
def c_Python_fileutils_c__Py_EncodeLocaleEx_L903_fn : CFunc :=
  { name := "_Py_EncodeLocaleEx"
    pyFile := "Python/fileutils.c"
    lineStart := 903
    lineEnd := 909
    params := ["text", "str", "error_pos", "reason", "current_locale", "errors"]
    body := (.ret (.call "encode_locale_ex" [(.var "text"), (.var "str"), (.var "error_pos"), (.var "reason"), (.int 1), (.var "current_locale"), (.var "errors")])) }

def c_Python_fileutils_c__Py_EncodeLocaleEx_L903_spec : Prop :=
  ∀ (h : CHeap) (a_text : CVal) (a_str : CVal) (a_error_pos : CVal) (a_reason : CVal) (a_current_locale : CVal) (a_errors : CVal),
    callCFuncRet c_Python_fileutils_c__Py_EncodeLocaleEx_L903_fn [a_text, a_str, a_error_pos, a_reason, a_current_locale, a_errors] h = (defaultCEnv "encode_locale_ex" [a_text, a_str, a_error_pos, a_reason, (.int 1), a_current_locale, a_errors] h).1

theorem c_Python_fileutils_c__Py_EncodeLocaleEx_L903_thm : c_Python_fileutils_c__Py_EncodeLocaleEx_L903_spec := by unfold c_Python_fileutils_c__Py_EncodeLocaleEx_L903_spec c_Python_fileutils_c__Py_EncodeLocaleEx_L903_fn; c_wp

/-- Mirror of `Python/specialize.c:1504-1514` (`function_get_version`). -/
def c_Python_specialize_c_function_get_version_L1504_fn : CFunc :=
  { name := "function_get_version"
    pyFile := "Python/specialize.c"
    lineStart := 1504
    lineEnd := 1514
    params := ["o", "opcode"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "o"), (.unop .addr (.var "PyFunction_Type"))])])) (.seq (.assignLocal "func" (.var "o")) (.seq (.callAssign "version" "_PyFunction_GetVersionForCurrentState" [(.var "func")]) (.seq (.ifElse (.unop .not (.call "_PyFunction_IsVersionValid" [(.var "version")])) (.ret (.int 0)) .nop) (.ret (.var "version")))))) }

def c_Python_specialize_c_function_get_version_L1504_spec : Prop :=
  ∀ (h : CHeap) (o_o : Nat) (a_opcode : CVal),
    (((evalUnOp .not (defaultCEnv "_PyFunction_IsVersionValid" [(defaultCEnv "_PyFunction_GetVersionForCurrentState" [(.ptr o_o)] h).1] (defaultCEnv "_PyFunction_GetVersionForCurrentState" [(.ptr o_o)] h).2).1)).truthy = true → (callCFuncRet c_Python_specialize_c_function_get_version_L1504_fn [(.ptr o_o), a_opcode] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyFunction_IsVersionValid" [(defaultCEnv "_PyFunction_GetVersionForCurrentState" [(.ptr o_o)] h).1] (defaultCEnv "_PyFunction_GetVersionForCurrentState" [(.ptr o_o)] h).2).1)).truthy = false → (callCFuncRet c_Python_specialize_c_function_get_version_L1504_fn [(.ptr o_o), a_opcode] h = (defaultCEnv "_PyFunction_GetVersionForCurrentState" [(.ptr o_o)] h).1))

theorem c_Python_specialize_c_function_get_version_L1504_thm : c_Python_specialize_c_function_get_version_L1504_spec := by unfold c_Python_specialize_c_function_get_version_L1504_spec c_Python_specialize_c_function_get_version_L1504_fn; c_wp

/-- Mirror of `Python/specialize.c:2137-2141` (`is_compactlong`). -/
def c_Python_specialize_c_is_compactlong_L2137_fn : CFunc :=
  { name := "is_compactlong"
    pyFile := "Python/specialize.c"
    lineStart := 2137
    lineEnd := 2141
    params := ["v"]
    body := (.ret (.binop .and (.call "__cwp_Py_IS_TYPE" [(.var "v"), (.unop .addr (.var "PyLong_Type"))]) (.call "_PyLong_IsCompact" [(.var "v")]))) }

def c_Python_specialize_c_is_compactlong_L2137_spec : Prop :=
  ∀ (h : CHeap) (o_v : Nat),
    callCFuncRet c_Python_specialize_c_is_compactlong_L2137_fn [(.ptr o_v)] h = (evalBinOp .and (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_v), (evalUnOp .addr .null)] h).1 (defaultCEnv "_PyLong_IsCompact" [(.ptr o_v)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_v), (evalUnOp .addr .null)] h).2).1)

theorem c_Python_specialize_c_is_compactlong_L2137_thm : c_Python_specialize_c_is_compactlong_L2137_spec := by unfold c_Python_specialize_c_is_compactlong_L2137_spec c_Python_specialize_c_is_compactlong_L2137_fn; c_wp

/-- Mirror of `Python/specialize.c:2147-2155` (`seq_int_multiply`). -/
def c_Python_specialize_c_seq_int_multiply_L2147_fn : CFunc :=
  { name := "seq_int_multiply"
    pyFile := "Python/specialize.c"
    lineStart := 2147
    lineEnd := 2155
    params := ["seq", "n", "repeat"]
    body := (.seq (.callAssign "count" "PyLong_AsSsize_t" [(.var "n")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "count") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.call "repeat" [(.var "seq"), (.var "count")])))) }

def c_Python_specialize_c_seq_int_multiply_L2147_spec : Prop :=
  ∀ (h : CHeap) (a_seq : CVal) (a_n : CVal) (a_repeat : CVal),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsSsize_t" [a_n] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsSsize_t" [a_n] h).2).1)).truthy = true → (callCFuncRet c_Python_specialize_c_seq_int_multiply_L2147_fn [a_seq, a_n, a_repeat] h = (.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsSsize_t" [a_n] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsSsize_t" [a_n] h).2).1)).truthy = false → (callCFuncRet c_Python_specialize_c_seq_int_multiply_L2147_fn [a_seq, a_n, a_repeat] h = (defaultCEnv "repeat" [a_seq, (defaultCEnv "PyLong_AsSsize_t" [a_n] h).1] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsSsize_t" [a_n] h).2).2).1))

theorem c_Python_specialize_c_seq_int_multiply_L2147_thm : c_Python_specialize_c_seq_int_multiply_L2147_spec := by unfold c_Python_specialize_c_seq_int_multiply_L2147_spec c_Python_specialize_c_seq_int_multiply_L2147_fn; c_wp

/-- Mirror of `Python/specialize.c:2158-2161` (`str_int_multiply`). -/
def c_Python_specialize_c_str_int_multiply_L2158_fn : CFunc :=
  { name := "str_int_multiply"
    pyFile := "Python/specialize.c"
    lineStart := 2158
    lineEnd := 2161
    params := ["lhs", "rhs"]
    body := (.ret (.call "seq_int_multiply" [(.var "lhs"), (.var "rhs"), (.field (.field (.var "PyUnicode_Type") "tp_as_sequence") "sq_repeat")])) }

def c_Python_specialize_c_str_int_multiply_L2158_spec : Prop :=
  ∀ (h : CHeap) (a_lhs : CVal) (a_rhs : CVal),
    callCFuncRet c_Python_specialize_c_str_int_multiply_L2158_fn [a_lhs, a_rhs] h = (defaultCEnv "seq_int_multiply" [a_lhs, a_rhs, (match (match .null with | CVal.ptr o => h.fields o "tp_as_sequence" | v => CVal.opaque "field:tp_as_sequence" [v]) with | CVal.ptr o => h.fields o "sq_repeat" | v => CVal.opaque "field:sq_repeat" [v])] h).1

theorem c_Python_specialize_c_str_int_multiply_L2158_thm : c_Python_specialize_c_str_int_multiply_L2158_spec := by unfold c_Python_specialize_c_str_int_multiply_L2158_spec c_Python_specialize_c_str_int_multiply_L2158_fn; c_wp

/-- Mirror of `Python/specialize.c:2164-2167` (`int_str_multiply`). -/
def c_Python_specialize_c_int_str_multiply_L2164_fn : CFunc :=
  { name := "int_str_multiply"
    pyFile := "Python/specialize.c"
    lineStart := 2164
    lineEnd := 2167
    params := ["lhs", "rhs"]
    body := (.ret (.call "seq_int_multiply" [(.var "rhs"), (.var "lhs"), (.field (.field (.var "PyUnicode_Type") "tp_as_sequence") "sq_repeat")])) }

def c_Python_specialize_c_int_str_multiply_L2164_spec : Prop :=
  ∀ (h : CHeap) (a_lhs : CVal) (a_rhs : CVal),
    callCFuncRet c_Python_specialize_c_int_str_multiply_L2164_fn [a_lhs, a_rhs] h = (defaultCEnv "seq_int_multiply" [a_rhs, a_lhs, (match (match .null with | CVal.ptr o => h.fields o "tp_as_sequence" | v => CVal.opaque "field:tp_as_sequence" [v]) with | CVal.ptr o => h.fields o "sq_repeat" | v => CVal.opaque "field:sq_repeat" [v])] h).1

theorem c_Python_specialize_c_int_str_multiply_L2164_thm : c_Python_specialize_c_int_str_multiply_L2164_spec := by unfold c_Python_specialize_c_int_str_multiply_L2164_spec c_Python_specialize_c_int_str_multiply_L2164_fn; c_wp

/-- Mirror of `Python/specialize.c:2170-2173` (`bytes_int_multiply`). -/
def c_Python_specialize_c_bytes_int_multiply_L2170_fn : CFunc :=
  { name := "bytes_int_multiply"
    pyFile := "Python/specialize.c"
    lineStart := 2170
    lineEnd := 2173
    params := ["lhs", "rhs"]
    body := (.ret (.call "seq_int_multiply" [(.var "lhs"), (.var "rhs"), (.field (.field (.var "PyBytes_Type") "tp_as_sequence") "sq_repeat")])) }

def c_Python_specialize_c_bytes_int_multiply_L2170_spec : Prop :=
  ∀ (h : CHeap) (a_lhs : CVal) (a_rhs : CVal),
    callCFuncRet c_Python_specialize_c_bytes_int_multiply_L2170_fn [a_lhs, a_rhs] h = (defaultCEnv "seq_int_multiply" [a_lhs, a_rhs, (match (match .null with | CVal.ptr o => h.fields o "tp_as_sequence" | v => CVal.opaque "field:tp_as_sequence" [v]) with | CVal.ptr o => h.fields o "sq_repeat" | v => CVal.opaque "field:sq_repeat" [v])] h).1

theorem c_Python_specialize_c_bytes_int_multiply_L2170_thm : c_Python_specialize_c_bytes_int_multiply_L2170_spec := by unfold c_Python_specialize_c_bytes_int_multiply_L2170_spec c_Python_specialize_c_bytes_int_multiply_L2170_fn; c_wp

/-- Mirror of `Python/specialize.c:2176-2179` (`int_bytes_multiply`). -/
def c_Python_specialize_c_int_bytes_multiply_L2176_fn : CFunc :=
  { name := "int_bytes_multiply"
    pyFile := "Python/specialize.c"
    lineStart := 2176
    lineEnd := 2179
    params := ["lhs", "rhs"]
    body := (.ret (.call "seq_int_multiply" [(.var "rhs"), (.var "lhs"), (.field (.field (.var "PyBytes_Type") "tp_as_sequence") "sq_repeat")])) }

def c_Python_specialize_c_int_bytes_multiply_L2176_spec : Prop :=
  ∀ (h : CHeap) (a_lhs : CVal) (a_rhs : CVal),
    callCFuncRet c_Python_specialize_c_int_bytes_multiply_L2176_fn [a_lhs, a_rhs] h = (defaultCEnv "seq_int_multiply" [a_rhs, a_lhs, (match (match .null with | CVal.ptr o => h.fields o "tp_as_sequence" | v => CVal.opaque "field:tp_as_sequence" [v]) with | CVal.ptr o => h.fields o "sq_repeat" | v => CVal.opaque "field:sq_repeat" [v])] h).1

theorem c_Python_specialize_c_int_bytes_multiply_L2176_thm : c_Python_specialize_c_int_bytes_multiply_L2176_spec := by unfold c_Python_specialize_c_int_bytes_multiply_L2176_spec c_Python_specialize_c_int_bytes_multiply_L2176_fn; c_wp

/-- Mirror of `Python/specialize.c:2182-2185` (`tuple_int_multiply`). -/
def c_Python_specialize_c_tuple_int_multiply_L2182_fn : CFunc :=
  { name := "tuple_int_multiply"
    pyFile := "Python/specialize.c"
    lineStart := 2182
    lineEnd := 2185
    params := ["lhs", "rhs"]
    body := (.ret (.call "seq_int_multiply" [(.var "lhs"), (.var "rhs"), (.field (.field (.var "PyTuple_Type") "tp_as_sequence") "sq_repeat")])) }

def c_Python_specialize_c_tuple_int_multiply_L2182_spec : Prop :=
  ∀ (h : CHeap) (a_lhs : CVal) (a_rhs : CVal),
    callCFuncRet c_Python_specialize_c_tuple_int_multiply_L2182_fn [a_lhs, a_rhs] h = (defaultCEnv "seq_int_multiply" [a_lhs, a_rhs, (match (match .null with | CVal.ptr o => h.fields o "tp_as_sequence" | v => CVal.opaque "field:tp_as_sequence" [v]) with | CVal.ptr o => h.fields o "sq_repeat" | v => CVal.opaque "field:sq_repeat" [v])] h).1

theorem c_Python_specialize_c_tuple_int_multiply_L2182_thm : c_Python_specialize_c_tuple_int_multiply_L2182_spec := by unfold c_Python_specialize_c_tuple_int_multiply_L2182_spec c_Python_specialize_c_tuple_int_multiply_L2182_fn; c_wp

/-- Mirror of `Python/specialize.c:2188-2191` (`int_tuple_multiply`). -/
def c_Python_specialize_c_int_tuple_multiply_L2188_fn : CFunc :=
  { name := "int_tuple_multiply"
    pyFile := "Python/specialize.c"
    lineStart := 2188
    lineEnd := 2191
    params := ["lhs", "rhs"]
    body := (.ret (.call "seq_int_multiply" [(.var "rhs"), (.var "lhs"), (.field (.field (.var "PyTuple_Type") "tp_as_sequence") "sq_repeat")])) }

def c_Python_specialize_c_int_tuple_multiply_L2188_spec : Prop :=
  ∀ (h : CHeap) (a_lhs : CVal) (a_rhs : CVal),
    callCFuncRet c_Python_specialize_c_int_tuple_multiply_L2188_fn [a_lhs, a_rhs] h = (defaultCEnv "seq_int_multiply" [a_rhs, a_lhs, (match (match .null with | CVal.ptr o => h.fields o "tp_as_sequence" | v => CVal.opaque "field:tp_as_sequence" [v]) with | CVal.ptr o => h.fields o "sq_repeat" | v => CVal.opaque "field:sq_repeat" [v])] h).1

theorem c_Python_specialize_c_int_tuple_multiply_L2188_thm : c_Python_specialize_c_int_tuple_multiply_L2188_spec := by unfold c_Python_specialize_c_int_tuple_multiply_L2188_spec c_Python_specialize_c_int_tuple_multiply_L2188_fn; c_wp

/-- Mirror of `Python/specialize.c:2194-2197` (`compactlongs_guard`). -/
def c_Python_specialize_c_compactlongs_guard_L2194_fn : CFunc :=
  { name := "compactlongs_guard"
    pyFile := "Python/specialize.c"
    lineStart := 2194
    lineEnd := 2197
    params := ["lhs", "rhs"]
    body := (.ret (.binop .and (.call "is_compactlong" [(.var "lhs")]) (.call "is_compactlong" [(.var "rhs")]))) }

def c_Python_specialize_c_compactlongs_guard_L2194_spec : Prop :=
  ∀ (h : CHeap) (a_lhs : CVal) (a_rhs : CVal),
    callCFuncRet c_Python_specialize_c_compactlongs_guard_L2194_fn [a_lhs, a_rhs] h = (evalBinOp .and (defaultCEnv "is_compactlong" [a_lhs] h).1 (defaultCEnv "is_compactlong" [a_rhs] (defaultCEnv "is_compactlong" [a_lhs] h).2).1)

theorem c_Python_specialize_c_compactlongs_guard_L2194_thm : c_Python_specialize_c_compactlongs_guard_L2194_spec := by unfold c_Python_specialize_c_compactlongs_guard_L2194_spec c_Python_specialize_c_compactlongs_guard_L2194_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-fileutils-c-Py-isabs-L2181"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_isabs"]
    statement := "_Py_isabs satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:2181-2201"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_isabs_L2181_spec
    thm := some ``c_Python_fileutils_c__Py_isabs_L2181_thm },
  { id := "c-wp-Python-fileutils-c-Py-add-relfile-L2495"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_add_relfile"]
    statement := "_Py_add_relfile satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:2495-2500"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_add_relfile_L2495_spec
    thm := some ``c_Python_fileutils_c__Py_add_relfile_L2495_thm },
  { id := "c-wp-Python-fileutils-c-Py-normpath-L2641"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_normpath"]
    statement := "_Py_normpath satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:2641-2645"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_normpath_L2641_spec
    thm := some ``c_Python_fileutils_c__Py_normpath_L2641_thm },
  { id := "c-wp-Python-fileutils-c-Py-wgetcwd-L2654"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_wgetcwd"]
    statement := "_Py_wgetcwd satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/fileutils.c:2654-2678"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_wgetcwd_L2654_spec
    thm := some ``c_Python_fileutils_c__Py_wgetcwd_L2654_thm },
  { id := "c-wp-Python-fileutils-c-Py-dup-L2686"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_dup"]
    statement := "_Py_dup satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/fileutils.c:2686-2749"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_dup_L2686_spec
    thm := some ``c_Python_fileutils_c__Py_dup_L2686_thm },
  { id := "c-wp-Python-fileutils-c-Py-get-blocking-L2756"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_get_blocking"]
    statement := "_Py_get_blocking satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/fileutils.c:2756-2768"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_get_blocking_L2756_spec
    thm := some ``c_Python_fileutils_c__Py_get_blocking_L2756_thm },
  { id := "c-wp-Python-fileutils-c-Py-set-blocking-L2777"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_set_blocking"]
    statement := "_Py_set_blocking satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/fileutils.c:2777-2810"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_set_blocking_L2777_spec
    thm := some ``c_Python_fileutils_c__Py_set_blocking_L2777_thm },
  { id := "c-wp-Python-fileutils-c-Py-GetTicksPerSecond-L3108"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_GetTicksPerSecond"]
    statement := "_Py_GetTicksPerSecond satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/fileutils.c:3108-3124"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_GetTicksPerSecond_L3108_spec
    thm := some ``c_Python_fileutils_c__Py_GetTicksPerSecond_L3108_thm },
  { id := "c-wp-Python-fileutils-c-Py-IsValidFD-L3131"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_IsValidFD"]
    statement := "_Py_IsValidFD satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/fileutils.c:3131-3174"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_IsValidFD_L3131_spec
    thm := some ``c_Python_fileutils_c__Py_IsValidFD_L3131_thm },
  { id := "c-wp-Python-fileutils-c-Py-strerror-L3183"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_strerror"]
    statement := "_Py_strerror satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:3183-3268"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_strerror_L3183_spec
    thm := some ``c_Python_fileutils_c__Py_strerror_L3183_thm },
  { id := "c-wp-Python-specialize-c-set-counter-L347"
    pyFile := "Python/specialize.c"
    pyFns := ["set_counter"]
    statement := "set_counter satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/specialize.c:347-351"
    status := .proven
    prop := ``c_Python_specialize_c_set_counter_L347_spec
    thm := some ``c_Python_specialize_c_set_counter_L347_thm },
  { id := "c-wp-Python-specialize-c-load-counter-L354"
    pyFile := "Python/specialize.c"
    pyFns := ["load_counter"]
    statement := "load_counter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/specialize.c:354-360"
    status := .proven
    prop := ``c_Python_specialize_c_load_counter_L354_spec
    thm := some ``c_Python_specialize_c_load_counter_L354_thm },
  { id := "c-wp-Python-specialize-c-specialize-module-load-attr-L449"
    pyFile := "Python/specialize.c"
    pyFns := ["specialize_module_load_attr"]
    statement := "specialize_module_load_attr satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/specialize.c:449-464"
    status := .proven
    prop := ``c_Python_specialize_c_specialize_module_load_attr_L449_spec
    thm := some ``c_Python_specialize_c_specialize_module_load_attr_L449_thm },
  { id := "c-wp-Python-specialize-c-Py-Specialize-LoadSuperAttr-L469"
    pyFile := "Python/specialize.c"
    pyFns := ["_Py_Specialize_LoadSuperAttr"]
    statement := "_Py_Specialize_LoadSuperAttr satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/specialize.c:469-488"
    status := .proven
    prop := ``c_Python_specialize_c__Py_Specialize_LoadSuperAttr_L469_spec
    thm := some ``c_Python_specialize_c__Py_Specialize_LoadSuperAttr_L469_thm },
  { id := "c-wp-Python-specialize-c-descriptor-is-class-L551"
    pyFile := "Python/specialize.c"
    pyFns := ["descriptor_is_class"]
    statement := "descriptor_is_class satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/specialize.c:551-555"
    status := .proven
    prop := ``c_Python_specialize_c_descriptor_is_class_L551_spec
    thm := some ``c_Python_specialize_c_descriptor_is_class_L551_thm },
  { id := "c-wp-Python-specialize-c-analyze-descriptor-store-L618"
    pyFile := "Python/specialize.c"
    pyFns := ["analyze_descriptor_store"]
    statement := "analyze_descriptor_store satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/specialize.c:618-630"
    status := .proven
    prop := ``c_Python_specialize_c_analyze_descriptor_store_L618_spec
    thm := some ``c_Python_specialize_c_analyze_descriptor_store_L618_thm },
  { id := "c-wp-Python-specialize-c-Py-Specialize-LoadGlobal-L1454"
    pyFile := "Python/specialize.c"
    pyFns := ["_Py_Specialize_LoadGlobal"]
    statement := "_Py_Specialize_LoadGlobal satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/specialize.c:1454-1469"
    status := .proven
    prop := ``c_Python_specialize_c__Py_Specialize_LoadGlobal_L1454_spec
    thm := some ``c_Python_specialize_c__Py_Specialize_LoadGlobal_L1454_thm },
  { id := "c-wp-Python-specialize-c-function-kind-L1472"
    pyFile := "Python/specialize.c"
    pyFns := ["function_kind"]
    statement := "function_kind satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/specialize.c:1472-1481"
    status := .proven
    prop := ``c_Python_specialize_c_function_kind_L1472_spec
    thm := some ``c_Python_specialize_c_function_kind_L1472_thm },
  { id := "c-wp-Python-fileutils-c-is-valid-wide-char-L146"
    pyFile := "Python/fileutils.c"
    pyFns := ["is_valid_wide_char"]
    statement := "is_valid_wide_char satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/fileutils.c:146-168"
    status := .proven
    prop := ``c_Python_fileutils_c_is_valid_wide_char_L146_spec
    thm := some ``c_Python_fileutils_c_is_valid_wide_char_L146_thm },
  { id := "c-wp-Python-fileutils-c-Py-mbrtowc-L189"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_mbrtowc"]
    statement := "_Py_mbrtowc satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/fileutils.c:189-199"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_mbrtowc_L189_spec
    thm := some ``c_Python_fileutils_c__Py_mbrtowc_L189_thm },
  { id := "c-wp-Python-fileutils-c-Py-DecodeLocale-L685"
    pyFile := "Python/fileutils.c"
    pyFns := ["Py_DecodeLocale"]
    statement := "Py_DecodeLocale satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/fileutils.c:685-699"
    status := .proven
    prop := ``c_Python_fileutils_c_Py_DecodeLocale_L685_spec
    thm := some ``c_Python_fileutils_c_Py_DecodeLocale_L685_thm },
  { id := "c-wp-Python-fileutils-c-encode-locale-L858"
    pyFile := "Python/fileutils.c"
    pyFns := ["encode_locale"]
    statement := "encode_locale satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/fileutils.c:858-872"
    status := .proven
    prop := ``c_Python_fileutils_c_encode_locale_L858_spec
    thm := some ``c_Python_fileutils_c_encode_locale_L858_thm },
  { id := "c-wp-Python-fileutils-c-Py-EncodeLocale-L887"
    pyFile := "Python/fileutils.c"
    pyFns := ["Py_EncodeLocale"]
    statement := "Py_EncodeLocale satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:887-890"
    status := .proven
    prop := ``c_Python_fileutils_c_Py_EncodeLocale_L887_spec
    thm := some ``c_Python_fileutils_c_Py_EncodeLocale_L887_thm },
  { id := "c-wp-Python-fileutils-c-Py-EncodeLocaleRaw-L896"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_EncodeLocaleRaw"]
    statement := "_Py_EncodeLocaleRaw satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:896-899"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_EncodeLocaleRaw_L896_spec
    thm := some ``c_Python_fileutils_c__Py_EncodeLocaleRaw_L896_thm },
  { id := "c-wp-Python-fileutils-c-Py-EncodeLocaleEx-L903"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_EncodeLocaleEx"]
    statement := "_Py_EncodeLocaleEx satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:903-909"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_EncodeLocaleEx_L903_spec
    thm := some ``c_Python_fileutils_c__Py_EncodeLocaleEx_L903_thm },
  { id := "c-wp-Python-specialize-c-function-get-version-L1504"
    pyFile := "Python/specialize.c"
    pyFns := ["function_get_version"]
    statement := "function_get_version satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/specialize.c:1504-1514"
    status := .proven
    prop := ``c_Python_specialize_c_function_get_version_L1504_spec
    thm := some ``c_Python_specialize_c_function_get_version_L1504_thm },
  { id := "c-wp-Python-specialize-c-is-compactlong-L2137"
    pyFile := "Python/specialize.c"
    pyFns := ["is_compactlong"]
    statement := "is_compactlong satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/specialize.c:2137-2141"
    status := .proven
    prop := ``c_Python_specialize_c_is_compactlong_L2137_spec
    thm := some ``c_Python_specialize_c_is_compactlong_L2137_thm },
  { id := "c-wp-Python-specialize-c-seq-int-multiply-L2147"
    pyFile := "Python/specialize.c"
    pyFns := ["seq_int_multiply"]
    statement := "seq_int_multiply satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/specialize.c:2147-2155"
    status := .proven
    prop := ``c_Python_specialize_c_seq_int_multiply_L2147_spec
    thm := some ``c_Python_specialize_c_seq_int_multiply_L2147_thm },
  { id := "c-wp-Python-specialize-c-str-int-multiply-L2158"
    pyFile := "Python/specialize.c"
    pyFns := ["str_int_multiply"]
    statement := "str_int_multiply satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/specialize.c:2158-2161"
    status := .proven
    prop := ``c_Python_specialize_c_str_int_multiply_L2158_spec
    thm := some ``c_Python_specialize_c_str_int_multiply_L2158_thm },
  { id := "c-wp-Python-specialize-c-int-str-multiply-L2164"
    pyFile := "Python/specialize.c"
    pyFns := ["int_str_multiply"]
    statement := "int_str_multiply satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/specialize.c:2164-2167"
    status := .proven
    prop := ``c_Python_specialize_c_int_str_multiply_L2164_spec
    thm := some ``c_Python_specialize_c_int_str_multiply_L2164_thm },
  { id := "c-wp-Python-specialize-c-bytes-int-multiply-L2170"
    pyFile := "Python/specialize.c"
    pyFns := ["bytes_int_multiply"]
    statement := "bytes_int_multiply satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/specialize.c:2170-2173"
    status := .proven
    prop := ``c_Python_specialize_c_bytes_int_multiply_L2170_spec
    thm := some ``c_Python_specialize_c_bytes_int_multiply_L2170_thm },
  { id := "c-wp-Python-specialize-c-int-bytes-multiply-L2176"
    pyFile := "Python/specialize.c"
    pyFns := ["int_bytes_multiply"]
    statement := "int_bytes_multiply satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/specialize.c:2176-2179"
    status := .proven
    prop := ``c_Python_specialize_c_int_bytes_multiply_L2176_spec
    thm := some ``c_Python_specialize_c_int_bytes_multiply_L2176_thm },
  { id := "c-wp-Python-specialize-c-tuple-int-multiply-L2182"
    pyFile := "Python/specialize.c"
    pyFns := ["tuple_int_multiply"]
    statement := "tuple_int_multiply satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/specialize.c:2182-2185"
    status := .proven
    prop := ``c_Python_specialize_c_tuple_int_multiply_L2182_spec
    thm := some ``c_Python_specialize_c_tuple_int_multiply_L2182_thm },
  { id := "c-wp-Python-specialize-c-int-tuple-multiply-L2188"
    pyFile := "Python/specialize.c"
    pyFns := ["int_tuple_multiply"]
    statement := "int_tuple_multiply satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/specialize.c:2188-2191"
    status := .proven
    prop := ``c_Python_specialize_c_int_tuple_multiply_L2188_spec
    thm := some ``c_Python_specialize_c_int_tuple_multiply_L2188_thm },
  { id := "c-wp-Python-specialize-c-compactlongs-guard-L2194"
    pyFile := "Python/specialize.c"
    pyFns := ["compactlongs_guard"]
    statement := "compactlongs_guard satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/specialize.c:2194-2197"
    status := .proven
    prop := ``c_Python_specialize_c_compactlongs_guard_L2194_spec
    thm := some ``c_Python_specialize_c_compactlongs_guard_L2194_thm }
]

end PyLean.CWP.CWave10d
