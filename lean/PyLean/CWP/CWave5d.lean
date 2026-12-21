import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave5d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/fileobject.c:33-51` (`PyFile_FromFd`). -/
def c_Objects_fileobject_c_PyFile_FromFd_L33_fn : CFunc :=
  { name := "PyFile_FromFd"
    pyFile := "Objects/fileobject.c"
    lineStart := 33
    lineEnd := 51
    params := ["fd", "name", "mode", "buffering", "encoding", "errors", "newline", "closefd"]
    body := (.seq (.callAssign "open" "PyImport_ImportModuleAttrString" [(.str "_io"), (.str "open")]) (.seq (.ifElse (.binop .eq (.var "open") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "stream" "PyObject_CallFunction" [(.var "open"), (.str "isisssO"), (.var "fd"), (.var "mode"), (.var "buffering"), (.var "encoding"), (.var "errors")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "open")])) (.seq (.ifElse (.binop .eq (.var "stream") (.int 0)) (.ret (.int 0)) .nop) (.ret (.var "stream"))))))) }

def c_Objects_fileobject_c_PyFile_FromFd_L33_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal) (a_name : CVal) (a_mode : CVal) (a_buffering : CVal) (a_encoding : CVal) (a_errors : CVal) (a_newline : CVal) (a_closefd : CVal),
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "_io"), (.str "open")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_fileobject_c_PyFile_FromFd_L33_fn [a_fd, a_name, a_mode, a_buffering, a_encoding, a_errors, a_newline, a_closefd] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "_io"), (.str "open")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallFunction" [(defaultCEnv "PyImport_ImportModuleAttrString" [(.str "_io"), (.str "open")] h).1, (.str "isisssO"), a_fd, a_mode, a_buffering, a_encoding, a_errors] (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "_io"), (.str "open")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_fileobject_c_PyFile_FromFd_L33_fn [a_fd, a_name, a_mode, a_buffering, a_encoding, a_errors, a_newline, a_closefd] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "_io"), (.str "open")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallFunction" [(defaultCEnv "PyImport_ImportModuleAttrString" [(.str "_io"), (.str "open")] h).1, (.str "isisssO"), a_fd, a_mode, a_buffering, a_encoding, a_errors] (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "_io"), (.str "open")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_fileobject_c_PyFile_FromFd_L33_fn [a_fd, a_name, a_mode, a_buffering, a_encoding, a_errors, a_newline, a_closefd] h = (defaultCEnv "PyObject_CallFunction" [(defaultCEnv "PyImport_ImportModuleAttrString" [(.str "_io"), (.str "open")] h).1, (.str "isisssO"), a_fd, a_mode, a_buffering, a_encoding, a_errors] (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "_io"), (.str "open")] h).2).1))

theorem c_Objects_fileobject_c_PyFile_FromFd_L33_thm : c_Objects_fileobject_c_PyFile_FromFd_L33_spec := by unfold c_Objects_fileobject_c_PyFile_FromFd_L33_spec c_Objects_fileobject_c_PyFile_FromFd_L33_fn; c_wp

/-- Mirror of `Objects/fileobject.c:220-228` (`_PyLong_FileDescriptor_Converter`). -/
def c_Objects_fileobject_c__PyLong_FileDescriptor_Converter_L220_fn : CFunc :=
  { name := "_PyLong_FileDescriptor_Converter"
    pyFile := "Objects/fileobject.c"
    lineStart := 220
    lineEnd := 228
    params := ["o", "ptr"]
    body := (.seq (.callAssign "fd" "PyObject_AsFileDescriptor" [(.var "o")]) (.seq (.ifElse (.binop .eq (.var "fd") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.exprStmt (.var "fd")) (.ret (.int 1))))) }

def c_Objects_fileobject_c__PyLong_FileDescriptor_Converter_L220_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal) (a_ptr : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_AsFileDescriptor" [a_o] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_fileobject_c__PyLong_FileDescriptor_Converter_L220_fn [a_o, a_ptr] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_AsFileDescriptor" [a_o] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Objects_fileobject_c__PyLong_FileDescriptor_Converter_L220_fn [a_o, a_ptr] h = (.int 1)))

theorem c_Objects_fileobject_c__PyLong_FileDescriptor_Converter_L220_thm : c_Objects_fileobject_c__PyLong_FileDescriptor_Converter_L220_spec := by unfold c_Objects_fileobject_c__PyLong_FileDescriptor_Converter_L220_spec c_Objects_fileobject_c__PyLong_FileDescriptor_Converter_L220_fn; c_wp

/-- Mirror of `Objects/fileobject.c:274-277` (`Py_UniversalNewlineFgets`). -/
def c_Objects_fileobject_c_Py_UniversalNewlineFgets_L274_fn : CFunc :=
  { name := "Py_UniversalNewlineFgets"
    pyFile := "Objects/fileobject.c"
    lineStart := 274
    lineEnd := 277
    params := ["buf", "n", "stream", "fobj"]
    body := (.ret (.call "_Py_UniversalNewlineFgetsWithSize" [(.var "buf"), (.var "n"), (.var "stream"), (.var "fobj"), (.unop .addr (.var "size"))])) }

def c_Objects_fileobject_c_Py_UniversalNewlineFgets_L274_spec : Prop :=
  ∀ (h : CHeap) (a_buf : CVal) (a_n : CVal) (a_stream : CVal) (a_fobj : CVal),
    callCFuncRet c_Objects_fileobject_c_Py_UniversalNewlineFgets_L274_fn [a_buf, a_n, a_stream, a_fobj] h = (defaultCEnv "_Py_UniversalNewlineFgetsWithSize" [a_buf, a_n, a_stream, a_fobj, (evalUnOp .addr .null)] h).1

theorem c_Objects_fileobject_c_Py_UniversalNewlineFgets_L274_thm : c_Objects_fileobject_c_Py_UniversalNewlineFgets_L274_spec := by unfold c_Objects_fileobject_c_Py_UniversalNewlineFgets_L274_spec c_Objects_fileobject_c_Py_UniversalNewlineFgets_L274_fn; c_wp

/-- Mirror of `Objects/fileobject.c:290-305` (`PyFile_NewStdPrinter`). -/
def c_Objects_fileobject_c_PyFile_NewStdPrinter_L290_fn : CFunc :=
  { name := "PyFile_NewStdPrinter"
    pyFile := "Objects/fileobject.c"
    lineStart := 290
    lineEnd := 305
    params := ["fd"]
    body := (.seq (.ifElse (.binop .and (.binop .ne (.var "fd") (.call "fileno" [(.var "stdout")])) (.binop .ne (.var "fd") (.call "fileno" [(.var "stderr")]))) (.ret (.int 0)) .nop) (.seq (.callAssign "self" "_PyObject_New" [(.unop .addr (.var "PyStdPrinter_Type"))]) (.seq (.ifElse (.binop .ne (.var "self") (.int 0)) (.assignField (.var "self") "fd" (.var "fd")) .nop) (.ret (.var "self"))))) }

def c_Objects_fileobject_c_PyFile_NewStdPrinter_L290_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal),
    (((evalBinOp .and (evalBinOp .ne a_fd (defaultCEnv "fileno" [.null] h).1) (evalBinOp .ne a_fd (defaultCEnv "fileno" [.null] (defaultCEnv "fileno" [.null] h).2).1))).truthy = true → (callCFuncRet c_Objects_fileobject_c_PyFile_NewStdPrinter_L290_fn [a_fd] h = (.int 0))) ∧
    (((evalBinOp .and (evalBinOp .ne a_fd (defaultCEnv "fileno" [.null] h).1) (evalBinOp .ne a_fd (defaultCEnv "fileno" [.null] (defaultCEnv "fileno" [.null] h).2).1))).truthy = false → ((evalBinOp .ne (defaultCEnv "_PyObject_New" [(evalUnOp .addr .null)] (defaultCEnv "fileno" [.null] (defaultCEnv "fileno" [.null] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_fileobject_c_PyFile_NewStdPrinter_L290_fn [a_fd] h = (defaultCEnv "_PyObject_New" [(evalUnOp .addr .null)] (defaultCEnv "fileno" [.null] (defaultCEnv "fileno" [.null] h).2).2).1)) ∧
    (((evalBinOp .and (evalBinOp .ne a_fd (defaultCEnv "fileno" [.null] h).1) (evalBinOp .ne a_fd (defaultCEnv "fileno" [.null] (defaultCEnv "fileno" [.null] h).2).1))).truthy = false → ((evalBinOp .ne (defaultCEnv "_PyObject_New" [(evalUnOp .addr .null)] (defaultCEnv "fileno" [.null] (defaultCEnv "fileno" [.null] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_fileobject_c_PyFile_NewStdPrinter_L290_fn [a_fd] h = (defaultCEnv "_PyObject_New" [(evalUnOp .addr .null)] (defaultCEnv "fileno" [.null] (defaultCEnv "fileno" [.null] h).2).2).1))

theorem c_Objects_fileobject_c_PyFile_NewStdPrinter_L290_thm : c_Objects_fileobject_c_PyFile_NewStdPrinter_L290_spec := by unfold c_Objects_fileobject_c_PyFile_NewStdPrinter_L290_spec c_Objects_fileobject_c_PyFile_NewStdPrinter_L290_fn; c_wp

/-- Mirror of `Objects/fileobject.c:361-365` (`stdprinter_fileno`). -/
def c_Objects_fileobject_c_stdprinter_fileno_L361_fn : CFunc :=
  { name := "stdprinter_fileno"
    pyFile := "Objects/fileobject.c"
    lineStart := 361
    lineEnd := 365
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyLong_FromLong" [(.field (.var "self") "fd")]))) }

def c_Objects_fileobject_c_stdprinter_fileno_L361_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_fileobject_c_stdprinter_fileno_L361_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "PyLong_FromLong" [(h.fields o_op "fd")] h).1

theorem c_Objects_fileobject_c_stdprinter_fileno_L361_thm : c_Objects_fileobject_c_stdprinter_fileno_L361_spec := by unfold c_Objects_fileobject_c_stdprinter_fileno_L361_spec c_Objects_fileobject_c_stdprinter_fileno_L361_fn; c_wp

/-- Mirror of `Objects/fileobject.c:368-373` (`stdprinter_repr`). -/
def c_Objects_fileobject_c_stdprinter_repr_L368_fn : CFunc :=
  { name := "stdprinter_repr"
    pyFile := "Objects/fileobject.c"
    lineStart := 368
    lineEnd := 373
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyUnicode_FromFormat" [(.str "<stdprinter(fd=%d) object at %p>"), (.field (.var "self") "fd"), (.var "self")]))) }

def c_Objects_fileobject_c_stdprinter_repr_L368_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    callCFuncRet c_Objects_fileobject_c_stdprinter_repr_L368_fn [(.ptr o_op)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<stdprinter(fd=%d) object at %p>"), (h.fields o_op "fd"), (.ptr o_op)] h).1

theorem c_Objects_fileobject_c_stdprinter_repr_L368_thm : c_Objects_fileobject_c_stdprinter_repr_L368_spec := by unfold c_Objects_fileobject_c_stdprinter_repr_L368_spec c_Objects_fileobject_c_stdprinter_repr_L368_fn; c_wp

/-- Mirror of `Objects/fileobject.c:376-379` (`stdprinter_noop`). -/
def c_Objects_fileobject_c_stdprinter_noop_L376_fn : CFunc :=
  { name := "stdprinter_noop"
    pyFile := "Objects/fileobject.c"
    lineStart := 376
    lineEnd := 379
    params := ["self", "_unused_ignored"]
    body := (.ret (.unop .addr (.opaque "Py_None" []))) }

def c_Objects_fileobject_c_stdprinter_noop_L376_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_fileobject_c_stdprinter_noop_L376_fn [a_self, a__unused_ignored] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Objects_fileobject_c_stdprinter_noop_L376_thm : c_Objects_fileobject_c_stdprinter_noop_L376_spec := by unfold c_Objects_fileobject_c_stdprinter_noop_L376_spec c_Objects_fileobject_c_stdprinter_noop_L376_fn; c_wp

/-- Mirror of `Objects/fileobject.c:382-395` (`stdprinter_isatty`). -/
def c_Objects_fileobject_c_stdprinter_isatty_L382_fn : CFunc :=
  { name := "stdprinter_isatty"
    pyFile := "Objects/fileobject.c"
    lineStart := 382
    lineEnd := 395
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .lt (.field (.var "self") "fd") (.int 0)) (.ret (.unop .addr (.bool false))) .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "res" "isatty" [(.field (.var "self") "fd")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.ret (.call "PyBool_FromLong" [(.var "res")]))))) }

def c_Objects_fileobject_c_stdprinter_isatty_L382_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .lt (h.fields o_op "fd") (.int 0))).truthy = true → (callCFuncRet c_Objects_fileobject_c_stdprinter_isatty_L382_fn [(.ptr o_op), a__unused_ignored] h = (evalUnOp .addr (.bool false)))) ∧
    (((evalBinOp .lt (h.fields o_op "fd") (.int 0))).truthy = false → (callCFuncRet c_Objects_fileobject_c_stdprinter_isatty_L382_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "isatty" [((defaultCEnv "PyEval_SaveThread" [] h).2.fields o_op "fd")] (defaultCEnv "PyEval_SaveThread" [] h).2).1] (defaultCEnv "PyEval_RestoreThread" [(defaultCEnv "PyEval_SaveThread" [] h).1] (defaultCEnv "isatty" [((defaultCEnv "PyEval_SaveThread" [] h).2.fields o_op "fd")] (defaultCEnv "PyEval_SaveThread" [] h).2).2).2).1))

theorem c_Objects_fileobject_c_stdprinter_isatty_L382_thm : c_Objects_fileobject_c_stdprinter_isatty_L382_spec := by unfold c_Objects_fileobject_c_stdprinter_isatty_L382_spec c_Objects_fileobject_c_stdprinter_isatty_L382_fn; c_wp

/-- Mirror of `Objects/fileobject.c:407-410` (`get_closed`). -/
def c_Objects_fileobject_c_get_closed_L407_fn : CFunc :=
  { name := "get_closed"
    pyFile := "Objects/fileobject.c"
    lineStart := 407
    lineEnd := 410
    params := ["self", "_unused_closure"]
    body := (.ret (.unop .addr (.bool false))) }

def c_Objects_fileobject_c_get_closed_L407_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Objects_fileobject_c_get_closed_L407_fn [a_self, a__unused_closure] h = (evalUnOp .addr (.bool false))

theorem c_Objects_fileobject_c_get_closed_L407_thm : c_Objects_fileobject_c_get_closed_L407_spec := by unfold c_Objects_fileobject_c_get_closed_L407_spec c_Objects_fileobject_c_get_closed_L407_fn; c_wp

/-- Mirror of `Objects/fileobject.c:413-416` (`get_mode`). -/
def c_Objects_fileobject_c_get_mode_L413_fn : CFunc :=
  { name := "get_mode"
    pyFile := "Objects/fileobject.c"
    lineStart := 413
    lineEnd := 416
    params := ["self", "_unused_closure"]
    body := (.ret (.call "PyUnicode_FromString" [(.str "w")])) }

def c_Objects_fileobject_c_get_mode_L413_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Objects_fileobject_c_get_mode_L413_fn [a_self, a__unused_closure] h = (defaultCEnv "PyUnicode_FromString" [(.str "w")] h).1

theorem c_Objects_fileobject_c_get_mode_L413_thm : c_Objects_fileobject_c_get_mode_L413_spec := by unfold c_Objects_fileobject_c_get_mode_L413_spec c_Objects_fileobject_c_get_mode_L413_fn; c_wp

/-- Mirror of `Objects/fileobject.c:419-422` (`get_encoding`). -/
def c_Objects_fileobject_c_get_encoding_L419_fn : CFunc :=
  { name := "get_encoding"
    pyFile := "Objects/fileobject.c"
    lineStart := 419
    lineEnd := 422
    params := ["self", "_unused_closure"]
    body := (.ret (.unop .addr (.opaque "Py_None" []))) }

def c_Objects_fileobject_c_get_encoding_L419_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Objects_fileobject_c_get_encoding_L419_fn [a_self, a__unused_closure] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Objects_fileobject_c_get_encoding_L419_thm : c_Objects_fileobject_c_get_encoding_L419_spec := by unfold c_Objects_fileobject_c_get_encoding_L419_spec c_Objects_fileobject_c_get_encoding_L419_fn; c_wp

/-- Mirror of `Objects/fileobject.c:526-536` (`PyFile_OpenCode`). -/
def c_Objects_fileobject_c_PyFile_OpenCode_L526_fn : CFunc :=
  { name := "PyFile_OpenCode"
    pyFile := "Objects/fileobject.c"
    lineStart := 526
    lineEnd := 536
    params := ["utf8path"]
    body := (.seq (.callAssign "pathobj" "PyUnicode_FromString" [(.var "utf8path")]) (.seq (.ifElse (.unop .not (.var "pathobj")) (.ret (.int 0)) .nop) (.seq (.callAssign "f" "PyFile_OpenCodeObject" [(.var "pathobj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "pathobj")])) (.ret (.var "f")))))) }

def c_Objects_fileobject_c_PyFile_OpenCode_L526_spec : Prop :=
  ∀ (h : CHeap) (a_utf8path : CVal),
    (((evalUnOp .not (defaultCEnv "PyUnicode_FromString" [a_utf8path] h).1)).truthy = true → (callCFuncRet c_Objects_fileobject_c_PyFile_OpenCode_L526_fn [a_utf8path] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyUnicode_FromString" [a_utf8path] h).1)).truthy = false → (callCFuncRet c_Objects_fileobject_c_PyFile_OpenCode_L526_fn [a_utf8path] h = (defaultCEnv "PyFile_OpenCodeObject" [(defaultCEnv "PyUnicode_FromString" [a_utf8path] h).1] (defaultCEnv "PyUnicode_FromString" [a_utf8path] h).2).1))

theorem c_Objects_fileobject_c_PyFile_OpenCode_L526_thm : c_Objects_fileobject_c_PyFile_OpenCode_L526_spec := by unfold c_Objects_fileobject_c_PyFile_OpenCode_L526_spec c_Objects_fileobject_c_PyFile_OpenCode_L526_fn; c_wp

/-- Mirror of `Python/perf_trampoline.c:223-227` (`perf_trampoline_reset_state`). -/
def c_Python_perf_trampoline_c_perf_trampoline_reset_state_L223_fn : CFunc :=
  { name := "perf_trampoline_reset_state"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 223
    lineEnd := 227
    params := []
    body := (.seq (.exprStmt (.call "free_code_arenas" [])) (.exprStmt (.call "perf_trampoline_clear_code_watcher" []))) }

def c_Python_perf_trampoline_c_perf_trampoline_reset_state_L223_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_perf_trampoline_c_perf_trampoline_reset_state_L223_fn [] h).fields = ((defaultCEnv "perf_trampoline_clear_code_watcher" [] (defaultCEnv "free_code_arenas" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_perf_trampoline_c_perf_trampoline_reset_state_L223_fn [] h).exc = ((defaultCEnv "perf_trampoline_clear_code_watcher" [] (defaultCEnv "free_code_arenas" [] h).2).2).exc

theorem c_Python_perf_trampoline_c_perf_trampoline_reset_state_L223_thm : c_Python_perf_trampoline_c_perf_trampoline_reset_state_L223_spec := by unfold c_Python_perf_trampoline_c_perf_trampoline_reset_state_L223_spec c_Python_perf_trampoline_c_perf_trampoline_reset_state_L223_fn; c_wp

/-- Mirror of `Modules/gcmodule.c:461-467` (`gc_freeze_impl`). -/
def c_Modules_gcmodule_c_gc_freeze_impl_L461_fn : CFunc :=
  { name := "gc_freeze_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 461
    lineEnd := 467
    params := ["module"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyGC_Freeze" [(.var "interp")])) (.ret (.call "__cwp_Py_None" [])))) }

def c_Modules_gcmodule_c_gc_freeze_impl_L461_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_gcmodule_c_gc_freeze_impl_L461_fn [a_module] h = (.opaque "Py_None" [])

theorem c_Modules_gcmodule_c_gc_freeze_impl_L461_thm : c_Modules_gcmodule_c_gc_freeze_impl_L461_spec := by unfold c_Modules_gcmodule_c_gc_freeze_impl_L461_spec c_Modules_gcmodule_c_gc_freeze_impl_L461_fn; c_wp

/-- Mirror of `Modules/gcmodule.c:478-484` (`gc_unfreeze_impl`). -/
def c_Modules_gcmodule_c_gc_unfreeze_impl_L478_fn : CFunc :=
  { name := "gc_unfreeze_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 478
    lineEnd := 484
    params := ["module"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyGC_Unfreeze" [(.var "interp")])) (.ret (.call "__cwp_Py_None" [])))) }

def c_Modules_gcmodule_c_gc_unfreeze_impl_L478_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_gcmodule_c_gc_unfreeze_impl_L478_fn [a_module] h = (.opaque "Py_None" [])

theorem c_Modules_gcmodule_c_gc_unfreeze_impl_L478_thm : c_Modules_gcmodule_c_gc_unfreeze_impl_L478_spec := by unfold c_Modules_gcmodule_c_gc_unfreeze_impl_L478_spec c_Modules_gcmodule_c_gc_unfreeze_impl_L478_fn; c_wp

/-- Mirror of `Modules/gcmodule.c:493-498` (`gc_get_freeze_count_impl`). -/
def c_Modules_gcmodule_c_gc_get_freeze_count_impl_L493_fn : CFunc :=
  { name := "gc_get_freeze_count_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 493
    lineEnd := 498
    params := ["module"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ret (.call "_PyGC_GetFreezeCount" [(.var "interp")]))) }

def c_Modules_gcmodule_c_gc_get_freeze_count_impl_L493_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_gcmodule_c_gc_get_freeze_count_impl_L493_fn [a_module] h = (defaultCEnv "_PyGC_GetFreezeCount" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1

theorem c_Modules_gcmodule_c_gc_get_freeze_count_impl_L493_thm : c_Modules_gcmodule_c_gc_get_freeze_count_impl_L493_spec := by unfold c_Modules_gcmodule_c_gc_get_freeze_count_impl_L493_spec c_Modules_gcmodule_c_gc_get_freeze_count_impl_L493_fn; c_wp

/-- Mirror of `Modules/mathmodule.c:96-103` (`dl_fast_sum`). -/
def c_Modules_mathmodule_c_dl_fast_sum_L96_fn : CFunc :=
  { name := "dl_fast_sum"
    pyFile := "Modules/mathmodule.c"
    lineStart := 96
    lineEnd := 103
    params := ["a", "b"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.call "fabs" [(.var "a")]) (.call "fabs" [(.var "b")]))])) (.seq (.assignLocal "x" (.binop .add (.var "a") (.var "b"))) (.seq (.assignLocal "y" (.binop .add (.binop .sub (.var "a") (.var "x")) (.var "b"))) (.ret (.opaque "compound_lit" []))))) }

def c_Modules_mathmodule_c_dl_fast_sum_L96_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_b : CVal),
    callCFuncRet c_Modules_mathmodule_c_dl_fast_sum_L96_fn [a_a, a_b] h = (.opaque "compound_lit" [])

theorem c_Modules_mathmodule_c_dl_fast_sum_L96_thm : c_Modules_mathmodule_c_dl_fast_sum_L96_spec := by unfold c_Modules_mathmodule_c_dl_fast_sum_L96_spec c_Modules_mathmodule_c_dl_fast_sum_L96_fn; c_wp

/-- Mirror of `Modules/mathmodule.c:106-113` (`dl_sum`). -/
def c_Modules_mathmodule_c_dl_sum_L106_fn : CFunc :=
  { name := "dl_sum"
    pyFile := "Modules/mathmodule.c"
    lineStart := 106
    lineEnd := 113
    params := ["a", "b"]
    body := (.seq (.assignLocal "x" (.binop .add (.var "a") (.var "b"))) (.seq (.assignLocal "z" (.binop .sub (.var "x") (.var "a"))) (.seq (.assignLocal "y" (.binop .add (.binop .sub (.var "a") (.binop .sub (.var "x") (.var "z"))) (.binop .sub (.var "b") (.var "z")))) (.ret (.opaque "compound_lit" []))))) }

def c_Modules_mathmodule_c_dl_sum_L106_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_b : CVal),
    callCFuncRet c_Modules_mathmodule_c_dl_sum_L106_fn [a_a, a_b] h = (.opaque "compound_lit" [])

theorem c_Modules_mathmodule_c_dl_sum_L106_thm : c_Modules_mathmodule_c_dl_sum_L106_spec := by unfold c_Modules_mathmodule_c_dl_sum_L106_spec c_Modules_mathmodule_c_dl_sum_L106_fn; c_wp

/-- Mirror of `Modules/mathmodule.c:118-124` (`dl_mul`). -/
def c_Modules_mathmodule_c_dl_mul_L118_fn : CFunc :=
  { name := "dl_mul"
    pyFile := "Modules/mathmodule.c"
    lineStart := 118
    lineEnd := 124
    params := ["x", "y"]
    body := (.seq (.assignLocal "z" (.binop .mul (.var "x") (.var "y"))) (.seq (.callAssign "zz" "fma" [(.var "x"), (.var "y"), (.unop .neg (.var "z"))]) (.ret (.opaque "compound_lit" [])))) }

def c_Modules_mathmodule_c_dl_mul_L118_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal) (a_y : CVal),
    callCFuncRet c_Modules_mathmodule_c_dl_mul_L118_fn [a_x, a_y] h = (.opaque "compound_lit" [])

theorem c_Modules_mathmodule_c_dl_mul_L118_thm : c_Modules_mathmodule_c_dl_mul_L118_spec := by unfold c_Modules_mathmodule_c_dl_mul_L118_spec c_Modules_mathmodule_c_dl_mul_L118_fn; c_wp

/-- Mirror of `Modules/mathmodule.c:183-187` (`tl_to_d`). -/
def c_Modules_mathmodule_c_tl_to_d_L183_fn : CFunc :=
  { name := "tl_to_d"
    pyFile := "Modules/mathmodule.c"
    lineStart := 183
    lineEnd := 187
    params := ["total"]
    body := (.seq (.callAssign "last" "dl_sum" [(.field (.var "total") "lo"), (.field (.var "total") "hi")]) (.ret (.binop .add (.binop .add (.field (.var "total") "tiny") (.field (.var "last") "lo")) (.field (.var "last") "hi")))) }

def c_Modules_mathmodule_c_tl_to_d_L183_spec : Prop :=
  ∀ (h : CHeap) (o_total : Nat),
    (callCFuncHeap c_Modules_mathmodule_c_tl_to_d_L183_fn [(.ptr o_total)] h).fields = ((defaultCEnv "dl_sum" [(h.fields o_total "lo"), (h.fields o_total "hi")] h).2).fields ∧
    (callCFuncHeap c_Modules_mathmodule_c_tl_to_d_L183_fn [(.ptr o_total)] h).exc = ((defaultCEnv "dl_sum" [(h.fields o_total "lo"), (h.fields o_total "hi")] h).2).exc

theorem c_Modules_mathmodule_c_tl_to_d_L183_thm : c_Modules_mathmodule_c_tl_to_d_L183_spec := by unfold c_Modules_mathmodule_c_tl_to_d_L183_spec c_Modules_mathmodule_c_tl_to_d_L183_fn; c_wp

/-- Mirror of `Modules/mathmodule.c:1095-1099` (`math_fmax_impl`). -/
def c_Modules_mathmodule_c_math_fmax_impl_L1095_fn : CFunc :=
  { name := "math_fmax_impl"
    pyFile := "Modules/mathmodule.c"
    lineStart := 1095
    lineEnd := 1099
    params := ["module", "x", "y"]
    body := (.ret (.call "fmax" [(.var "x"), (.var "y")])) }

def c_Modules_mathmodule_c_math_fmax_impl_L1095_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_x : CVal) (a_y : CVal),
    callCFuncRet c_Modules_mathmodule_c_math_fmax_impl_L1095_fn [a_module, a_x, a_y] h = (defaultCEnv "fmax" [a_x, a_y] h).1

theorem c_Modules_mathmodule_c_math_fmax_impl_L1095_thm : c_Modules_mathmodule_c_math_fmax_impl_L1095_spec := by unfold c_Modules_mathmodule_c_math_fmax_impl_L1095_spec c_Modules_mathmodule_c_math_fmax_impl_L1095_fn; c_wp

/-- Mirror of `Modules/mathmodule.c:1112-1116` (`math_fmin_impl`). -/
def c_Modules_mathmodule_c_math_fmin_impl_L1112_fn : CFunc :=
  { name := "math_fmin_impl"
    pyFile := "Modules/mathmodule.c"
    lineStart := 1112
    lineEnd := 1116
    params := ["module", "x", "y"]
    body := (.ret (.call "fmin" [(.var "x"), (.var "y")])) }

def c_Modules_mathmodule_c_math_fmin_impl_L1112_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_x : CVal) (a_y : CVal),
    callCFuncRet c_Modules_mathmodule_c_math_fmin_impl_L1112_fn [a_module, a_x, a_y] h = (defaultCEnv "fmin" [a_x, a_y] h).1

theorem c_Modules_mathmodule_c_math_fmin_impl_L1112_thm : c_Modules_mathmodule_c_math_fmin_impl_L1112_spec := by unfold c_Modules_mathmodule_c_math_fmin_impl_L1112_spec c_Modules_mathmodule_c_math_fmin_impl_L1112_fn; c_wp

/-- Mirror of `Modules/mathmodule.c:2448-2452` (`math_degrees_impl`). -/
def c_Modules_mathmodule_c_math_degrees_impl_L2448_fn : CFunc :=
  { name := "math_degrees_impl"
    pyFile := "Modules/mathmodule.c"
    lineStart := 2448
    lineEnd := 2452
    params := ["module", "x"]
    body := (.ret (.call "PyFloat_FromDouble" [(.binop .mul (.var "x") (.var "radToDeg"))])) }

def c_Modules_mathmodule_c_math_degrees_impl_L2448_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_x : CVal),
    callCFuncRet c_Modules_mathmodule_c_math_degrees_impl_L2448_fn [a_module, a_x] h = (defaultCEnv "PyFloat_FromDouble" [(evalBinOp .mul a_x .null)] h).1

theorem c_Modules_mathmodule_c_math_degrees_impl_L2448_thm : c_Modules_mathmodule_c_math_degrees_impl_L2448_spec := by unfold c_Modules_mathmodule_c_math_degrees_impl_L2448_spec c_Modules_mathmodule_c_math_degrees_impl_L2448_fn; c_wp

/-- Mirror of `Modules/mathmodule.c:2465-2469` (`math_radians_impl`). -/
def c_Modules_mathmodule_c_math_radians_impl_L2465_fn : CFunc :=
  { name := "math_radians_impl"
    pyFile := "Modules/mathmodule.c"
    lineStart := 2465
    lineEnd := 2469
    params := ["module", "x"]
    body := (.ret (.call "PyFloat_FromDouble" [(.binop .mul (.var "x") (.var "degToRad"))])) }

def c_Modules_mathmodule_c_math_radians_impl_L2465_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_x : CVal),
    callCFuncRet c_Modules_mathmodule_c_math_radians_impl_L2465_fn [a_module, a_x] h = (defaultCEnv "PyFloat_FromDouble" [(evalBinOp .mul a_x .null)] h).1

theorem c_Modules_mathmodule_c_math_radians_impl_L2465_thm : c_Modules_mathmodule_c_math_radians_impl_L2465_spec := by unfold c_Modules_mathmodule_c_math_radians_impl_L2465_spec c_Modules_mathmodule_c_math_radians_impl_L2465_fn; c_wp

/-- Mirror of `Python/perf_trampoline.c:291-295` (`perf_map_free_state`). -/
def c_Python_perf_trampoline_c_perf_map_free_state_L291_fn : CFunc :=
  { name := "perf_map_free_state"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 291
    lineEnd := 295
    params := ["state"]
    body := (.seq (.exprStmt (.call "PyUnstable_PerfMapState_Fini" [])) (.ret (.int 0))) }

def c_Python_perf_trampoline_c_perf_map_free_state_L291_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal),
    callCFuncRet c_Python_perf_trampoline_c_perf_map_free_state_L291_fn [a_state] h = (.int 0)

theorem c_Python_perf_trampoline_c_perf_map_free_state_L291_thm : c_Python_perf_trampoline_c_perf_map_free_state_L291_spec := by unfold c_Python_perf_trampoline_c_perf_map_free_state_L291_spec c_Python_perf_trampoline_c_perf_map_free_state_L291_fn; c_wp

/-- Mirror of `Python/perf_trampoline.c:304-323` (`round_up`). -/
def c_Python_perf_trampoline_c_round_up_L304_fn : CFunc :=
  { name := "round_up"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 304
    lineEnd := 323
    params := ["value", "multiple"]
    body := (.seq (.ifElse (.binop .eq (.var "multiple") (.int 0)) (.ret (.var "value")) .nop) (.seq (.assignLocal "remainder" (.binop .mod (.var "value") (.var "multiple"))) (.seq (.ifElse (.binop .eq (.var "remainder") (.int 0)) (.ret (.var "value")) .nop) (.seq (.assignLocal "difference" (.binop .sub (.var "multiple") (.var "remainder"))) (.seq (.assignLocal "rounded_up_value" (.binop .add (.var "value") (.var "difference"))) (.ret (.var "rounded_up_value"))))))) }

def c_Python_perf_trampoline_c_round_up_L304_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_multiple : CVal),
    (((evalBinOp .eq a_multiple (.int 0))).truthy = true → (callCFuncRet c_Python_perf_trampoline_c_round_up_L304_fn [a_value, a_multiple] h = a_value)) ∧
    (((evalBinOp .eq a_multiple (.int 0))).truthy = false → ((evalBinOp .eq (evalBinOp .mod a_value a_multiple) (.int 0))).truthy = true → (callCFuncRet c_Python_perf_trampoline_c_round_up_L304_fn [a_value, a_multiple] h = a_value)) ∧
    (((evalBinOp .eq a_multiple (.int 0))).truthy = false → ((evalBinOp .eq (evalBinOp .mod a_value a_multiple) (.int 0))).truthy = false → (callCFuncRet c_Python_perf_trampoline_c_round_up_L304_fn [a_value, a_multiple] h = (evalBinOp .add a_value (evalBinOp .sub a_multiple (evalBinOp .mod a_value a_multiple)))))

theorem c_Python_perf_trampoline_c_round_up_L304_thm : c_Python_perf_trampoline_c_round_up_L304_spec := by unfold c_Python_perf_trampoline_c_round_up_L304_spec c_Python_perf_trampoline_c_round_up_L304_fn; c_wp

/-- Mirror of `Python/perf_trampoline.c:496-503` (`_PyIsPerfTrampolineActive`). -/
def c_Python_perf_trampoline_c__PyIsPerfTrampolineActive_L496_fn : CFunc :=
  { name := "_PyIsPerfTrampolineActive"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 496
    lineEnd := 503
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ret (.binop .eq (.field (.field (.var "tstate") "interp") "eval_frame") (.var "py_trampoline_evaluator"))) (.ret (.int 0)))) }

def c_Python_perf_trampoline_c__PyIsPerfTrampolineActive_L496_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_perf_trampoline_c__PyIsPerfTrampolineActive_L496_fn [] h = (evalBinOp .eq (match (match (defaultCEnv "_PyThreadState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyThreadState_GET" [] h).2.fields o "interp" | v => CVal.opaque "field:interp" [v]) with | CVal.ptr o => (defaultCEnv "_PyThreadState_GET" [] h).2.fields o "eval_frame" | v => CVal.opaque "field:eval_frame" [v]) .null)

theorem c_Python_perf_trampoline_c__PyIsPerfTrampolineActive_L496_thm : c_Python_perf_trampoline_c__PyIsPerfTrampolineActive_L496_spec := by unfold c_Python_perf_trampoline_c__PyIsPerfTrampolineActive_L496_spec c_Python_perf_trampoline_c__PyIsPerfTrampolineActive_L496_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/binary_io_reader.c:351-362` (`reader_validate_count`). -/
def c_Modules__remote_debugging_binary_io_reader_c_reader_validate_count_L351_fn : CFunc :=
  { name := "reader_validate_count"
    pyFile := "Modules/_remote_debugging/binary_io_reader.c"
    lineStart := 351
    lineEnd := 362
    params := ["what", "count", "available_bytes", "min_entry_size"]
    body := (.seq (.assignLocal "max_possible" (.binop .div (.var "available_bytes") (.var "min_entry_size"))) (.seq (.ifElse (.binop .gt (.var "count") (.var "max_possible")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Invalid %s count %u exceeds maximum possible %zu"), (.var "what"), (.var "count"), (.var "max_possible")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))) }

def c_Modules__remote_debugging_binary_io_reader_c_reader_validate_count_L351_spec : Prop :=
  ∀ (h : CHeap) (a_what : CVal) (a_count : CVal) (a_available_bytes : CVal) (a_min_entry_size : CVal),
    (((evalBinOp .gt a_count (evalBinOp .div a_available_bytes a_min_entry_size))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_binary_io_reader_c_reader_validate_count_L351_fn [a_what, a_count, a_available_bytes, a_min_entry_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_binary_io_reader_c_reader_validate_count_L351_fn [a_what, a_count, a_available_bytes, a_min_entry_size] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .gt a_count (evalBinOp .div a_available_bytes a_min_entry_size))).truthy = false → (callCFuncRet c_Modules__remote_debugging_binary_io_reader_c_reader_validate_count_L351_fn [a_what, a_count, a_available_bytes, a_min_entry_size] h = (.int 0)))

theorem c_Modules__remote_debugging_binary_io_reader_c_reader_validate_count_L351_thm : c_Modules__remote_debugging_binary_io_reader_c_reader_validate_count_L351_spec := by unfold c_Modules__remote_debugging_binary_io_reader_c_reader_validate_count_L351_spec c_Modules__remote_debugging_binary_io_reader_c_reader_validate_count_L351_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/binary_io_reader.c:777-786` (`validate_stack_depth`). -/
def c_Modules__remote_debugging_binary_io_reader_c_validate_stack_depth_L777_fn : CFunc :=
  { name := "validate_stack_depth"
    pyFile := "Modules/_remote_debugging/binary_io_reader.c"
    lineStart := 777
    lineEnd := 786
    params := ["ts", "final_depth"]
    body := (.seq (.ifElse (.binop .gt (.var "final_depth") (.field (.var "ts") "current_stack_capacity")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Final stack depth %llu exceeds capacity %zu"), (.var "final_depth"), (.field (.var "ts") "current_stack_capacity")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))) }

def c_Modules__remote_debugging_binary_io_reader_c_validate_stack_depth_L777_spec : Prop :=
  ∀ (h : CHeap) (o_ts : Nat) (a_final_depth : CVal),
    (((evalBinOp .gt a_final_depth (h.fields o_ts "current_stack_capacity"))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_binary_io_reader_c_validate_stack_depth_L777_fn [(.ptr o_ts), a_final_depth] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_binary_io_reader_c_validate_stack_depth_L777_fn [(.ptr o_ts), a_final_depth] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .gt a_final_depth (h.fields o_ts "current_stack_capacity"))).truthy = false → (callCFuncRet c_Modules__remote_debugging_binary_io_reader_c_validate_stack_depth_L777_fn [(.ptr o_ts), a_final_depth] h = (.int 0)))

theorem c_Modules__remote_debugging_binary_io_reader_c_validate_stack_depth_L777_thm : c_Modules__remote_debugging_binary_io_reader_c_validate_stack_depth_L777_spec := by unfold c_Modules__remote_debugging_binary_io_reader_c_validate_stack_depth_L777_spec c_Modules__remote_debugging_binary_io_reader_c_validate_stack_depth_L777_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/binary_io_reader.c:1067-1087` (`emit_sample`). -/
def c_Modules__remote_debugging_binary_io_reader_c_emit_sample_L1067_fn : CFunc :=
  { name := "emit_sample"
    pyFile := "Modules/_remote_debugging/binary_io_reader.c"
    lineStart := 1067
    lineEnd := 1087
    params := ["state", "collector", "thread_id", "interpreter_id", "status", "frame_indices", "stack_depth", "reader", "timestamps_list"]
    body := (.seq (.callAssign "sample_list" "build_sample_list" [(.var "state"), (.var "reader"), (.var "thread_id"), (.var "interpreter_id"), (.var "status"), (.var "frame_indices"), (.var "stack_depth")]) (.seq (.ifElse (.unop .not (.var "sample_list")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "result" "PyObject_CallMethod" [(.var "collector"), (.str "collect"), (.str "OO"), (.var "sample_list"), (.var "timestamps_list")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "sample_list")])) (.seq (.ifElse (.unop .not (.var "result")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0)))))))) }

def c_Modules__remote_debugging_binary_io_reader_c_emit_sample_L1067_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_collector : CVal) (a_thread_id : CVal) (a_interpreter_id : CVal) (a_status : CVal) (a_frame_indices : CVal) (a_stack_depth : CVal) (a_reader : CVal) (a_timestamps_list : CVal),
    (((evalUnOp .not (defaultCEnv "build_sample_list" [a_state, a_reader, a_thread_id, a_interpreter_id, a_status, a_frame_indices, a_stack_depth] h).1)).truthy = true → (callCFuncRet c_Modules__remote_debugging_binary_io_reader_c_emit_sample_L1067_fn [a_state, a_collector, a_thread_id, a_interpreter_id, a_status, a_frame_indices, a_stack_depth, a_reader, a_timestamps_list] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "build_sample_list" [a_state, a_reader, a_thread_id, a_interpreter_id, a_status, a_frame_indices, a_stack_depth] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyObject_CallMethod" [a_collector, (.str "collect"), (.str "OO"), (defaultCEnv "build_sample_list" [a_state, a_reader, a_thread_id, a_interpreter_id, a_status, a_frame_indices, a_stack_depth] h).1, a_timestamps_list] (defaultCEnv "build_sample_list" [a_state, a_reader, a_thread_id, a_interpreter_id, a_status, a_frame_indices, a_stack_depth] h).2).1)).truthy = true → (callCFuncRet c_Modules__remote_debugging_binary_io_reader_c_emit_sample_L1067_fn [a_state, a_collector, a_thread_id, a_interpreter_id, a_status, a_frame_indices, a_stack_depth, a_reader, a_timestamps_list] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "build_sample_list" [a_state, a_reader, a_thread_id, a_interpreter_id, a_status, a_frame_indices, a_stack_depth] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyObject_CallMethod" [a_collector, (.str "collect"), (.str "OO"), (defaultCEnv "build_sample_list" [a_state, a_reader, a_thread_id, a_interpreter_id, a_status, a_frame_indices, a_stack_depth] h).1, a_timestamps_list] (defaultCEnv "build_sample_list" [a_state, a_reader, a_thread_id, a_interpreter_id, a_status, a_frame_indices, a_stack_depth] h).2).1)).truthy = false → (callCFuncRet c_Modules__remote_debugging_binary_io_reader_c_emit_sample_L1067_fn [a_state, a_collector, a_thread_id, a_interpreter_id, a_status, a_frame_indices, a_stack_depth, a_reader, a_timestamps_list] h = (.int 0)))

