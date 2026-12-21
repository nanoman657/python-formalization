import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave12g

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/errors.c:804-810` (`PyErr_BadArgument`). -/
def c_Python_errors_c_PyErr_BadArgument_L804_fn : CFunc :=
  { name := "PyErr_BadArgument"
    pyFile := "Python/errors.c"
    lineStart := 804
    lineEnd := 810
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "bad argument type for built-in operation")])) (.ret (.int 0)))) }

def c_Python_errors_c_PyErr_BadArgument_L804_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_errors_c_PyErr_BadArgument_L804_fn [] h = (.int 0)

theorem c_Python_errors_c_PyErr_BadArgument_L804_thm : c_Python_errors_c_PyErr_BadArgument_L804_spec := by unfold c_Python_errors_c_PyErr_BadArgument_L804_spec c_Python_errors_c_PyErr_BadArgument_L804_fn; c_wp

/-- Mirror of `Python/errors.c:813-817` (`PyErr_NoMemory`). -/
def c_Python_errors_c_PyErr_NoMemory_L813_fn : CFunc :=
  { name := "PyErr_NoMemory"
    pyFile := "Python/errors.c"
    lineStart := 813
    lineEnd := 817
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyErr_NoMemory" [(.var "tstate")]))) }

def c_Python_errors_c_PyErr_NoMemory_L813_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_errors_c_PyErr_NoMemory_L813_fn [] h = (defaultCEnv "_PyErr_NoMemory" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Python_errors_c_PyErr_NoMemory_L813_thm : c_Python_errors_c_PyErr_NoMemory_L813_spec := by unfold c_Python_errors_c_PyErr_NoMemory_L813_spec c_Python_errors_c_PyErr_NoMemory_L813_fn; c_wp

/-- Mirror of `Python/errors.c:820-823` (`PyErr_SetFromErrnoWithFilenameObject`). -/
def c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObject_L820_fn : CFunc :=
  { name := "PyErr_SetFromErrnoWithFilenameObject"
    pyFile := "Python/errors.c"
    lineStart := 820
    lineEnd := 823
    params := ["exc", "filenameObject"]
    body := (.ret (.call "PyErr_SetFromErrnoWithFilenameObjects" [(.var "exc"), (.var "filenameObject"), (.int 0)])) }

def c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObject_L820_spec : Prop :=
  ∀ (h : CHeap) (a_exc : CVal) (a_filenameObject : CVal),
    callCFuncRet c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObject_L820_fn [a_exc, a_filenameObject] h = (defaultCEnv "PyErr_SetFromErrnoWithFilenameObjects" [a_exc, a_filenameObject, (.int 0)] h).1

theorem c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObject_L820_thm : c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObject_L820_spec := by unfold c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObject_L820_spec c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObject_L820_fn; c_wp

/-- Mirror of `Python/errors.c:924-938` (`PyErr_SetFromErrnoWithFilename`). -/
def c_Python_errors_c_PyErr_SetFromErrnoWithFilename_L924_fn : CFunc :=
  { name := "PyErr_SetFromErrnoWithFilename"
    pyFile := "Python/errors.c"
    lineStart := 924
    lineEnd := 938
    params := ["exc", "filename"]
    body := (.seq (.assignLocal "name" (.int 0)) (.seq (.ifElse (.var "filename") (.seq (.assignLocal "i" (.unop .deref (.call "__errno_location" []))) (.seq (.callAssign "name" "PyUnicode_DecodeFSDefault" [(.var "filename")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.var "i"))))) .nop) (.seq (.callAssign "result" "PyErr_SetFromErrnoWithFilenameObjects" [(.var "exc"), (.var "name"), (.int 0)]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "name")])) (.ret (.var "result")))))) }

def c_Python_errors_c_PyErr_SetFromErrnoWithFilename_L924_spec : Prop :=
  ∀ (h : CHeap) (a_exc : CVal) (a_filename : CVal),
    ((a_filename).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "__errno_location" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_errors_c_PyErr_SetFromErrnoWithFilename_L924_fn [a_exc, a_filename] h = (.int 0))) ∧
    ((a_filename).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "__errno_location" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_errors_c_PyErr_SetFromErrnoWithFilename_L924_fn [a_exc, a_filename] h = (defaultCEnv "PyErr_SetFromErrnoWithFilenameObjects" [a_exc, (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "__errno_location" [] h).2).1, (.int 0)] (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] (defaultCEnv "__errno_location" [] h).2).2).1)) ∧
    ((a_filename).truthy = false → (callCFuncRet c_Python_errors_c_PyErr_SetFromErrnoWithFilename_L924_fn [a_exc, a_filename] h = (defaultCEnv "PyErr_SetFromErrnoWithFilenameObjects" [a_exc, (.int 0), (.int 0)] h).1))

theorem c_Python_errors_c_PyErr_SetFromErrnoWithFilename_L924_thm : c_Python_errors_c_PyErr_SetFromErrnoWithFilename_L924_spec := by unfold c_Python_errors_c_PyErr_SetFromErrnoWithFilename_L924_spec c_Python_errors_c_PyErr_SetFromErrnoWithFilename_L924_fn; c_wp

/-- Mirror of `Python/errors.c:941-944` (`PyErr_SetFromErrno`). -/
def c_Python_errors_c_PyErr_SetFromErrno_L941_fn : CFunc :=
  { name := "PyErr_SetFromErrno"
    pyFile := "Python/errors.c"
    lineStart := 941
    lineEnd := 944
    params := ["exc"]
    body := (.ret (.call "PyErr_SetFromErrnoWithFilenameObjects" [(.var "exc"), (.int 0), (.int 0)])) }

def c_Python_errors_c_PyErr_SetFromErrno_L941_spec : Prop :=
  ∀ (h : CHeap) (a_exc : CVal),
    callCFuncRet c_Python_errors_c_PyErr_SetFromErrno_L941_fn [a_exc] h = (defaultCEnv "PyErr_SetFromErrnoWithFilenameObjects" [a_exc, (.int 0), (.int 0)] h).1

theorem c_Python_errors_c_PyErr_SetFromErrno_L941_thm : c_Python_errors_c_PyErr_SetFromErrno_L941_spec := by unfold c_Python_errors_c_PyErr_SetFromErrno_L941_spec c_Python_errors_c_PyErr_SetFromErrno_L941_fn; c_wp

/-- Mirror of `Python/errors.c:1138-1150` (`_PyErr_SetImportErrorSubclassWithNameFrom`). -/
def c_Python_errors_c__PyErr_SetImportErrorSubclassWithNameFrom_L1138_fn : CFunc :=
  { name := "_PyErr_SetImportErrorSubclassWithNameFrom"
    pyFile := "Python/errors.c"
    lineStart := 1138
    lineEnd := 1150
    params := ["exception", "msg", "name", "path", "from_name"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "error" "new_importerror" [(.var "tstate"), (.var "exception"), (.var "msg"), (.var "name"), (.var "path"), (.var "from_name")]) (.seq (.ifElse (.binop .ne (.var "error") (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetObject" [(.var "tstate"), (.call "_Py_TYPE_impl" [(.var "error")]), (.var "error")])) (.exprStmt (.call "Py_DECREF" [(.var "error")]))) .nop) (.ret (.int 0))))) }

def c_Python_errors_c__PyErr_SetImportErrorSubclassWithNameFrom_L1138_spec : Prop :=
  ∀ (h : CHeap) (a_exception : CVal) (a_msg : CVal) (a_name : CVal) (a_path : CVal) (a_from_name : CVal),
    (((evalBinOp .ne (defaultCEnv "new_importerror" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exception, a_msg, a_name, a_path, a_from_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_SetImportErrorSubclassWithNameFrom_L1138_fn [a_exception, a_msg, a_name, a_path, a_from_name] h = (.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "new_importerror" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exception, a_msg, a_name, a_path, a_from_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_errors_c__PyErr_SetImportErrorSubclassWithNameFrom_L1138_fn [a_exception, a_msg, a_name, a_path, a_from_name] h = (.int 0)))

theorem c_Python_errors_c__PyErr_SetImportErrorSubclassWithNameFrom_L1138_thm : c_Python_errors_c__PyErr_SetImportErrorSubclassWithNameFrom_L1138_spec := by unfold c_Python_errors_c__PyErr_SetImportErrorSubclassWithNameFrom_L1138_spec c_Python_errors_c__PyErr_SetImportErrorSubclassWithNameFrom_L1138_fn; c_wp

/-- Mirror of `Python/errors.c:1154-1158` (`PyErr_SetImportErrorSubclass`). -/
def c_Python_errors_c_PyErr_SetImportErrorSubclass_L1154_fn : CFunc :=
  { name := "PyErr_SetImportErrorSubclass"
    pyFile := "Python/errors.c"
    lineStart := 1154
    lineEnd := 1158
    params := ["exception", "msg", "name", "path"]
    body := (.ret (.call "_PyErr_SetImportErrorSubclassWithNameFrom" [(.var "exception"), (.var "msg"), (.var "name"), (.var "path"), (.int 0)])) }

def c_Python_errors_c_PyErr_SetImportErrorSubclass_L1154_spec : Prop :=
  ∀ (h : CHeap) (a_exception : CVal) (a_msg : CVal) (a_name : CVal) (a_path : CVal),
    callCFuncRet c_Python_errors_c_PyErr_SetImportErrorSubclass_L1154_fn [a_exception, a_msg, a_name, a_path] h = (defaultCEnv "_PyErr_SetImportErrorSubclassWithNameFrom" [a_exception, a_msg, a_name, a_path, (.int 0)] h).1

theorem c_Python_errors_c_PyErr_SetImportErrorSubclass_L1154_thm : c_Python_errors_c_PyErr_SetImportErrorSubclass_L1154_spec := by unfold c_Python_errors_c_PyErr_SetImportErrorSubclass_L1154_spec c_Python_errors_c_PyErr_SetImportErrorSubclass_L1154_fn; c_wp

/-- Mirror of `Python/errors.c:1161-1164` (`_PyErr_SetImportErrorWithNameFrom`). -/
def c_Python_errors_c__PyErr_SetImportErrorWithNameFrom_L1161_fn : CFunc :=
  { name := "_PyErr_SetImportErrorWithNameFrom"
    pyFile := "Python/errors.c"
    lineStart := 1161
    lineEnd := 1164
    params := ["msg", "name", "path", "from_name"]
    body := (.ret (.call "_PyErr_SetImportErrorSubclassWithNameFrom" [(.var "PyExc_ImportError"), (.var "msg"), (.var "name"), (.var "path"), (.var "from_name")])) }

def c_Python_errors_c__PyErr_SetImportErrorWithNameFrom_L1161_spec : Prop :=
  ∀ (h : CHeap) (a_msg : CVal) (a_name : CVal) (a_path : CVal) (a_from_name : CVal),
    callCFuncRet c_Python_errors_c__PyErr_SetImportErrorWithNameFrom_L1161_fn [a_msg, a_name, a_path, a_from_name] h = (defaultCEnv "_PyErr_SetImportErrorSubclassWithNameFrom" [.null, a_msg, a_name, a_path, a_from_name] h).1

theorem c_Python_errors_c__PyErr_SetImportErrorWithNameFrom_L1161_thm : c_Python_errors_c__PyErr_SetImportErrorWithNameFrom_L1161_spec := by unfold c_Python_errors_c__PyErr_SetImportErrorWithNameFrom_L1161_spec c_Python_errors_c__PyErr_SetImportErrorWithNameFrom_L1161_fn; c_wp

/-- Mirror of `Python/errors.c:1167-1170` (`PyErr_SetImportError`). -/
def c_Python_errors_c_PyErr_SetImportError_L1167_fn : CFunc :=
  { name := "PyErr_SetImportError"
    pyFile := "Python/errors.c"
    lineStart := 1167
    lineEnd := 1170
    params := ["msg", "name", "path"]
    body := (.ret (.call "PyErr_SetImportErrorSubclass" [(.var "PyExc_ImportError"), (.var "msg"), (.var "name"), (.var "path")])) }

def c_Python_errors_c_PyErr_SetImportError_L1167_spec : Prop :=
  ∀ (h : CHeap) (a_msg : CVal) (a_name : CVal) (a_path : CVal),
    callCFuncRet c_Python_errors_c_PyErr_SetImportError_L1167_fn [a_msg, a_name, a_path] h = (defaultCEnv "PyErr_SetImportErrorSubclass" [.null, a_msg, a_name, a_path] h).1

theorem c_Python_errors_c_PyErr_SetImportError_L1167_thm : c_Python_errors_c_PyErr_SetImportError_L1167_spec := by unfold c_Python_errors_c_PyErr_SetImportError_L1167_spec c_Python_errors_c_PyErr_SetImportError_L1167_fn; c_wp

/-- Mirror of `Python/errors.c:1173-1193` (`_PyErr_SetModuleNotFoundError`). -/
def c_Python_errors_c__PyErr_SetModuleNotFoundError_L1173_fn : CFunc :=
  { name := "_PyErr_SetModuleNotFoundError"
    pyFile := "Python/errors.c"
    lineStart := 1173
    lineEnd := 1193
    params := ["name"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "expected a name argument")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "msg" "PyUnicode_FromFormat" [(.str "%S module not found"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "msg") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "exctype" (.var "PyExc_ModuleNotFoundError")) (.seq (.callAssign "exc" "new_importerror" [(.var "tstate"), (.var "exctype"), (.var "msg"), (.var "name"), (.int 0), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "msg")])) (.seq (.ifElse (.binop .eq (.var "exc") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "_PyErr_SetObject" [(.var "tstate"), (.var "exctype"), (.var "exc")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "exc")])) (.ret (.int 0)))))))))))) }

def c_Python_errors_c__PyErr_SetModuleNotFoundError_L1173_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (((evalBinOp .eq a_name (.int 0))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_SetModuleNotFoundError_L1173_fn [a_name] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_name (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromFormat" [(.str "%S module not found"), a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_SetModuleNotFoundError_L1173_fn [a_name] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_name (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromFormat" [(.str "%S module not found"), a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "new_importerror" [(defaultCEnv "_PyThreadState_GET" [] h).1, .null, (defaultCEnv "PyUnicode_FromFormat" [(.str "%S module not found"), a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_name, (.int 0), (.int 0)] (defaultCEnv "PyUnicode_FromFormat" [(.str "%S module not found"), a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_SetModuleNotFoundError_L1173_fn [a_name] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_name (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromFormat" [(.str "%S module not found"), a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "new_importerror" [(defaultCEnv "_PyThreadState_GET" [] h).1, .null, (defaultCEnv "PyUnicode_FromFormat" [(.str "%S module not found"), a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_name, (.int 0), (.int 0)] (defaultCEnv "PyUnicode_FromFormat" [(.str "%S module not found"), a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_errors_c__PyErr_SetModuleNotFoundError_L1173_fn [a_name] h = (.int 0)))

theorem c_Python_errors_c__PyErr_SetModuleNotFoundError_L1173_thm : c_Python_errors_c__PyErr_SetModuleNotFoundError_L1173_spec := by unfold c_Python_errors_c__PyErr_SetModuleNotFoundError_L1173_spec c_Python_errors_c__PyErr_SetModuleNotFoundError_L1173_fn; c_wp

/-- Mirror of `Python/errors.c:1196-1202` (`_PyErr_BadInternalCall`). -/
def c_Python_errors_c__PyErr_BadInternalCall_L1196_fn : CFunc :=
  { name := "_PyErr_BadInternalCall"
    pyFile := "Python/errors.c"
    lineStart := 1196
    lineEnd := 1202
    params := ["filename", "lineno"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "%s:%d: bad argument to internal function"), (.var "filename"), (.var "lineno")]))) }

def c_Python_errors_c__PyErr_BadInternalCall_L1196_spec : Prop :=
  ∀ (h : CHeap) (a_filename : CVal) (a_lineno : CVal),
    (callCFuncHeap c_Python_errors_c__PyErr_BadInternalCall_L1196_fn [a_filename, a_lineno] h).fields = ((defaultCEnv "_PyErr_Format" [(defaultCEnv "_PyThreadState_GET" [] h).1, .null, (.str "%s:%d: bad argument to internal function"), a_filename, a_lineno] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_errors_c__PyErr_BadInternalCall_L1196_fn [a_filename, a_lineno] h).exc = ((defaultCEnv "_PyErr_Format" [(defaultCEnv "_PyThreadState_GET" [] h).1, .null, (.str "%s:%d: bad argument to internal function"), a_filename, a_lineno] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc

theorem c_Python_errors_c__PyErr_BadInternalCall_L1196_thm : c_Python_errors_c__PyErr_BadInternalCall_L1196_spec := by unfold c_Python_errors_c__PyErr_BadInternalCall_L1196_spec c_Python_errors_c__PyErr_BadInternalCall_L1196_fn; c_wp

/-- Mirror of `Python/errors.c:1208-1214` (`PyErr_BadInternalCall`). -/
def c_Python_errors_c_PyErr_BadInternalCall_L1208_fn : CFunc :=
  { name := "PyErr_BadInternalCall"
    pyFile := "Python/errors.c"
    lineStart := 1208
    lineEnd := 1214
    params := []
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "bad argument to internal function")])))) }

def c_Python_errors_c_PyErr_BadInternalCall_L1208_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_errors_c_PyErr_BadInternalCall_L1208_fn [] h).fields = ((defaultCEnv "_PyErr_SetString" [(defaultCEnv "_PyThreadState_GET" [] h).1, .null, (.str "bad argument to internal function")] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_errors_c_PyErr_BadInternalCall_L1208_fn [] h).exc = ((defaultCEnv "_PyErr_SetString" [(defaultCEnv "_PyThreadState_GET" [] h).1, .null, (.str "bad argument to internal function")] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc

theorem c_Python_errors_c_PyErr_BadInternalCall_L1208_thm : c_Python_errors_c_PyErr_BadInternalCall_L1208_spec := by unfold c_Python_errors_c_PyErr_BadInternalCall_L1208_spec c_Python_errors_c_PyErr_BadInternalCall_L1208_fn; c_wp

/-- Mirror of `Python/errors.c:1219-1234` (`_PyErr_FormatV`). -/
def c_Python_errors_c__PyErr_FormatV_L1219_fn : CFunc :=
  { name := "_PyErr_FormatV"
    pyFile := "Python/errors.c"
    lineStart := 1219
    lineEnd := 1234
    params := ["tstate", "exception", "format", "vargs"]
    body := (.seq (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) (.seq (.callAssign "string" "PyUnicode_FromFormatV" [(.var "format"), (.var "vargs")]) (.seq (.ifElse (.binop .ne (.var "string") (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetObject" [(.var "tstate"), (.var "exception"), (.var "string")])) (.exprStmt (.call "Py_DECREF" [(.var "string")]))) .nop) (.ret (.int 0))))) }

def c_Python_errors_c__PyErr_FormatV_L1219_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_exception : CVal) (a_format : CVal) (a_vargs : CVal),
    (((evalBinOp .ne (defaultCEnv "PyUnicode_FromFormatV" [a_format, a_vargs] (defaultCEnv "_PyErr_Clear" [a_tstate] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_FormatV_L1219_fn [a_tstate, a_exception, a_format, a_vargs] h = (.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "PyUnicode_FromFormatV" [a_format, a_vargs] (defaultCEnv "_PyErr_Clear" [a_tstate] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_errors_c__PyErr_FormatV_L1219_fn [a_tstate, a_exception, a_format, a_vargs] h = (.int 0)))

theorem c_Python_errors_c__PyErr_FormatV_L1219_thm : c_Python_errors_c__PyErr_FormatV_L1219_spec := by unfold c_Python_errors_c__PyErr_FormatV_L1219_spec c_Python_errors_c__PyErr_FormatV_L1219_fn; c_wp

/-- Mirror of `Python/errors.c:1238-1242` (`PyErr_FormatV`). -/
def c_Python_errors_c_PyErr_FormatV_L1238_fn : CFunc :=
  { name := "PyErr_FormatV"
    pyFile := "Python/errors.c"
    lineStart := 1238
    lineEnd := 1242
    params := ["exception", "format", "vargs"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyErr_FormatV" [(.var "tstate"), (.var "exception"), (.var "format"), (.var "vargs")]))) }

def c_Python_errors_c_PyErr_FormatV_L1238_spec : Prop :=
  ∀ (h : CHeap) (a_exception : CVal) (a_format : CVal) (a_vargs : CVal),
    callCFuncRet c_Python_errors_c_PyErr_FormatV_L1238_fn [a_exception, a_format, a_vargs] h = (defaultCEnv "_PyErr_FormatV" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exception, a_format, a_vargs] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Python_errors_c_PyErr_FormatV_L1238_thm : c_Python_errors_c_PyErr_FormatV_L1238_spec := by unfold c_Python_errors_c_PyErr_FormatV_L1238_spec c_Python_errors_c_PyErr_FormatV_L1238_fn; c_wp

/-- Mirror of `Python/errors.c:1246-1254` (`_PyErr_Format`). -/
def c_Python_errors_c__PyErr_Format_L1246_fn : CFunc :=
  { name := "_PyErr_Format"
    pyFile := "Python/errors.c"
    lineStart := 1246
    lineEnd := 1254
    params := ["tstate", "exception", "format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "format")])) (.seq (.exprStmt (.call "_PyErr_FormatV" [(.var "tstate"), (.var "exception"), (.var "format"), (.var "vargs")])) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.ret (.int 0))))) }

def c_Python_errors_c__PyErr_Format_L1246_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_exception : CVal) (a_format : CVal),
    callCFuncRet c_Python_errors_c__PyErr_Format_L1246_fn [a_tstate, a_exception, a_format] h = (.int 0)

theorem c_Python_errors_c__PyErr_Format_L1246_thm : c_Python_errors_c__PyErr_Format_L1246_spec := by unfold c_Python_errors_c__PyErr_Format_L1246_spec c_Python_errors_c__PyErr_Format_L1246_fn; c_wp

/-- Mirror of `Python/errors.c:1258-1266` (`PyErr_Format`). -/
def c_Python_errors_c_PyErr_Format_L1258_fn : CFunc :=
  { name := "PyErr_Format"
    pyFile := "Python/errors.c"
    lineStart := 1258
    lineEnd := 1266
    params := ["exception", "format"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "format")])) (.seq (.exprStmt (.call "_PyErr_FormatV" [(.var "tstate"), (.var "exception"), (.var "format"), (.var "vargs")])) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.ret (.int 0)))))) }

def c_Python_errors_c_PyErr_Format_L1258_spec : Prop :=
  ∀ (h : CHeap) (a_exception : CVal) (a_format : CVal),
    callCFuncRet c_Python_errors_c_PyErr_Format_L1258_fn [a_exception, a_format] h = (.int 0)

theorem c_Python_errors_c_PyErr_Format_L1258_thm : c_Python_errors_c_PyErr_Format_L1258_spec := by unfold c_Python_errors_c_PyErr_Format_L1258_spec c_Python_errors_c_PyErr_Format_L1258_fn; c_wp

/-- Mirror of `Python/errors.c:1409-1417` (`_PyErr_InitTypes`). -/
def c_Python_errors_c__PyErr_InitTypes_L1409_fn : CFunc :=
  { name := "_PyErr_InitTypes"
    pyFile := "Python/errors.c"
    lineStart := 1409
    lineEnd := 1417
    params := ["interp"]
    body := (.seq (.ifElse (.binop .lt (.call "_PyStructSequence_InitBuiltin" [(.var "interp"), (.unop .addr (.var "UnraisableHookArgsType")), (.unop .addr (.var "UnraisableHookArgs_desc"))]) (.int 0)) (.ret (.opaque "compound_lit" [])) .nop) (.ret (.opaque "compound_lit" []))) }

def c_Python_errors_c__PyErr_InitTypes_L1409_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyStructSequence_InitBuiltin" [a_interp, (evalUnOp .addr .null), (evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_InitTypes_L1409_fn [a_interp] h = (.opaque "compound_lit" []))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyStructSequence_InitBuiltin" [a_interp, (evalUnOp .addr .null), (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_errors_c__PyErr_InitTypes_L1409_fn [a_interp] h = (.opaque "compound_lit" [])))

theorem c_Python_errors_c__PyErr_InitTypes_L1409_thm : c_Python_errors_c__PyErr_InitTypes_L1409_spec := by unfold c_Python_errors_c__PyErr_InitTypes_L1409_spec c_Python_errors_c__PyErr_InitTypes_L1409_fn; c_wp

/-- Mirror of `Python/errors.c:1421-1424` (`_PyErr_FiniTypes`). -/
def c_Python_errors_c__PyErr_FiniTypes_L1421_fn : CFunc :=
  { name := "_PyErr_FiniTypes"
    pyFile := "Python/errors.c"
    lineStart := 1421
    lineEnd := 1424
    params := ["interp"]
    body := (.exprStmt (.call "_PyStructSequence_FiniBuiltin" [(.var "interp"), (.unop .addr (.var "UnraisableHookArgsType"))])) }

def c_Python_errors_c__PyErr_FiniTypes_L1421_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    (callCFuncHeap c_Python_errors_c__PyErr_FiniTypes_L1421_fn [a_interp] h).fields = ((defaultCEnv "_PyStructSequence_FiniBuiltin" [a_interp, (evalUnOp .addr .null)] h).2).fields ∧
    (callCFuncHeap c_Python_errors_c__PyErr_FiniTypes_L1421_fn [a_interp] h).exc = ((defaultCEnv "_PyStructSequence_FiniBuiltin" [a_interp, (evalUnOp .addr .null)] h).2).exc

theorem c_Python_errors_c__PyErr_FiniTypes_L1421_thm : c_Python_errors_c__PyErr_FiniTypes_L1421_spec := by unfold c_Python_errors_c__PyErr_FiniTypes_L1421_spec c_Python_errors_c__PyErr_FiniTypes_L1421_fn; c_wp

/-- Mirror of `Python/errors.c:1782-1789` (`PyErr_FormatUnraisable`). -/
def c_Python_errors_c_PyErr_FormatUnraisable_L1782_fn : CFunc :=
  { name := "PyErr_FormatUnraisable"
    pyFile := "Python/errors.c"
    lineStart := 1782
    lineEnd := 1789
    params := ["format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.exprStmt (.call "format_unraisable_v" [(.var "format"), (.var "va"), (.int 0)])) (.exprStmt (.call "__builtin_va_end" [(.var "va")])))) }

def c_Python_errors_c_PyErr_FormatUnraisable_L1782_spec : Prop :=
  ∀ (h : CHeap) (a_format : CVal),
    (callCFuncHeap c_Python_errors_c_PyErr_FormatUnraisable_L1782_fn [a_format] h).fields = ((defaultCEnv "__builtin_va_end" [.null] (defaultCEnv "format_unraisable_v" [a_format, .null, (.int 0)] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).2).2).fields ∧
    (callCFuncHeap c_Python_errors_c_PyErr_FormatUnraisable_L1782_fn [a_format] h).exc = ((defaultCEnv "__builtin_va_end" [.null] (defaultCEnv "format_unraisable_v" [a_format, .null, (.int 0)] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).2).2).exc

theorem c_Python_errors_c_PyErr_FormatUnraisable_L1782_thm : c_Python_errors_c_PyErr_FormatUnraisable_L1782_spec := by unfold c_Python_errors_c_PyErr_FormatUnraisable_L1782_spec c_Python_errors_c_PyErr_FormatUnraisable_L1782_fn; c_wp

/-- Mirror of `Python/errors.c:1792-1799` (`format_unraisable`). -/
def c_Python_errors_c_format_unraisable_L1792_fn : CFunc :=
  { name := "format_unraisable"
    pyFile := "Python/errors.c"
    lineStart := 1792
    lineEnd := 1799
    params := ["obj", "format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.exprStmt (.call "format_unraisable_v" [(.var "format"), (.var "va"), (.var "obj")])) (.exprStmt (.call "__builtin_va_end" [(.var "va")])))) }

def c_Python_errors_c_format_unraisable_L1792_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_format : CVal),
    (callCFuncHeap c_Python_errors_c_format_unraisable_L1792_fn [a_obj, a_format] h).fields = ((defaultCEnv "__builtin_va_end" [.null] (defaultCEnv "format_unraisable_v" [a_format, .null, a_obj] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).2).2).fields ∧
    (callCFuncHeap c_Python_errors_c_format_unraisable_L1792_fn [a_obj, a_format] h).exc = ((defaultCEnv "__builtin_va_end" [.null] (defaultCEnv "format_unraisable_v" [a_format, .null, a_obj] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).2).2).exc

theorem c_Python_errors_c_format_unraisable_L1792_thm : c_Python_errors_c_format_unraisable_L1792_spec := by unfold c_Python_errors_c_format_unraisable_L1792_spec c_Python_errors_c_format_unraisable_L1792_fn; c_wp

/-- Mirror of `Python/errors.c:1802-1805` (`PyErr_WriteUnraisable`). -/
def c_Python_errors_c_PyErr_WriteUnraisable_L1802_fn : CFunc :=
  { name := "PyErr_WriteUnraisable"
    pyFile := "Python/errors.c"
    lineStart := 1802
    lineEnd := 1805
    params := ["obj"]
    body := (.exprStmt (.call "format_unraisable" [(.var "obj"), (.int 0)])) }

def c_Python_errors_c_PyErr_WriteUnraisable_L1802_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (callCFuncHeap c_Python_errors_c_PyErr_WriteUnraisable_L1802_fn [a_obj] h).fields = ((defaultCEnv "format_unraisable" [a_obj, (.int 0)] h).2).fields ∧
    (callCFuncHeap c_Python_errors_c_PyErr_WriteUnraisable_L1802_fn [a_obj] h).exc = ((defaultCEnv "format_unraisable" [a_obj, (.int 0)] h).2).exc

theorem c_Python_errors_c_PyErr_WriteUnraisable_L1802_thm : c_Python_errors_c_PyErr_WriteUnraisable_L1802_spec := by unfold c_Python_errors_c_PyErr_WriteUnraisable_L1802_spec c_Python_errors_c_PyErr_WriteUnraisable_L1802_fn; c_wp

/-- Mirror of `Python/errors.c:1809-1812` (`PyErr_SyntaxLocation`). -/
def c_Python_errors_c_PyErr_SyntaxLocation_L1809_fn : CFunc :=
  { name := "PyErr_SyntaxLocation"
    pyFile := "Python/errors.c"
    lineStart := 1809
    lineEnd := 1812
    params := ["filename", "lineno"]
    body := (.exprStmt (.call "PyErr_SyntaxLocationEx" [(.var "filename"), (.var "lineno"), (.unop .neg (.int 1))])) }

def c_Python_errors_c_PyErr_SyntaxLocation_L1809_spec : Prop :=
  ∀ (h : CHeap) (a_filename : CVal) (a_lineno : CVal),
    (callCFuncHeap c_Python_errors_c_PyErr_SyntaxLocation_L1809_fn [a_filename, a_lineno] h).fields = ((defaultCEnv "PyErr_SyntaxLocationEx" [a_filename, a_lineno, (evalUnOp .neg (.int 1))] h).2).fields ∧
    (callCFuncHeap c_Python_errors_c_PyErr_SyntaxLocation_L1809_fn [a_filename, a_lineno] h).exc = ((defaultCEnv "PyErr_SyntaxLocationEx" [a_filename, a_lineno, (evalUnOp .neg (.int 1))] h).2).exc

theorem c_Python_errors_c_PyErr_SyntaxLocation_L1809_thm : c_Python_errors_c_PyErr_SyntaxLocation_L1809_spec := by unfold c_Python_errors_c_PyErr_SyntaxLocation_L1809_spec c_Python_errors_c_PyErr_SyntaxLocation_L1809_fn; c_wp

/-- Mirror of `Python/errors.c:1924-1926` (`PyErr_SyntaxLocationObject`). -/
def c_Python_errors_c_PyErr_SyntaxLocationObject_L1924_fn : CFunc :=
  { name := "PyErr_SyntaxLocationObject"
    pyFile := "Python/errors.c"
    lineStart := 1924
    lineEnd := 1926
    params := ["filename", "lineno", "col_offset"]
    body := (.exprStmt (.call "PyErr_SyntaxLocationObjectEx" [(.var "filename"), (.var "lineno"), (.var "col_offset"), (.var "lineno"), (.unop .neg (.int 1))])) }

def c_Python_errors_c_PyErr_SyntaxLocationObject_L1924_spec : Prop :=
  ∀ (h : CHeap) (a_filename : CVal) (a_lineno : CVal) (a_col_offset : CVal),
    (callCFuncHeap c_Python_errors_c_PyErr_SyntaxLocationObject_L1924_fn [a_filename, a_lineno, a_col_offset] h).fields = ((defaultCEnv "PyErr_SyntaxLocationObjectEx" [a_filename, a_lineno, a_col_offset, a_lineno, (evalUnOp .neg (.int 1))] h).2).fields ∧
    (callCFuncHeap c_Python_errors_c_PyErr_SyntaxLocationObject_L1924_fn [a_filename, a_lineno, a_col_offset] h).exc = ((defaultCEnv "PyErr_SyntaxLocationObjectEx" [a_filename, a_lineno, a_col_offset, a_lineno, (evalUnOp .neg (.int 1))] h).2).exc

theorem c_Python_errors_c_PyErr_SyntaxLocationObject_L1924_thm : c_Python_errors_c_PyErr_SyntaxLocationObject_L1924_spec := by unfold c_Python_errors_c_PyErr_SyntaxLocationObject_L1924_spec c_Python_errors_c_PyErr_SyntaxLocationObject_L1924_fn; c_wp

/-- Mirror of `Python/errors.c:2047-2061` (`PyErr_ProgramText`). -/
def c_Python_errors_c_PyErr_ProgramText_L2047_fn : CFunc :=
  { name := "PyErr_ProgramText"
    pyFile := "Python/errors.c"
    lineStart := 2047
    lineEnd := 2061
    params := ["filename", "lineno"]
    body := (.seq (.ifElse (.binop .eq (.var "filename") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "filename_obj" "PyUnicode_DecodeFSDefault" [(.var "filename")]) (.seq (.ifElse (.binop .eq (.var "filename_obj") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 0))) .nop) (.seq (.callAssign "res" "PyErr_ProgramTextObject" [(.var "filename_obj"), (.var "lineno")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "filename_obj")])) (.ret (.var "res"))))))) }

def c_Python_errors_c_PyErr_ProgramText_L2047_spec : Prop :=
  ∀ (h : CHeap) (a_filename : CVal) (a_lineno : CVal),
    (((evalBinOp .eq a_filename (.int 0))).truthy = true → (callCFuncRet c_Python_errors_c_PyErr_ProgramText_L2047_fn [a_filename, a_lineno] h = (.int 0))) ∧
    (((evalBinOp .eq a_filename (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_errors_c_PyErr_ProgramText_L2047_fn [a_filename, a_lineno] h).exc = none ∧ callCFuncRet c_Python_errors_c_PyErr_ProgramText_L2047_fn [a_filename, a_lineno] h = (.int 0))) ∧
    (((evalBinOp .eq a_filename (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_errors_c_PyErr_ProgramText_L2047_fn [a_filename, a_lineno] h = (defaultCEnv "PyErr_ProgramTextObject" [(defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).1, a_lineno] (defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename] h).2).1))

theorem c_Python_errors_c_PyErr_ProgramText_L2047_thm : c_Python_errors_c_PyErr_ProgramText_L2047_spec := by unfold c_Python_errors_c_PyErr_ProgramText_L2047_spec c_Python_errors_c_PyErr_ProgramText_L2047_fn; c_wp

/-- Mirror of `Python/errors.c:2101-2104` (`PyErr_ProgramTextObject`). -/
def c_Python_errors_c_PyErr_ProgramTextObject_L2101_fn : CFunc :=
  { name := "PyErr_ProgramTextObject"
    pyFile := "Python/errors.c"
    lineStart := 2101
    lineEnd := 2104
    params := ["filename", "lineno"]
    body := (.ret (.call "_PyErr_ProgramDecodedTextObject" [(.var "filename"), (.var "lineno"), (.int 0)])) }

def c_Python_errors_c_PyErr_ProgramTextObject_L2101_spec : Prop :=
  ∀ (h : CHeap) (a_filename : CVal) (a_lineno : CVal),
    callCFuncRet c_Python_errors_c_PyErr_ProgramTextObject_L2101_fn [a_filename, a_lineno] h = (defaultCEnv "_PyErr_ProgramDecodedTextObject" [a_filename, a_lineno, (.int 0)] h).1

theorem c_Python_errors_c_PyErr_ProgramTextObject_L2101_thm : c_Python_errors_c_PyErr_ProgramTextObject_L2101_spec := by unfold c_Python_errors_c_PyErr_ProgramTextObject_L2101_spec c_Python_errors_c_PyErr_ProgramTextObject_L2101_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-errors-c-PyErr-BadArgument-L804"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_BadArgument"]
    statement := "PyErr_BadArgument satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:804-810"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_BadArgument_L804_spec
    thm := some ``c_Python_errors_c_PyErr_BadArgument_L804_thm },
  { id := "c-wp-Python-errors-c-PyErr-NoMemory-L813"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_NoMemory"]
    statement := "PyErr_NoMemory satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:813-817"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_NoMemory_L813_spec
    thm := some ``c_Python_errors_c_PyErr_NoMemory_L813_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetFromErrnoWithFilenameObject-L820"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_SetFromErrnoWithFilenameObject"]
    statement := "PyErr_SetFromErrnoWithFilenameObject satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:820-823"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObject_L820_spec
    thm := some ``c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObject_L820_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetFromErrnoWithFilename-L924"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_SetFromErrnoWithFilename"]
    statement := "PyErr_SetFromErrnoWithFilename satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/errors.c:924-938"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_SetFromErrnoWithFilename_L924_spec
    thm := some ``c_Python_errors_c_PyErr_SetFromErrnoWithFilename_L924_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetFromErrno-L941"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_SetFromErrno"]
    statement := "PyErr_SetFromErrno satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:941-944"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_SetFromErrno_L941_spec
    thm := some ``c_Python_errors_c_PyErr_SetFromErrno_L941_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetImportErrorSubclassWithNameFrom-L1138"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_SetImportErrorSubclassWithNameFrom"]
    statement := "_PyErr_SetImportErrorSubclassWithNameFrom satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/errors.c:1138-1150"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_SetImportErrorSubclassWithNameFrom_L1138_spec
    thm := some ``c_Python_errors_c__PyErr_SetImportErrorSubclassWithNameFrom_L1138_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetImportErrorSubclass-L1154"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_SetImportErrorSubclass"]
    statement := "PyErr_SetImportErrorSubclass satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:1154-1158"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_SetImportErrorSubclass_L1154_spec
    thm := some ``c_Python_errors_c_PyErr_SetImportErrorSubclass_L1154_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetImportErrorWithNameFrom-L1161"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_SetImportErrorWithNameFrom"]
    statement := "_PyErr_SetImportErrorWithNameFrom satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:1161-1164"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_SetImportErrorWithNameFrom_L1161_spec
    thm := some ``c_Python_errors_c__PyErr_SetImportErrorWithNameFrom_L1161_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetImportError-L1167"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_SetImportError"]
    statement := "PyErr_SetImportError satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:1167-1170"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_SetImportError_L1167_spec
    thm := some ``c_Python_errors_c_PyErr_SetImportError_L1167_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetModuleNotFoundError-L1173"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_SetModuleNotFoundError"]
    statement := "_PyErr_SetModuleNotFoundError satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/errors.c:1173-1193"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_SetModuleNotFoundError_L1173_spec
    thm := some ``c_Python_errors_c__PyErr_SetModuleNotFoundError_L1173_thm },
  { id := "c-wp-Python-errors-c-PyErr-BadInternalCall-L1196"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_BadInternalCall"]
    statement := "_PyErr_BadInternalCall satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:1196-1202"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_BadInternalCall_L1196_spec
    thm := some ``c_Python_errors_c__PyErr_BadInternalCall_L1196_thm },
  { id := "c-wp-Python-errors-c-PyErr-BadInternalCall-L1208"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_BadInternalCall"]
    statement := "PyErr_BadInternalCall satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:1208-1214"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_BadInternalCall_L1208_spec
    thm := some ``c_Python_errors_c_PyErr_BadInternalCall_L1208_thm },
  { id := "c-wp-Python-errors-c-PyErr-FormatV-L1219"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_FormatV"]
    statement := "_PyErr_FormatV satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/errors.c:1219-1234"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_FormatV_L1219_spec
    thm := some ``c_Python_errors_c__PyErr_FormatV_L1219_thm },
  { id := "c-wp-Python-errors-c-PyErr-FormatV-L1238"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_FormatV"]
    statement := "PyErr_FormatV satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:1238-1242"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_FormatV_L1238_spec
    thm := some ``c_Python_errors_c_PyErr_FormatV_L1238_thm },
  { id := "c-wp-Python-errors-c-PyErr-Format-L1246"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_Format"]
    statement := "_PyErr_Format satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:1246-1254"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_Format_L1246_spec
    thm := some ``c_Python_errors_c__PyErr_Format_L1246_thm },
  { id := "c-wp-Python-errors-c-PyErr-Format-L1258"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_Format"]
    statement := "PyErr_Format satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:1258-1266"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_Format_L1258_spec
    thm := some ``c_Python_errors_c_PyErr_Format_L1258_thm },
  { id := "c-wp-Python-errors-c-PyErr-InitTypes-L1409"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_InitTypes"]
    statement := "_PyErr_InitTypes satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/errors.c:1409-1417"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_InitTypes_L1409_spec
    thm := some ``c_Python_errors_c__PyErr_InitTypes_L1409_thm },
  { id := "c-wp-Python-errors-c-PyErr-FiniTypes-L1421"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_FiniTypes"]
    statement := "_PyErr_FiniTypes satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:1421-1424"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_FiniTypes_L1421_spec
    thm := some ``c_Python_errors_c__PyErr_FiniTypes_L1421_thm },
  { id := "c-wp-Python-errors-c-PyErr-FormatUnraisable-L1782"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_FormatUnraisable"]
    statement := "PyErr_FormatUnraisable satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:1782-1789"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_FormatUnraisable_L1782_spec
    thm := some ``c_Python_errors_c_PyErr_FormatUnraisable_L1782_thm },
  { id := "c-wp-Python-errors-c-format-unraisable-L1792"
    pyFile := "Python/errors.c"
    pyFns := ["format_unraisable"]
    statement := "format_unraisable satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:1792-1799"
    status := .proven
    prop := ``c_Python_errors_c_format_unraisable_L1792_spec
    thm := some ``c_Python_errors_c_format_unraisable_L1792_thm },
  { id := "c-wp-Python-errors-c-PyErr-WriteUnraisable-L1802"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_WriteUnraisable"]
    statement := "PyErr_WriteUnraisable satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:1802-1805"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_WriteUnraisable_L1802_spec
    thm := some ``c_Python_errors_c_PyErr_WriteUnraisable_L1802_thm },
  { id := "c-wp-Python-errors-c-PyErr-SyntaxLocation-L1809"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_SyntaxLocation"]
    statement := "PyErr_SyntaxLocation satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:1809-1812"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_SyntaxLocation_L1809_spec
    thm := some ``c_Python_errors_c_PyErr_SyntaxLocation_L1809_thm },
  { id := "c-wp-Python-errors-c-PyErr-SyntaxLocationObject-L1924"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_SyntaxLocationObject"]
    statement := "PyErr_SyntaxLocationObject satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:1924-1926"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_SyntaxLocationObject_L1924_spec
    thm := some ``c_Python_errors_c_PyErr_SyntaxLocationObject_L1924_thm },
  { id := "c-wp-Python-errors-c-PyErr-ProgramText-L2047"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_ProgramText"]
    statement := "PyErr_ProgramText satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/errors.c:2047-2061"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_ProgramText_L2047_spec
    thm := some ``c_Python_errors_c_PyErr_ProgramText_L2047_thm },
  { id := "c-wp-Python-errors-c-PyErr-ProgramTextObject-L2101"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_ProgramTextObject"]
    statement := "PyErr_ProgramTextObject satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:2101-2104"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_ProgramTextObject_L2101_spec
    thm := some ``c_Python_errors_c_PyErr_ProgramTextObject_L2101_thm }
]

end PyLean.CWP.CWave12g