theorem c_Modules__remote_debugging_binary_io_reader_c_emit_sample_L1067_thm : c_Modules__remote_debugging_binary_io_reader_c_emit_sample_L1067_spec := by unfold c_Modules__remote_debugging_binary_io_reader_c_emit_sample_L1067_spec c_Modules__remote_debugging_binary_io_reader_c_emit_sample_L1067_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/binary_io_reader.c:1091-1102` (`invoke_progress_callback`). -/
def c_Modules__remote_debugging_binary_io_reader_c_invoke_progress_callback_L1091_fn : CFunc :=
  { name := "invoke_progress_callback"
    pyFile := "Modules/_remote_debugging/binary_io_reader.c"
    lineStart := 1091
    lineEnd := 1102
    params := ["callback", "current", "total"]
    body := (.seq (.ifElse (.binop .and (.var "callback") (.binop .ne (.var "callback") (.unop .addr (.opaque "Py_None" [])))) (.seq (.callAssign "result" "PyObject_CallFunction" [(.var "callback"), (.str "nK"), (.var "current"), (.var "total")]) (.ifElse (.var "result") (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.int 0))) }

def c_Modules__remote_debugging_binary_io_reader_c_invoke_progress_callback_L1091_spec : Prop :=
  ∀ (h : CHeap) (a_callback : CVal) (a_current : CVal) (a_total : CVal),
    (((evalBinOp .and a_callback (evalBinOp .ne a_callback (evalUnOp .addr (.opaque "Py_None" []))))).truthy = true → ((defaultCEnv "PyObject_CallFunction" [a_callback, (.str "nK"), a_current, a_total] h).1).truthy = true → (callCFuncRet c_Modules__remote_debugging_binary_io_reader_c_invoke_progress_callback_L1091_fn [a_callback, a_current, a_total] h = (.int 0))) ∧
    (((evalBinOp .and a_callback (evalBinOp .ne a_callback (evalUnOp .addr (.opaque "Py_None" []))))).truthy = true → ((defaultCEnv "PyObject_CallFunction" [a_callback, (.str "nK"), a_current, a_total] h).1).truthy = false → (callCFuncRet c_Modules__remote_debugging_binary_io_reader_c_invoke_progress_callback_L1091_fn [a_callback, a_current, a_total] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .and a_callback (evalBinOp .ne a_callback (evalUnOp .addr (.opaque "Py_None" []))))).truthy = false → (callCFuncRet c_Modules__remote_debugging_binary_io_reader_c_invoke_progress_callback_L1091_fn [a_callback, a_current, a_total] h = (.int 0)))

theorem c_Modules__remote_debugging_binary_io_reader_c_invoke_progress_callback_L1091_thm : c_Modules__remote_debugging_binary_io_reader_c_invoke_progress_callback_L1091_spec := by unfold c_Modules__remote_debugging_binary_io_reader_c_invoke_progress_callback_L1091_spec c_Modules__remote_debugging_binary_io_reader_c_invoke_progress_callback_L1091_fn; c_wp

/-- Mirror of `Modules/getpath.c:588-600` (`getpath_warn`). -/
def c_Modules_getpath_c_getpath_warn_L588_fn : CFunc :=
  { name := "getpath_warn"
    pyFile := "Modules/getpath.c"
    lineStart := 588
    lineEnd := 600
    params := ["_unused_self", "args"]
    body := (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "U"), (.unop .addr (.var "msgobj"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "msg" "PyUnicode_AsUTF8" [(.var "msgobj")]) (.seq (.ifElse (.binop .eq (.var "msg") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "%s\\n"), (.var "msg")])) (.ret (.unop .addr (.opaque "Py_None" []))))))) }

def c_Modules_getpath_c_getpath_warn_L588_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a_args : CVal),
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (.str "U"), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_warn_L588_fn [a__unused_self, a_args] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (.str "U"), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_AsUTF8" [.null] (defaultCEnv "PyArg_ParseTuple" [a_args, (.str "U"), (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_warn_L588_fn [a__unused_self, a_args] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (.str "U"), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_AsUTF8" [.null] (defaultCEnv "PyArg_ParseTuple" [a_args, (.str "U"), (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_getpath_c_getpath_warn_L588_fn [a__unused_self, a_args] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Modules_getpath_c_getpath_warn_L588_thm : c_Modules_getpath_c_getpath_warn_L588_spec := by unfold c_Modules_getpath_c_getpath_warn_L588_spec c_Modules_getpath_c_getpath_warn_L588_fn; c_wp

/-- Mirror of `Modules/getpath.c:604-607` (`getpath_nowarn`). -/
def c_Modules_getpath_c_getpath_nowarn_L604_fn : CFunc :=
  { name := "getpath_nowarn"
    pyFile := "Modules/getpath.c"
    lineStart := 604
    lineEnd := 607
    params := ["_unused_self", "args"]
    body := (.ret (.unop .addr (.opaque "Py_None" []))) }

def c_Modules_getpath_c_getpath_nowarn_L604_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a_args : CVal),
    callCFuncRet c_Modules_getpath_c_getpath_nowarn_L604_fn [a__unused_self, a_args] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Modules_getpath_c_getpath_nowarn_L604_thm : c_Modules_getpath_c_getpath_nowarn_L604_spec := by unfold c_Modules_getpath_c_getpath_nowarn_L604_spec c_Modules_getpath_c_getpath_nowarn_L604_fn; c_wp

/-- Mirror of `Modules/getpath.c:644-659` (`wchar_to_dict`). -/
def c_Modules_getpath_c_wchar_to_dict_L644_fn : CFunc :=
  { name := "wchar_to_dict"
    pyFile := "Modules/getpath.c"
    lineStart := 644
    lineEnd := 659
    params := ["dict", "key", "s"]
    body := (.seq (.ifElse (.binop .and (.var "s") (.index (.var "s") (.int 0))) (.seq (.callAssign "u" "PyUnicode_FromWideChar" [(.var "s"), (.unop .neg (.int 1))]) (.ifElse (.unop .not (.var "u")) (.ret (.int 0)) .nop)) (.callAssign "u" "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.assignLocal "r" (.binop .eq (.call "PyDict_SetItemString" [(.var "dict"), (.var "key"), (.var "u")]) (.int 0))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "u")])) (.ret (.var "r"))))) }

def c_Modules_getpath_c_wchar_to_dict_L644_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal) (a_key : CVal) (o_s : Nat),
    (((evalBinOp .and (.ptr o_s) (h.arr o_s 0))).truthy = true → ((evalUnOp .not (defaultCEnv "PyUnicode_FromWideChar" [(.ptr o_s), (evalUnOp .neg (.int 1))] h).1)).truthy = true → (callCFuncRet c_Modules_getpath_c_wchar_to_dict_L644_fn [a_dict, a_key, (.ptr o_s)] h = (.int 0))) ∧
    (((evalBinOp .and (.ptr o_s) (h.arr o_s 0))).truthy = true → ((evalUnOp .not (defaultCEnv "PyUnicode_FromWideChar" [(.ptr o_s), (evalUnOp .neg (.int 1))] h).1)).truthy = false → (callCFuncRet c_Modules_getpath_c_wchar_to_dict_L644_fn [a_dict, a_key, (.ptr o_s)] h = (evalBinOp .eq (defaultCEnv "PyDict_SetItemString" [a_dict, a_key, (defaultCEnv "PyUnicode_FromWideChar" [(.ptr o_s), (evalUnOp .neg (.int 1))] h).1] (defaultCEnv "PyUnicode_FromWideChar" [(.ptr o_s), (evalUnOp .neg (.int 1))] h).2).1 (.int 0)))) ∧
    (((evalBinOp .and (.ptr o_s) (h.arr o_s 0))).truthy = false → (callCFuncRet c_Modules_getpath_c_wchar_to_dict_L644_fn [a_dict, a_key, (.ptr o_s)] h = (evalBinOp .eq (defaultCEnv "PyDict_SetItemString" [a_dict, a_key, (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (.opaque "Py_None" []))] h).1] (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (.opaque "Py_None" []))] h).2).1 (.int 0))))

theorem c_Modules_getpath_c_wchar_to_dict_L644_thm : c_Modules_getpath_c_wchar_to_dict_L644_spec := by unfold c_Modules_getpath_c_wchar_to_dict_L644_spec c_Modules_getpath_c_wchar_to_dict_L644_fn; c_wp

/-- Mirror of `Modules/getpath.c:743-754` (`int_to_dict`). -/
def c_Modules_getpath_c_int_to_dict_L743_fn : CFunc :=
  { name := "int_to_dict"
    pyFile := "Modules/getpath.c"
    lineStart := 743
    lineEnd := 754
    params := ["dict", "key", "v"]
    body := (.seq (.callAssign "o" "PyLong_FromLong" [(.var "v")]) (.seq (.ifElse (.unop .not (.var "o")) (.ret (.int 0)) .nop) (.seq (.assignLocal "r" (.binop .eq (.call "PyDict_SetItemString" [(.var "dict"), (.var "key"), (.var "o")]) (.int 0))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "o")])) (.ret (.var "r")))))) }

def c_Modules_getpath_c_int_to_dict_L743_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal) (a_key : CVal) (a_v : CVal),
    (((evalUnOp .not (defaultCEnv "PyLong_FromLong" [a_v] h).1)).truthy = true → (callCFuncRet c_Modules_getpath_c_int_to_dict_L743_fn [a_dict, a_key, a_v] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyLong_FromLong" [a_v] h).1)).truthy = false → (callCFuncRet c_Modules_getpath_c_int_to_dict_L743_fn [a_dict, a_key, a_v] h = (evalBinOp .eq (defaultCEnv "PyDict_SetItemString" [a_dict, a_key, (defaultCEnv "PyLong_FromLong" [a_v] h).1] (defaultCEnv "PyLong_FromLong" [a_v] h).2).1 (.int 0))))

theorem c_Modules_getpath_c_int_to_dict_L743_thm : c_Modules_getpath_c_int_to_dict_L743_spec := by unfold c_Modules_getpath_c_int_to_dict_L743_spec c_Modules_getpath_c_int_to_dict_L743_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-fileobject-c-PyFile-FromFd-L33"
    pyFile := "Objects/fileobject.c"
    pyFns := ["PyFile_FromFd"]
    statement := "PyFile_FromFd satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/fileobject.c:33-51"
    status := .proven
    prop := ``c_Objects_fileobject_c_PyFile_FromFd_L33_spec
    thm := some ``c_Objects_fileobject_c_PyFile_FromFd_L33_thm },
  { id := "c-wp-Objects-fileobject-c-PyLong-FileDescriptor-Converter-L220"
    pyFile := "Objects/fileobject.c"
    pyFns := ["_PyLong_FileDescriptor_Converter"]
    statement := "_PyLong_FileDescriptor_Converter satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/fileobject.c:220-228"
    status := .proven
    prop := ``c_Objects_fileobject_c__PyLong_FileDescriptor_Converter_L220_spec
    thm := some ``c_Objects_fileobject_c__PyLong_FileDescriptor_Converter_L220_thm },
  { id := "c-wp-Objects-fileobject-c-Py-UniversalNewlineFgets-L274"
    pyFile := "Objects/fileobject.c"
    pyFns := ["Py_UniversalNewlineFgets"]
    statement := "Py_UniversalNewlineFgets satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/fileobject.c:274-277"
    status := .proven
    prop := ``c_Objects_fileobject_c_Py_UniversalNewlineFgets_L274_spec
    thm := some ``c_Objects_fileobject_c_Py_UniversalNewlineFgets_L274_thm },
  { id := "c-wp-Objects-fileobject-c-PyFile-NewStdPrinter-L290"
    pyFile := "Objects/fileobject.c"
    pyFns := ["PyFile_NewStdPrinter"]
    statement := "PyFile_NewStdPrinter satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/fileobject.c:290-305"
    status := .proven
    prop := ``c_Objects_fileobject_c_PyFile_NewStdPrinter_L290_spec
    thm := some ``c_Objects_fileobject_c_PyFile_NewStdPrinter_L290_thm },
  { id := "c-wp-Objects-fileobject-c-stdprinter-fileno-L361"
    pyFile := "Objects/fileobject.c"
    pyFns := ["stdprinter_fileno"]
    statement := "stdprinter_fileno satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/fileobject.c:361-365"
    status := .proven
    prop := ``c_Objects_fileobject_c_stdprinter_fileno_L361_spec
    thm := some ``c_Objects_fileobject_c_stdprinter_fileno_L361_thm },
  { id := "c-wp-Objects-fileobject-c-stdprinter-repr-L368"
    pyFile := "Objects/fileobject.c"
    pyFns := ["stdprinter_repr"]
    statement := "stdprinter_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/fileobject.c:368-373"
    status := .proven
    prop := ``c_Objects_fileobject_c_stdprinter_repr_L368_spec
    thm := some ``c_Objects_fileobject_c_stdprinter_repr_L368_thm },
  { id := "c-wp-Objects-fileobject-c-stdprinter-noop-L376"
    pyFile := "Objects/fileobject.c"
    pyFns := ["stdprinter_noop"]
    statement := "stdprinter_noop satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/fileobject.c:376-379"
    status := .proven
    prop := ``c_Objects_fileobject_c_stdprinter_noop_L376_spec
    thm := some ``c_Objects_fileobject_c_stdprinter_noop_L376_thm },
  { id := "c-wp-Objects-fileobject-c-stdprinter-isatty-L382"
    pyFile := "Objects/fileobject.c"
    pyFns := ["stdprinter_isatty"]
    statement := "stdprinter_isatty satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/fileobject.c:382-395"
    status := .proven
    prop := ``c_Objects_fileobject_c_stdprinter_isatty_L382_spec
    thm := some ``c_Objects_fileobject_c_stdprinter_isatty_L382_thm },
  { id := "c-wp-Objects-fileobject-c-get-closed-L407"
    pyFile := "Objects/fileobject.c"
    pyFns := ["get_closed"]
    statement := "get_closed satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/fileobject.c:407-410"
    status := .proven
    prop := ``c_Objects_fileobject_c_get_closed_L407_spec
    thm := some ``c_Objects_fileobject_c_get_closed_L407_thm },
  { id := "c-wp-Objects-fileobject-c-get-mode-L413"
    pyFile := "Objects/fileobject.c"
    pyFns := ["get_mode"]
    statement := "get_mode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/fileobject.c:413-416"
    status := .proven
    prop := ``c_Objects_fileobject_c_get_mode_L413_spec
    thm := some ``c_Objects_fileobject_c_get_mode_L413_thm },
  { id := "c-wp-Objects-fileobject-c-get-encoding-L419"
    pyFile := "Objects/fileobject.c"
    pyFns := ["get_encoding"]
    statement := "get_encoding satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/fileobject.c:419-422"
    status := .proven
    prop := ``c_Objects_fileobject_c_get_encoding_L419_spec
    thm := some ``c_Objects_fileobject_c_get_encoding_L419_thm },
  { id := "c-wp-Objects-fileobject-c-PyFile-OpenCode-L526"
    pyFile := "Objects/fileobject.c"
    pyFns := ["PyFile_OpenCode"]
    statement := "PyFile_OpenCode satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/fileobject.c:526-536"
    status := .proven
    prop := ``c_Objects_fileobject_c_PyFile_OpenCode_L526_spec
    thm := some ``c_Objects_fileobject_c_PyFile_OpenCode_L526_thm },
  { id := "c-wp-Python-perf-trampoline-c-perf-trampoline-reset-state-L223"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["perf_trampoline_reset_state"]
    statement := "perf_trampoline_reset_state satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/perf_trampoline.c:223-227"
    status := .proven
    prop := ``c_Python_perf_trampoline_c_perf_trampoline_reset_state_L223_spec
    thm := some ``c_Python_perf_trampoline_c_perf_trampoline_reset_state_L223_thm },
  { id := "c-wp-Modules-gcmodule-c-gc-freeze-impl-L461"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_freeze_impl"]
    statement := "gc_freeze_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/gcmodule.c:461-467"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_freeze_impl_L461_spec
    thm := some ``c_Modules_gcmodule_c_gc_freeze_impl_L461_thm },
  { id := "c-wp-Modules-gcmodule-c-gc-unfreeze-impl-L478"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_unfreeze_impl"]
    statement := "gc_unfreeze_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/gcmodule.c:478-484"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_unfreeze_impl_L478_spec
    thm := some ``c_Modules_gcmodule_c_gc_unfreeze_impl_L478_thm },
  { id := "c-wp-Modules-gcmodule-c-gc-get-freeze-count-impl-L493"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_get_freeze_count_impl"]
    statement := "gc_get_freeze_count_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/gcmodule.c:493-498"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_get_freeze_count_impl_L493_spec
    thm := some ``c_Modules_gcmodule_c_gc_get_freeze_count_impl_L493_thm },
  { id := "c-wp-Modules-mathmodule-c-dl-fast-sum-L96"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["dl_fast_sum"]
    statement := "dl_fast_sum satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/mathmodule.c:96-103"
    status := .proven
    prop := ``c_Modules_mathmodule_c_dl_fast_sum_L96_spec
    thm := some ``c_Modules_mathmodule_c_dl_fast_sum_L96_thm },
  { id := "c-wp-Modules-mathmodule-c-dl-sum-L106"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["dl_sum"]
    statement := "dl_sum satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/mathmodule.c:106-113"
    status := .proven
    prop := ``c_Modules_mathmodule_c_dl_sum_L106_spec
    thm := some ``c_Modules_mathmodule_c_dl_sum_L106_thm },
  { id := "c-wp-Modules-mathmodule-c-dl-mul-L118"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["dl_mul"]
    statement := "dl_mul satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/mathmodule.c:118-124"
    status := .proven
    prop := ``c_Modules_mathmodule_c_dl_mul_L118_spec
    thm := some ``c_Modules_mathmodule_c_dl_mul_L118_thm },
  { id := "c-wp-Modules-mathmodule-c-tl-to-d-L183"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["tl_to_d"]
    statement := "tl_to_d satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/mathmodule.c:183-187"
    status := .proven
    prop := ``c_Modules_mathmodule_c_tl_to_d_L183_spec
    thm := some ``c_Modules_mathmodule_c_tl_to_d_L183_thm },
  { id := "c-wp-Modules-mathmodule-c-math-fmax-impl-L1095"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["math_fmax_impl"]
    statement := "math_fmax_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/mathmodule.c:1095-1099"
    status := .proven
    prop := ``c_Modules_mathmodule_c_math_fmax_impl_L1095_spec
    thm := some ``c_Modules_mathmodule_c_math_fmax_impl_L1095_thm },
  { id := "c-wp-Modules-mathmodule-c-math-fmin-impl-L1112"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["math_fmin_impl"]
    statement := "math_fmin_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/mathmodule.c:1112-1116"
    status := .proven
    prop := ``c_Modules_mathmodule_c_math_fmin_impl_L1112_spec
    thm := some ``c_Modules_mathmodule_c_math_fmin_impl_L1112_thm },
  { id := "c-wp-Modules-mathmodule-c-math-degrees-impl-L2448"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["math_degrees_impl"]
    statement := "math_degrees_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/mathmodule.c:2448-2452"
    status := .proven
    prop := ``c_Modules_mathmodule_c_math_degrees_impl_L2448_spec
    thm := some ``c_Modules_mathmodule_c_math_degrees_impl_L2448_thm },
  { id := "c-wp-Modules-mathmodule-c-math-radians-impl-L2465"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["math_radians_impl"]
    statement := "math_radians_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/mathmodule.c:2465-2469"
    status := .proven
    prop := ``c_Modules_mathmodule_c_math_radians_impl_L2465_spec
    thm := some ``c_Modules_mathmodule_c_math_radians_impl_L2465_thm },
  { id := "c-wp-Python-perf-trampoline-c-perf-map-free-state-L291"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["perf_map_free_state"]
    statement := "perf_map_free_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/perf_trampoline.c:291-295"
    status := .proven
    prop := ``c_Python_perf_trampoline_c_perf_map_free_state_L291_spec
    thm := some ``c_Python_perf_trampoline_c_perf_map_free_state_L291_thm },
  { id := "c-wp-Python-perf-trampoline-c-round-up-L304"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["round_up"]
    statement := "round_up satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/perf_trampoline.c:304-323"
    status := .proven
    prop := ``c_Python_perf_trampoline_c_round_up_L304_spec
    thm := some ``c_Python_perf_trampoline_c_round_up_L304_thm },
  { id := "c-wp-Python-perf-trampoline-c-PyIsPerfTrampolineActive-L496"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["_PyIsPerfTrampolineActive"]
    statement := "_PyIsPerfTrampolineActive satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/perf_trampoline.c:496-503"
    status := .proven
    prop := ``c_Python_perf_trampoline_c__PyIsPerfTrampolineActive_L496_spec
    thm := some ``c_Python_perf_trampoline_c__PyIsPerfTrampolineActive_L496_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-reader-c-reader-validate-count-L351"
    pyFile := "Modules/_remote_debugging/binary_io_reader.c"
    pyFns := ["reader_validate_count"]
    statement := "reader_validate_count satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/binary_io_reader.c:351-362"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_reader_c_reader_validate_count_L351_spec
    thm := some ``c_Modules__remote_debugging_binary_io_reader_c_reader_validate_count_L351_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-reader-c-validate-stack-depth-L777"
    pyFile := "Modules/_remote_debugging/binary_io_reader.c"
    pyFns := ["validate_stack_depth"]
    statement := "validate_stack_depth satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/binary_io_reader.c:777-786"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_reader_c_validate_stack_depth_L777_spec
    thm := some ``c_Modules__remote_debugging_binary_io_reader_c_validate_stack_depth_L777_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-reader-c-emit-sample-L1067"
    pyFile := "Modules/_remote_debugging/binary_io_reader.c"
    pyFns := ["emit_sample"]
    statement := "emit_sample satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_remote_debugging/binary_io_reader.c:1067-1087"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_reader_c_emit_sample_L1067_spec
    thm := some ``c_Modules__remote_debugging_binary_io_reader_c_emit_sample_L1067_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-reader-c-invoke-progress-callback-L1091"
    pyFile := "Modules/_remote_debugging/binary_io_reader.c"
    pyFns := ["invoke_progress_callback"]
    statement := "invoke_progress_callback satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_remote_debugging/binary_io_reader.c:1091-1102"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_reader_c_invoke_progress_callback_L1091_spec
    thm := some ``c_Modules__remote_debugging_binary_io_reader_c_invoke_progress_callback_L1091_thm },
  { id := "c-wp-Modules-getpath-c-getpath-warn-L588"
    pyFile := "Modules/getpath.c"
    pyFns := ["getpath_warn"]
    statement := "getpath_warn satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/getpath.c:588-600"
    status := .proven
    prop := ``c_Modules_getpath_c_getpath_warn_L588_spec
    thm := some ``c_Modules_getpath_c_getpath_warn_L588_thm },
  { id := "c-wp-Modules-getpath-c-getpath-nowarn-L604"
    pyFile := "Modules/getpath.c"
    pyFns := ["getpath_nowarn"]
    statement := "getpath_nowarn satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/getpath.c:604-607"
    status := .proven
    prop := ``c_Modules_getpath_c_getpath_nowarn_L604_spec
    thm := some ``c_Modules_getpath_c_getpath_nowarn_L604_thm },
  { id := "c-wp-Modules-getpath-c-wchar-to-dict-L644"
    pyFile := "Modules/getpath.c"
    pyFns := ["wchar_to_dict"]
    statement := "wchar_to_dict satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/getpath.c:644-659"
    status := .proven
    prop := ``c_Modules_getpath_c_wchar_to_dict_L644_spec
    thm := some ``c_Modules_getpath_c_wchar_to_dict_L644_thm },
  { id := "c-wp-Modules-getpath-c-int-to-dict-L743"
    pyFile := "Modules/getpath.c"
    pyFns := ["int_to_dict"]
    statement := "int_to_dict satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/getpath.c:743-754"
    status := .proven
    prop := ``c_Modules_getpath_c_int_to_dict_L743_spec
    thm := some ``c_Modules_getpath_c_int_to_dict_L743_thm }
]

end PyLean.CWP.CWave5d
