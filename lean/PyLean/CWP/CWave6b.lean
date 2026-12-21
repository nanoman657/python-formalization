import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave6b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_io/fileio.c:712-728` (`new_buffersize`). -/
def c_Modules__io_fileio_c_new_buffersize_L712_fn : CFunc :=
  { name := "new_buffersize"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 712
    lineEnd := 728
    params := ["self", "currentsize"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .gt (.var "currentsize") (.int 65536)) (.assignLocal "addend" (.binop .shr (.var "currentsize") (.int 3))) (.assignLocal "addend" (.binop .add (.int 256) (.var "currentsize")))) (.seq (.ifElse (.binop .lt (.var "addend") (.int 8192)) (.assignLocal "addend" (.int 8192)) .nop) (.ret (.binop .add (.var "addend") (.var "currentsize")))))) }

def c_Modules__io_fileio_c_new_buffersize_L712_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_currentsize : CVal),
    (((evalBinOp .gt a_currentsize (.int 65536))).truthy = true → ((evalBinOp .lt (evalBinOp .shr a_currentsize (.int 3)) (.int 8192))).truthy = true → (callCFuncRet c_Modules__io_fileio_c_new_buffersize_L712_fn [a_self, a_currentsize] h = (evalBinOp .add (.int 8192) a_currentsize))) ∧
    (((evalBinOp .gt a_currentsize (.int 65536))).truthy = true → ((evalBinOp .lt (evalBinOp .shr a_currentsize (.int 3)) (.int 8192))).truthy = false → (callCFuncRet c_Modules__io_fileio_c_new_buffersize_L712_fn [a_self, a_currentsize] h = (evalBinOp .add (evalBinOp .shr a_currentsize (.int 3)) a_currentsize))) ∧
    (((evalBinOp .gt a_currentsize (.int 65536))).truthy = false → ((evalBinOp .lt (evalBinOp .add (.int 256) a_currentsize) (.int 8192))).truthy = true → (callCFuncRet c_Modules__io_fileio_c_new_buffersize_L712_fn [a_self, a_currentsize] h = (evalBinOp .add (.int 8192) a_currentsize))) ∧
    (((evalBinOp .gt a_currentsize (.int 65536))).truthy = false → ((evalBinOp .lt (evalBinOp .add (.int 256) a_currentsize) (.int 8192))).truthy = false → (callCFuncRet c_Modules__io_fileio_c_new_buffersize_L712_fn [a_self, a_currentsize] h = (evalBinOp .add (evalBinOp .add (.int 256) a_currentsize) a_currentsize)))

theorem c_Modules__io_fileio_c_new_buffersize_L712_thm : c_Modules__io_fileio_c_new_buffersize_L712_spec := by unfold c_Modules__io_fileio_c_new_buffersize_L712_spec c_Modules__io_fileio_c_new_buffersize_L712_fn; c_wp

/-- Mirror of `Modules/_io/fileio.c:1040-1047` (`_io_FileIO_seek_impl`). -/
def c_Modules__io_fileio_c__io_FileIO_seek_impl_L1040_fn : CFunc :=
  { name := "_io_FileIO_seek_impl"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 1040
    lineEnd := 1047
    params := ["self", "pos", "whence"]
    body := (.seq (.ifElse (.binop .lt (.field (.var "self") "fd") (.int 0)) (.ret (.call "err_closed" [])) .nop) (.ret (.call "portable_lseek" [(.var "self"), (.var "pos"), (.var "whence"), (.int 0)]))) }

def c_Modules__io_fileio_c__io_FileIO_seek_impl_L1040_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_pos : CVal) (a_whence : CVal),
    (((evalBinOp .lt (h.fields o_self "fd") (.int 0))).truthy = true → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_seek_impl_L1040_fn [(.ptr o_self), a_pos, a_whence] h = (defaultCEnv "err_closed" [] h).1)) ∧
    (((evalBinOp .lt (h.fields o_self "fd") (.int 0))).truthy = false → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_seek_impl_L1040_fn [(.ptr o_self), a_pos, a_whence] h = (defaultCEnv "portable_lseek" [(.ptr o_self), a_pos, a_whence, (.int 0)] h).1))

theorem c_Modules__io_fileio_c__io_FileIO_seek_impl_L1040_thm : c_Modules__io_fileio_c__io_FileIO_seek_impl_L1040_spec := by unfold c_Modules__io_fileio_c__io_FileIO_seek_impl_L1040_spec c_Modules__io_fileio_c__io_FileIO_seek_impl_L1040_fn; c_wp

/-- Mirror of `Modules/_io/fileio.c:1058-1065` (`_io_FileIO_tell_impl`). -/
def c_Modules__io_fileio_c__io_FileIO_tell_impl_L1058_fn : CFunc :=
  { name := "_io_FileIO_tell_impl"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 1058
    lineEnd := 1065
    params := ["self"]
    body := (.seq (.ifElse (.binop .lt (.field (.var "self") "fd") (.int 0)) (.ret (.call "err_closed" [])) .nop) (.ret (.call "portable_lseek" [(.var "self"), (.int 0), (.int 1), (.int 0)]))) }

def c_Modules__io_fileio_c__io_FileIO_tell_impl_L1058_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .lt (h.fields o_self "fd") (.int 0))).truthy = true → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_tell_impl_L1058_fn [(.ptr o_self)] h = (defaultCEnv "err_closed" [] h).1)) ∧
    (((evalBinOp .lt (h.fields o_self "fd") (.int 0))).truthy = false → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_tell_impl_L1058_fn [(.ptr o_self)] h = (defaultCEnv "portable_lseek" [(.ptr o_self), (.int 0), (.int 1), (.int 0)] h).1))

theorem c_Modules__io_fileio_c__io_FileIO_tell_impl_L1058_thm : c_Modules__io_fileio_c__io_FileIO_tell_impl_L1058_spec := by unfold c_Modules__io_fileio_c__io_FileIO_tell_impl_L1058_spec c_Modules__io_fileio_c__io_FileIO_tell_impl_L1058_fn; c_wp

/-- Mirror of `Modules/_io/fileio.c:1223-1236` (`_io_FileIO_isatty_impl`). -/
def c_Modules__io_fileio_c__io_FileIO_isatty_impl_L1223_fn : CFunc :=
  { name := "_io_FileIO_isatty_impl"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 1223
    lineEnd := 1236
    params := ["self"]
    body := (.seq (.ifElse (.binop .lt (.field (.var "self") "fd") (.int 0)) (.ret (.call "err_closed" [])) .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "res" "isatty" [(.field (.var "self") "fd")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.ret (.call "PyBool_FromLong" [(.var "res")])))) }

def c_Modules__io_fileio_c__io_FileIO_isatty_impl_L1223_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .lt (h.fields o_self "fd") (.int 0))).truthy = true → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_isatty_impl_L1223_fn [(.ptr o_self)] h = (defaultCEnv "err_closed" [] h).1)) ∧
    (((evalBinOp .lt (h.fields o_self "fd") (.int 0))).truthy = false → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_isatty_impl_L1223_fn [(.ptr o_self)] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "isatty" [((defaultCEnv "PyEval_SaveThread" [] h).2.fields o_self "fd")] (defaultCEnv "PyEval_SaveThread" [] h).2).1] (defaultCEnv "PyEval_RestoreThread" [(defaultCEnv "PyEval_SaveThread" [] h).1] (defaultCEnv "isatty" [((defaultCEnv "PyEval_SaveThread" [] h).2.fields o_self "fd")] (defaultCEnv "PyEval_SaveThread" [] h).2).2).2).1))

theorem c_Modules__io_fileio_c__io_FileIO_isatty_impl_L1223_thm : c_Modules__io_fileio_c__io_FileIO_isatty_impl_L1223_spec := by unfold c_Modules__io_fileio_c__io_FileIO_isatty_impl_L1223_spec c_Modules__io_fileio_c__io_FileIO_isatty_impl_L1223_fn; c_wp

/-- Mirror of `Modules/_io/fileio.c:1281-1285` (`fileio_get_closed`). -/
def c_Modules__io_fileio_c_fileio_get_closed_L1281_fn : CFunc :=
  { name := "fileio_get_closed"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 1281
    lineEnd := 1285
    params := ["op", "closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyBool_FromLong" [(.binop .lt (.field (.var "self") "fd") (.int 0))]))) }

def c_Modules__io_fileio_c_fileio_get_closed_L1281_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_closure : CVal),
    callCFuncRet c_Modules__io_fileio_c_fileio_get_closed_L1281_fn [(.ptr o_op), a_closure] h = (defaultCEnv "PyBool_FromLong" [(evalBinOp .lt (h.fields o_op "fd") (.int 0))] h).1

theorem c_Modules__io_fileio_c_fileio_get_closed_L1281_thm : c_Modules__io_fileio_c_fileio_get_closed_L1281_spec := by unfold c_Modules__io_fileio_c_fileio_get_closed_L1281_spec c_Modules__io_fileio_c_fileio_get_closed_L1281_fn; c_wp

/-- Mirror of `Modules/_io/fileio.c:1288-1292` (`fileio_get_closefd`). -/
def c_Modules__io_fileio_c_fileio_get_closefd_L1288_fn : CFunc :=
  { name := "fileio_get_closefd"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 1288
    lineEnd := 1292
    params := ["op", "closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyBool_FromLong" [(.field (.var "self") "closefd")]))) }

def c_Modules__io_fileio_c_fileio_get_closefd_L1288_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_closure : CVal),
    callCFuncRet c_Modules__io_fileio_c_fileio_get_closefd_L1288_fn [(.ptr o_op), a_closure] h = (defaultCEnv "PyBool_FromLong" [(h.fields o_op "closefd")] h).1

theorem c_Modules__io_fileio_c_fileio_get_closefd_L1288_thm : c_Modules__io_fileio_c_fileio_get_closefd_L1288_spec := by unfold c_Modules__io_fileio_c_fileio_get_closefd_L1288_spec c_Modules__io_fileio_c_fileio_get_closefd_L1288_fn; c_wp

/-- Mirror of `Modules/_io/fileio.c:1295-1299` (`fileio_get_mode`). -/
def c_Modules__io_fileio_c_fileio_get_mode_L1295_fn : CFunc :=
  { name := "fileio_get_mode"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 1295
    lineEnd := 1299
    params := ["op", "closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyUnicode_FromString" [(.call "mode_string" [(.var "self")])]))) }

def c_Modules__io_fileio_c_fileio_get_mode_L1295_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_closure : CVal),
    callCFuncRet c_Modules__io_fileio_c_fileio_get_mode_L1295_fn [a_op, a_closure] h = (defaultCEnv "PyUnicode_FromString" [(defaultCEnv "mode_string" [a_op] h).1] (defaultCEnv "mode_string" [a_op] h).2).1

theorem c_Modules__io_fileio_c_fileio_get_mode_L1295_thm : c_Modules__io_fileio_c_fileio_get_mode_L1295_spec := by unfold c_Modules__io_fileio_c_fileio_get_mode_L1295_spec c_Modules__io_fileio_c_fileio_get_mode_L1295_fn; c_wp

/-- Mirror of `Modules/main.c:885-893` (`Py_BytesMain`). -/
def c_Modules_main_c_Py_BytesMain_L885_fn : CFunc :=
  { name := "Py_BytesMain"
    pyFile := "Modules/main.c"
    lineStart := 885
    lineEnd := 893
    params := ["argc", "argv"]
    body := (.seq (.assignLocal "args" (.opaque "init_list" [(.var "argc"), (.int 1), (.var "argv"), (.int 0)])) (.ret (.call "pymain_main" [(.unop .addr (.var "args"))]))) }

def c_Modules_main_c_Py_BytesMain_L885_spec : Prop :=
  ∀ (h : CHeap) (a_argc : CVal) (a_argv : CVal),
    callCFuncRet c_Modules_main_c_Py_BytesMain_L885_fn [a_argc, a_argv] h = (defaultCEnv "pymain_main" [(evalUnOp .addr (.opaque "init_list" [a_argc, (.int 1), a_argv, (.int 0)]))] h).1

theorem c_Modules_main_c_Py_BytesMain_L885_thm : c_Modules_main_c_Py_BytesMain_L885_spec := by unfold c_Modules_main_c_Py_BytesMain_L885_spec c_Modules_main_c_Py_BytesMain_L885_fn; c_wp

/-- Mirror of `Python/assemble.c:30-36` (`same_location`). -/
def c_Python_assemble_c_same_location_L30_fn : CFunc :=
  { name := "same_location"
    pyFile := "Python/assemble.c"
    lineStart := 30
    lineEnd := 36
    params := ["a", "b"]
    body := (.ret (.binop .and (.binop .and (.binop .and (.binop .eq (.field (.var "a") "lineno") (.field (.var "b") "lineno")) (.binop .eq (.field (.var "a") "end_lineno") (.field (.var "b") "end_lineno"))) (.binop .eq (.field (.var "a") "col_offset") (.field (.var "b") "col_offset"))) (.binop .eq (.field (.var "a") "end_col_offset") (.field (.var "b") "end_col_offset")))) }

def c_Python_assemble_c_same_location_L30_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat) (o_b : Nat),
    callCFuncRet c_Python_assemble_c_same_location_L30_fn [(.ptr o_a), (.ptr o_b)] h = (evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .eq (h.fields o_a "lineno") (h.fields o_b "lineno")) (evalBinOp .eq (h.fields o_a "end_lineno") (h.fields o_b "end_lineno"))) (evalBinOp .eq (h.fields o_a "col_offset") (h.fields o_b "col_offset"))) (evalBinOp .eq (h.fields o_a "end_col_offset") (h.fields o_b "end_col_offset")))

theorem c_Python_assemble_c_same_location_L30_thm : c_Python_assemble_c_same_location_L30_spec := by unfold c_Python_assemble_c_same_location_L30_spec c_Python_assemble_c_same_location_L30_fn; c_wp

/-- Mirror of `Python/assemble.c:98-101` (`write_except_byte`). -/
def c_Python_assemble_c_write_except_byte_L98_fn : CFunc :=
  { name := "write_except_byte"
    pyFile := "Python/assemble.c"
    lineStart := 98
    lineEnd := 101
    params := ["a", "byte"]
    body := (.seq (.callAssign "p" "__cwp_PyBytes_AS_STRING" [(.field (.var "a") "a_except_table")]) (.assignIndex (.var "p") (.binop .add (.field (.var "a") "a_except_table_off") (.int 1)) (.var "byte"))) }

def c_Python_assemble_c_write_except_byte_L98_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat) (a_byte : CVal),
    (callCFuncHeap c_Python_assemble_c_write_except_byte_L98_fn [(.ptr o_a), a_byte] h).fields = ((match (defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_a "a_except_table")] h).1, (evalBinOp .add ((defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_a "a_except_table")] h).2.fields o_a "a_except_table_off") (.int 1)) with | CVal.ptr o, CVal.int i => (defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_a "a_except_table")] h).2.setArr o i a_byte | _, _ => (defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_a "a_except_table")] h).2)).fields ∧
    (callCFuncHeap c_Python_assemble_c_write_except_byte_L98_fn [(.ptr o_a), a_byte] h).exc = ((match (defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_a "a_except_table")] h).1, (evalBinOp .add ((defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_a "a_except_table")] h).2.fields o_a "a_except_table_off") (.int 1)) with | CVal.ptr o, CVal.int i => (defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_a "a_except_table")] h).2.setArr o i a_byte | _, _ => (defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_a "a_except_table")] h).2)).exc

theorem c_Python_assemble_c_write_except_byte_L98_thm : c_Python_assemble_c_write_except_byte_L98_spec := by unfold c_Python_assemble_c_write_except_byte_L98_spec c_Python_assemble_c_write_except_byte_L98_fn; c_wp

/-- Mirror of `Python/assemble.c:196-200` (`write_location_byte`). -/
def c_Python_assemble_c_write_location_byte_L196_fn : CFunc :=
  { name := "write_location_byte"
    pyFile := "Python/assemble.c"
    lineStart := 196
    lineEnd := 200
    params := ["a", "val"]
    body := (.seq (.assignIndex (.call "__cwp_PyBytes_AS_STRING" [(.field (.var "a") "a_linetable")]) (.field (.var "a") "a_location_off") (.binop .band (.var "val") (.int 255))) (.assignField (.var "a") "a_location_off" (.binop .add (.field (.var "a") "a_location_off") (.int 1)))) }

def c_Python_assemble_c_write_location_byte_L196_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat) (a_val : CVal),
    (callCFuncHeap c_Python_assemble_c_write_location_byte_L196_fn [(.ptr o_a), a_val] h).fields = (((match (defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_a "a_linetable")] h).1, (h.fields o_a "a_location_off") with | CVal.ptr o, CVal.int i => h.setArr o i (evalBinOp .band a_val (.int 255)) | _, _ => h).setField o_a "a_location_off" (evalBinOp .add ((match (defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_a "a_linetable")] h).1, (h.fields o_a "a_location_off") with | CVal.ptr o, CVal.int i => h.setArr o i (evalBinOp .band a_val (.int 255)) | _, _ => h).fields o_a "a_location_off") (.int 1)))).fields ∧
    (callCFuncHeap c_Python_assemble_c_write_location_byte_L196_fn [(.ptr o_a), a_val] h).exc = (((match (defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_a "a_linetable")] h).1, (h.fields o_a "a_location_off") with | CVal.ptr o, CVal.int i => h.setArr o i (evalBinOp .band a_val (.int 255)) | _, _ => h).setField o_a "a_location_off" (evalBinOp .add ((match (defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_a "a_linetable")] h).1, (h.fields o_a "a_location_off") with | CVal.ptr o, CVal.int i => h.setArr o i (evalBinOp .band a_val (.int 255)) | _, _ => h).fields o_a "a_location_off") (.int 1)))).exc

theorem c_Python_assemble_c_write_location_byte_L196_thm : c_Python_assemble_c_write_location_byte_L196_spec := by unfold c_Python_assemble_c_write_location_byte_L196_spec c_Python_assemble_c_write_location_byte_L196_fn; c_wp

/-- Mirror of `Python/assemble.c:204-208` (`location_pointer`). -/
def c_Python_assemble_c_location_pointer_L204_fn : CFunc :=
  { name := "location_pointer"
    pyFile := "Python/assemble.c"
    lineStart := 204
    lineEnd := 208
    params := ["a"]
    body := (.ret (.binop .add (.call "__cwp_PyBytes_AS_STRING" [(.field (.var "a") "a_linetable")]) (.field (.var "a") "a_location_off"))) }

def c_Python_assemble_c_location_pointer_L204_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat),
    callCFuncRet c_Python_assemble_c_location_pointer_L204_fn [(.ptr o_a)] h = (evalBinOp .add (defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_a "a_linetable")] h).1 ((defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_a "a_linetable")] h).2.fields o_a "a_location_off"))

theorem c_Python_assemble_c_location_pointer_L204_thm : c_Python_assemble_c_location_pointer_L204_spec := by unfold c_Python_assemble_c_location_pointer_L204_spec c_Python_assemble_c_location_pointer_L204_fn; c_wp

/-- Mirror of `Python/assemble.c:211-215` (`write_location_first_byte`). -/
def c_Python_assemble_c_write_location_first_byte_L211_fn : CFunc :=
  { name := "write_location_first_byte"
    pyFile := "Python/assemble.c"
    lineStart := 211
    lineEnd := 215
    params := ["a", "code", "length"]
    body := (.assignField (.var "a") "a_location_off" (.binop .add (.field (.var "a") "a_location_off") (.call "write_location_entry_start" [(.call "location_pointer" [(.var "a")]), (.var "code"), (.var "length")]))) }

def c_Python_assemble_c_write_location_first_byte_L211_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat) (a_code : CVal) (a_length : CVal),
    (callCFuncHeap c_Python_assemble_c_write_location_first_byte_L211_fn [(.ptr o_a), a_code, a_length] h).fields o_a "a_location_off" = (evalBinOp .add (h.fields o_a "a_location_off") (defaultCEnv "write_location_entry_start" [(defaultCEnv "location_pointer" [(.ptr o_a)] h).1, a_code, a_length] (defaultCEnv "location_pointer" [(.ptr o_a)] h).2).1) ∧
    (∀ f' : String, f' ≠ "a_location_off" → (callCFuncHeap c_Python_assemble_c_write_location_first_byte_L211_fn [(.ptr o_a), a_code, a_length] h).fields o_a f' = h.fields o_a f')

theorem c_Python_assemble_c_write_location_first_byte_L211_thm : c_Python_assemble_c_write_location_first_byte_L211_spec := by unfold c_Python_assemble_c_write_location_first_byte_L211_spec c_Python_assemble_c_write_location_first_byte_L211_fn; c_wp

/-- Mirror of `Python/assemble.c:218-222` (`write_location_varint`). -/
def c_Python_assemble_c_write_location_varint_L218_fn : CFunc :=
  { name := "write_location_varint"
    pyFile := "Python/assemble.c"
    lineStart := 218
    lineEnd := 222
    params := ["a", "val"]
    body := (.seq (.callAssign "ptr" "location_pointer" [(.var "a")]) (.assignField (.var "a") "a_location_off" (.binop .add (.field (.var "a") "a_location_off") (.call "write_varint" [(.var "ptr"), (.var "val")])))) }

def c_Python_assemble_c_write_location_varint_L218_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat) (a_val : CVal),
    (callCFuncHeap c_Python_assemble_c_write_location_varint_L218_fn [(.ptr o_a), a_val] h).fields = (((defaultCEnv "write_varint" [(defaultCEnv "location_pointer" [(.ptr o_a)] h).1, a_val] (defaultCEnv "location_pointer" [(.ptr o_a)] h).2).2.setField o_a "a_location_off" (evalBinOp .add ((defaultCEnv "location_pointer" [(.ptr o_a)] h).2.fields o_a "a_location_off") (defaultCEnv "write_varint" [(defaultCEnv "location_pointer" [(.ptr o_a)] h).1, a_val] (defaultCEnv "location_pointer" [(.ptr o_a)] h).2).1))).fields ∧
    (callCFuncHeap c_Python_assemble_c_write_location_varint_L218_fn [(.ptr o_a), a_val] h).exc = (((defaultCEnv "write_varint" [(defaultCEnv "location_pointer" [(.ptr o_a)] h).1, a_val] (defaultCEnv "location_pointer" [(.ptr o_a)] h).2).2.setField o_a "a_location_off" (evalBinOp .add ((defaultCEnv "location_pointer" [(.ptr o_a)] h).2.fields o_a "a_location_off") (defaultCEnv "write_varint" [(defaultCEnv "location_pointer" [(.ptr o_a)] h).1, a_val] (defaultCEnv "location_pointer" [(.ptr o_a)] h).2).1))).exc

theorem c_Python_assemble_c_write_location_varint_L218_thm : c_Python_assemble_c_write_location_varint_L218_spec := by unfold c_Python_assemble_c_write_location_varint_L218_spec c_Python_assemble_c_write_location_varint_L218_fn; c_wp

/-- Mirror of `Python/assemble.c:226-230` (`write_location_signed_varint`). -/
def c_Python_assemble_c_write_location_signed_varint_L226_fn : CFunc :=
  { name := "write_location_signed_varint"
    pyFile := "Python/assemble.c"
    lineStart := 226
    lineEnd := 230
    params := ["a", "val"]
    body := (.seq (.callAssign "ptr" "location_pointer" [(.var "a")]) (.assignField (.var "a") "a_location_off" (.binop .add (.field (.var "a") "a_location_off") (.call "write_signed_varint" [(.var "ptr"), (.var "val")])))) }

def c_Python_assemble_c_write_location_signed_varint_L226_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat) (a_val : CVal),
    (callCFuncHeap c_Python_assemble_c_write_location_signed_varint_L226_fn [(.ptr o_a), a_val] h).fields = (((defaultCEnv "write_signed_varint" [(defaultCEnv "location_pointer" [(.ptr o_a)] h).1, a_val] (defaultCEnv "location_pointer" [(.ptr o_a)] h).2).2.setField o_a "a_location_off" (evalBinOp .add ((defaultCEnv "location_pointer" [(.ptr o_a)] h).2.fields o_a "a_location_off") (defaultCEnv "write_signed_varint" [(defaultCEnv "location_pointer" [(.ptr o_a)] h).1, a_val] (defaultCEnv "location_pointer" [(.ptr o_a)] h).2).1))).fields ∧
    (callCFuncHeap c_Python_assemble_c_write_location_signed_varint_L226_fn [(.ptr o_a), a_val] h).exc = (((defaultCEnv "write_signed_varint" [(defaultCEnv "location_pointer" [(.ptr o_a)] h).1, a_val] (defaultCEnv "location_pointer" [(.ptr o_a)] h).2).2.setField o_a "a_location_off" (evalBinOp .add ((defaultCEnv "location_pointer" [(.ptr o_a)] h).2.fields o_a "a_location_off") (defaultCEnv "write_signed_varint" [(defaultCEnv "location_pointer" [(.ptr o_a)] h).1, a_val] (defaultCEnv "location_pointer" [(.ptr o_a)] h).2).1))).exc

theorem c_Python_assemble_c_write_location_signed_varint_L226_thm : c_Python_assemble_c_write_location_signed_varint_L226_spec := by unfold c_Python_assemble_c_write_location_signed_varint_L226_spec c_Python_assemble_c_write_location_signed_varint_L226_fn; c_wp

/-- Mirror of `Python/assemble.c:233-243` (`write_location_info_short_form`). -/
def c_Python_assemble_c_write_location_info_short_form_L233_fn : CFunc :=
  { name := "write_location_info_short_form"
    pyFile := "Python/assemble.c"
    lineStart := 233
    lineEnd := 243
    params := ["a", "length", "column", "end_column"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .gt (.var "length") (.int 0)) (.binop .le (.var "length") (.int 8)))])) (.seq (.assignLocal "column_low_bits" (.binop .band (.var "column") (.int 7))) (.seq (.assignLocal "column_group" (.binop .shr (.var "column") (.int 3))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "column") (.int 80))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "end_column") (.var "column"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.binop .sub (.var "end_column") (.var "column")) (.int 16))])) (.seq (.exprStmt (.call "write_location_first_byte" [(.var "a"), (.binop .add (.var "PY_CODE_LOCATION_INFO_SHORT0") (.var "column_group")), (.var "length")])) (.exprStmt (.call "write_location_byte" [(.var "a"), (.binop .bor (.binop .shl (.var "column_low_bits") (.int 4)) (.binop .sub (.var "end_column") (.var "column")))]))))))))) }

def c_Python_assemble_c_write_location_info_short_form_L233_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_length : CVal) (a_column : CVal) (a_end_column : CVal),
    (callCFuncHeap c_Python_assemble_c_write_location_info_short_form_L233_fn [a_a, a_length, a_column, a_end_column] h).fields = ((defaultCEnv "write_location_byte" [a_a, (evalBinOp .bor (evalBinOp .shl (evalBinOp .band a_column (.int 7)) (.int 4)) (evalBinOp .sub a_end_column a_column))] (defaultCEnv "write_location_first_byte" [a_a, (evalBinOp .add .null (evalBinOp .shr a_column (.int 3))), a_length] h).2).2).fields ∧
    (callCFuncHeap c_Python_assemble_c_write_location_info_short_form_L233_fn [a_a, a_length, a_column, a_end_column] h).exc = ((defaultCEnv "write_location_byte" [a_a, (evalBinOp .bor (evalBinOp .shl (evalBinOp .band a_column (.int 7)) (.int 4)) (evalBinOp .sub a_end_column a_column))] (defaultCEnv "write_location_first_byte" [a_a, (evalBinOp .add .null (evalBinOp .shr a_column (.int 3))), a_length] h).2).2).exc

theorem c_Python_assemble_c_write_location_info_short_form_L233_thm : c_Python_assemble_c_write_location_info_short_form_L233_spec := by unfold c_Python_assemble_c_write_location_info_short_form_L233_spec c_Python_assemble_c_write_location_info_short_form_L233_fn; c_wp

/-- Mirror of `Python/assemble.c:246-255` (`write_location_info_oneline_form`). -/
def c_Python_assemble_c_write_location_info_oneline_form_L246_fn : CFunc :=
  { name := "write_location_info_oneline_form"
    pyFile := "Python/assemble.c"
    lineStart := 246
    lineEnd := 255
    params := ["a", "length", "line_delta", "column", "end_column"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .gt (.var "length") (.int 0)) (.binop .le (.var "length") (.int 8)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ge (.var "line_delta") (.int 0)) (.binop .lt (.var "line_delta") (.int 3)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "column") (.int 128))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "end_column") (.int 128))])) (.seq (.exprStmt (.call "write_location_first_byte" [(.var "a"), (.binop .add (.var "PY_CODE_LOCATION_INFO_ONE_LINE0") (.var "line_delta")), (.var "length")])) (.seq (.exprStmt (.call "write_location_byte" [(.var "a"), (.var "column")])) (.exprStmt (.call "write_location_byte" [(.var "a"), (.var "end_column")])))))))) }

def c_Python_assemble_c_write_location_info_oneline_form_L246_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_length : CVal) (a_line_delta : CVal) (a_column : CVal) (a_end_column : CVal),
    (callCFuncHeap c_Python_assemble_c_write_location_info_oneline_form_L246_fn [a_a, a_length, a_line_delta, a_column, a_end_column] h).fields = ((defaultCEnv "write_location_byte" [a_a, a_end_column] (defaultCEnv "write_location_byte" [a_a, a_column] (defaultCEnv "write_location_first_byte" [a_a, (evalBinOp .add .null a_line_delta), a_length] h).2).2).2).fields ∧
    (callCFuncHeap c_Python_assemble_c_write_location_info_oneline_form_L246_fn [a_a, a_length, a_line_delta, a_column, a_end_column] h).exc = ((defaultCEnv "write_location_byte" [a_a, a_end_column] (defaultCEnv "write_location_byte" [a_a, a_column] (defaultCEnv "write_location_first_byte" [a_a, (evalBinOp .add .null a_line_delta), a_length] h).2).2).2).exc

theorem c_Python_assemble_c_write_location_info_oneline_form_L246_thm : c_Python_assemble_c_write_location_info_oneline_form_L246_spec := by unfold c_Python_assemble_c_write_location_info_oneline_form_L246_spec c_Python_assemble_c_write_location_info_oneline_form_L246_fn; c_wp

/-- Mirror of `Python/assemble.c:270-273` (`write_location_info_none`). -/
def c_Python_assemble_c_write_location_info_none_L270_fn : CFunc :=
  { name := "write_location_info_none"
    pyFile := "Python/assemble.c"
    lineStart := 270
    lineEnd := 273
    params := ["a", "length"]
    body := (.exprStmt (.call "write_location_first_byte" [(.var "a"), (.var "PY_CODE_LOCATION_INFO_NONE"), (.var "length")])) }

def c_Python_assemble_c_write_location_info_none_L270_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_length : CVal),
    (callCFuncHeap c_Python_assemble_c_write_location_info_none_L270_fn [a_a, a_length] h).fields = ((defaultCEnv "write_location_first_byte" [a_a, .null, a_length] h).2).fields ∧
    (callCFuncHeap c_Python_assemble_c_write_location_info_none_L270_fn [a_a, a_length] h).exc = ((defaultCEnv "write_location_first_byte" [a_a, .null, a_length] h).2).exc

theorem c_Python_assemble_c_write_location_info_none_L270_thm : c_Python_assemble_c_write_location_info_none_L270_spec := by unfold c_Python_assemble_c_write_location_info_none_L270_spec c_Python_assemble_c_write_location_info_none_L270_fn; c_wp

/-- Mirror of `Python/assemble.c:276-280` (`write_location_info_no_column`). -/
def c_Python_assemble_c_write_location_info_no_column_L276_fn : CFunc :=
  { name := "write_location_info_no_column"
    pyFile := "Python/assemble.c"
    lineStart := 276
    lineEnd := 280
    params := ["a", "length", "line_delta"]
    body := (.seq (.exprStmt (.call "write_location_first_byte" [(.var "a"), (.var "PY_CODE_LOCATION_INFO_NO_COLUMNS"), (.var "length")])) (.exprStmt (.call "write_location_signed_varint" [(.var "a"), (.var "line_delta")]))) }

def c_Python_assemble_c_write_location_info_no_column_L276_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_length : CVal) (a_line_delta : CVal),
    (callCFuncHeap c_Python_assemble_c_write_location_info_no_column_L276_fn [a_a, a_length, a_line_delta] h).fields = ((defaultCEnv "write_location_signed_varint" [a_a, a_line_delta] (defaultCEnv "write_location_first_byte" [a_a, .null, a_length] h).2).2).fields ∧
    (callCFuncHeap c_Python_assemble_c_write_location_info_no_column_L276_fn [a_a, a_length, a_line_delta] h).exc = ((defaultCEnv "write_location_signed_varint" [a_a, a_line_delta] (defaultCEnv "write_location_first_byte" [a_a, .null, a_length] h).2).2).exc

theorem c_Python_assemble_c_write_location_info_no_column_L276_thm : c_Python_assemble_c_write_location_info_no_column_L276_spec := by unfold c_Python_assemble_c_write_location_info_no_column_L276_spec c_Python_assemble_c_write_location_info_no_column_L276_fn; c_wp

/-- Mirror of `Modules/main.c:84-87` (`pymain_check_signals`). -/
def c_Modules_main_c_pymain_check_signals_L84_fn : CFunc :=
  { name := "pymain_check_signals"
    pyFile := "Modules/main.c"
    lineStart := 84
    lineEnd := 87
    params := []
    body := (.ret (.call "Py_MakePendingCalls" [])) }

def c_Modules_main_c_pymain_check_signals_L84_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules_main_c_pymain_check_signals_L84_fn [] h = (defaultCEnv "Py_MakePendingCalls" [] h).1

theorem c_Modules_main_c_pymain_check_signals_L84_thm : c_Modules_main_c_pymain_check_signals_L84_spec := by unfold c_Modules_main_c_pymain_check_signals_L84_spec c_Modules_main_c_pymain_check_signals_L84_fn; c_wp

/-- Mirror of `Modules/main.c:91-96` (`config_run_code`). -/
def c_Modules_main_c_config_run_code_L91_fn : CFunc :=
  { name := "config_run_code"
    pyFile := "Modules/main.c"
    lineStart := 91
    lineEnd := 96
    params := ["config"]
    body := (.ret (.binop .or (.binop .or (.binop .ne (.field (.var "config") "run_command") (.int 0)) (.binop .ne (.field (.var "config") "run_filename") (.int 0))) (.binop .ne (.field (.var "config") "run_module") (.int 0)))) }

def c_Modules_main_c_config_run_code_L91_spec : Prop :=
  ∀ (h : CHeap) (o_config : Nat),
    callCFuncRet c_Modules_main_c_config_run_code_L91_fn [(.ptr o_config)] h = (evalBinOp .or (evalBinOp .or (evalBinOp .ne (h.fields o_config "run_command") (.int 0)) (evalBinOp .ne (h.fields o_config "run_filename") (.int 0))) (evalBinOp .ne (h.fields o_config "run_module") (.int 0)))

theorem c_Modules_main_c_config_run_code_L91_thm : c_Modules_main_c_config_run_code_L91_spec := by unfold c_Modules_main_c_config_run_code_L91_spec c_Modules_main_c_config_run_code_L91_fn; c_wp

/-- Mirror of `Modules/main.c:101-104` (`stdin_is_interactive`). -/
def c_Modules_main_c_stdin_is_interactive_L101_fn : CFunc :=
  { name := "stdin_is_interactive"
    pyFile := "Modules/main.c"
    lineStart := 101
    lineEnd := 104
    params := ["config"]
    body := (.ret (.binop .or (.call "isatty" [(.call "fileno" [(.var "stdin")])]) (.field (.var "config") "interactive"))) }

def c_Modules_main_c_stdin_is_interactive_L101_spec : Prop :=
  ∀ (h : CHeap) (o_config : Nat),
    callCFuncRet c_Modules_main_c_stdin_is_interactive_L101_fn [(.ptr o_config)] h = (evalBinOp .or (defaultCEnv "isatty" [(defaultCEnv "fileno" [.null] h).1] (defaultCEnv "fileno" [.null] h).2).1 ((defaultCEnv "isatty" [(defaultCEnv "fileno" [.null] h).1] (defaultCEnv "fileno" [.null] h).2).2.fields o_config "interactive"))

theorem c_Modules_main_c_stdin_is_interactive_L101_thm : c_Modules_main_c_stdin_is_interactive_L101_spec := by unfold c_Modules_main_c_stdin_is_interactive_L101_spec c_Modules_main_c_stdin_is_interactive_L101_fn; c_wp

/-- Mirror of `Modules/main.c:109-119` (`pymain_err_print`). -/
def c_Modules_main_c_pymain_err_print_L109_fn : CFunc :=
  { name := "pymain_err_print"
    pyFile := "Modules/main.c"
    lineStart := 109
    lineEnd := 119
    params := ["exitcode_p"]
    body := (.seq (.ifElse (.call "_Py_HandleSystemExitAndKeyboardInterrupt" [(.unop .addr (.var "exitcode"))]) (.seq (.exprStmt (.var "exitcode")) (.ret (.int 1))) .nop) (.seq (.exprStmt (.call "PyErr_Print" [])) (.ret (.int 0)))) }

def c_Modules_main_c_pymain_err_print_L109_spec : Prop :=
  ∀ (h : CHeap) (a_exitcode_p : CVal),
    (((defaultCEnv "_Py_HandleSystemExitAndKeyboardInterrupt" [(evalUnOp .addr .null)] h).1).truthy = true → (callCFuncRet c_Modules_main_c_pymain_err_print_L109_fn [a_exitcode_p] h = (.int 1))) ∧
    (((defaultCEnv "_Py_HandleSystemExitAndKeyboardInterrupt" [(evalUnOp .addr .null)] h).1).truthy = false → (callCFuncRet c_Modules_main_c_pymain_err_print_L109_fn [a_exitcode_p] h = (.int 0)))

theorem c_Modules_main_c_pymain_err_print_L109_thm : c_Modules_main_c_pymain_err_print_L109_spec := by unfold c_Modules_main_c_pymain_err_print_L109_spec c_Modules_main_c_pymain_err_print_L109_fn; c_wp

/-- Mirror of `Modules/main.c:123-128` (`pymain_exit_err_print`). -/
def c_Modules_main_c_pymain_exit_err_print_L123_fn : CFunc :=
  { name := "pymain_exit_err_print"
    pyFile := "Modules/main.c"
    lineStart := 123
    lineEnd := 128
    params := []
    body := (.seq (.assignLocal "exitcode" (.int 1)) (.seq (.exprStmt (.call "pymain_err_print" [(.unop .addr (.var "exitcode"))])) (.ret (.var "exitcode")))) }

def c_Modules_main_c_pymain_exit_err_print_L123_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules_main_c_pymain_exit_err_print_L123_fn [] h = (.int 1)

theorem c_Modules_main_c_pymain_exit_err_print_L123_thm : c_Modules_main_c_pymain_exit_err_print_L123_spec := by unfold c_Modules_main_c_pymain_exit_err_print_L123_spec c_Modules_main_c_pymain_exit_err_print_L123_fn; c_wp

/-- Mirror of `Modules/main.c:561-572` (`pymain_set_inspect`). -/
def c_Modules_main_c_pymain_set_inspect_L561_fn : CFunc :=
  { name := "pymain_set_inspect"
    pyFile := "Modules/main.c"
    lineStart := 561
    lineEnd := 572
    params := ["config", "inspect"]
    body := (.seq (.callAssign "value" "PyLong_FromLong" [(.var "inspect")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "value") (.int 0)) (.binop .lt (.call "PyConfig_Set" [(.str "inspect"), (.var "value")]) (.int 0))) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "Could not set the inspect flag\\n")])) (.exprStmt (.call "PyErr_Print" []))) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])]))) (.exprStmt (.call "Py_XDECREF" [(.var "value")])))) }

def c_Modules_main_c_pymain_set_inspect_L561_spec : Prop :=
  ∀ (h : CHeap) (a_config : CVal) (a_inspect : CVal),
    (((evalBinOp .or (evalBinOp .eq (defaultCEnv "PyLong_FromLong" [a_inspect] h).1 (.int 0)) (evalBinOp .lt (defaultCEnv "PyConfig_Set" [(.str "inspect"), (defaultCEnv "PyLong_FromLong" [a_inspect] h).1] (defaultCEnv "PyLong_FromLong" [a_inspect] h).2).1 (.int 0)))).truthy = true → ((callCFuncHeap c_Modules_main_c_pymain_set_inspect_L561_fn [a_config, a_inspect] h).fields = ((defaultCEnv "Py_XDECREF" [(defaultCEnv "PyLong_FromLong" [a_inspect] h).1] (defaultCEnv "PyErr_Print" [] (defaultCEnv "fprintf" [.null, (.str "Could not set the inspect flag\\n")] (defaultCEnv "PyConfig_Set" [(.str "inspect"), (defaultCEnv "PyLong_FromLong" [a_inspect] h).1] (defaultCEnv "PyLong_FromLong" [a_inspect] h).2).2).2).2).2).fields ∧ (callCFuncHeap c_Modules_main_c_pymain_set_inspect_L561_fn [a_config, a_inspect] h).exc = ((defaultCEnv "Py_XDECREF" [(defaultCEnv "PyLong_FromLong" [a_inspect] h).1] (defaultCEnv "PyErr_Print" [] (defaultCEnv "fprintf" [.null, (.str "Could not set the inspect flag\\n")] (defaultCEnv "PyConfig_Set" [(.str "inspect"), (defaultCEnv "PyLong_FromLong" [a_inspect] h).1] (defaultCEnv "PyLong_FromLong" [a_inspect] h).2).2).2).2).2).exc)) ∧
    (((evalBinOp .or (evalBinOp .eq (defaultCEnv "PyLong_FromLong" [a_inspect] h).1 (.int 0)) (evalBinOp .lt (defaultCEnv "PyConfig_Set" [(.str "inspect"), (defaultCEnv "PyLong_FromLong" [a_inspect] h).1] (defaultCEnv "PyLong_FromLong" [a_inspect] h).2).1 (.int 0)))).truthy = false → ((callCFuncHeap c_Modules_main_c_pymain_set_inspect_L561_fn [a_config, a_inspect] h).fields = ((defaultCEnv "Py_XDECREF" [(defaultCEnv "PyLong_FromLong" [a_inspect] h).1] (defaultCEnv "PyConfig_Set" [(.str "inspect"), (defaultCEnv "PyLong_FromLong" [a_inspect] h).1] (defaultCEnv "PyLong_FromLong" [a_inspect] h).2).2).2).fields ∧ (callCFuncHeap c_Modules_main_c_pymain_set_inspect_L561_fn [a_config, a_inspect] h).exc = ((defaultCEnv "Py_XDECREF" [(defaultCEnv "PyLong_FromLong" [a_inspect] h).1] (defaultCEnv "PyConfig_Set" [(.str "inspect"), (defaultCEnv "PyLong_FromLong" [a_inspect] h).1] (defaultCEnv "PyLong_FromLong" [a_inspect] h).2).2).2).exc))

theorem c_Modules_main_c_pymain_set_inspect_L561_thm : c_Modules_main_c_pymain_set_inspect_L561_spec := by unfold c_Modules_main_c_pymain_set_inspect_L561_spec c_Modules_main_c_pymain_set_inspect_L561_fn; c_wp

/-- Mirror of `Modules/main.c:616-633` (`pymain_run_stdin`). -/
def c_Modules_main_c_pymain_run_stdin_L616_fn : CFunc :=
  { name := "pymain_run_stdin"
    pyFile := "Modules/main.c"
    lineStart := 616
    lineEnd := 633
    params := ["config"]
    body := (.seq (.ifElse (.call "stdin_is_interactive" [(.var "config")]) (.seq (.exprStmt (.call "pymain_set_inspect" [(.var "config"), (.int 0)])) (.seq (.ifElse (.call "pymain_run_startup" [(.var "config"), (.unop .addr (.var "exitcode"))]) (.ret (.var "exitcode")) .nop) (.ifElse (.call "pymain_run_interactive_hook" [(.unop .addr (.var "exitcode"))]) (.ret (.var "exitcode")) .nop))) .nop) (.ret (.call "_pymain_run_repl" [(.var "config"), (.int 0)]))) }

def c_Modules_main_c_pymain_run_stdin_L616_spec : Prop :=
  ∀ (h : CHeap) (a_config : CVal),
    (((defaultCEnv "stdin_is_interactive" [a_config] h).1).truthy = true → ((defaultCEnv "pymain_run_startup" [a_config, (evalUnOp .addr .null)] (defaultCEnv "pymain_set_inspect" [a_config, (.int 0)] (defaultCEnv "stdin_is_interactive" [a_config] h).2).2).1).truthy = true → (callCFuncRet c_Modules_main_c_pymain_run_stdin_L616_fn [a_config] h = .null)) ∧
    (((defaultCEnv "stdin_is_interactive" [a_config] h).1).truthy = true → ((defaultCEnv "pymain_run_startup" [a_config, (evalUnOp .addr .null)] (defaultCEnv "pymain_set_inspect" [a_config, (.int 0)] (defaultCEnv "stdin_is_interactive" [a_config] h).2).2).1).truthy = false → ((defaultCEnv "pymain_run_interactive_hook" [(evalUnOp .addr .null)] (defaultCEnv "pymain_run_startup" [a_config, (evalUnOp .addr .null)] (defaultCEnv "pymain_set_inspect" [a_config, (.int 0)] (defaultCEnv "stdin_is_interactive" [a_config] h).2).2).2).1).truthy = true → (callCFuncRet c_Modules_main_c_pymain_run_stdin_L616_fn [a_config] h = .null)) ∧
    (((defaultCEnv "stdin_is_interactive" [a_config] h).1).truthy = true → ((defaultCEnv "pymain_run_startup" [a_config, (evalUnOp .addr .null)] (defaultCEnv "pymain_set_inspect" [a_config, (.int 0)] (defaultCEnv "stdin_is_interactive" [a_config] h).2).2).1).truthy = false → ((defaultCEnv "pymain_run_interactive_hook" [(evalUnOp .addr .null)] (defaultCEnv "pymain_run_startup" [a_config, (evalUnOp .addr .null)] (defaultCEnv "pymain_set_inspect" [a_config, (.int 0)] (defaultCEnv "stdin_is_interactive" [a_config] h).2).2).2).1).truthy = false → (callCFuncRet c_Modules_main_c_pymain_run_stdin_L616_fn [a_config] h = (defaultCEnv "_pymain_run_repl" [a_config, (.int 0)] (defaultCEnv "pymain_run_interactive_hook" [(evalUnOp .addr .null)] (defaultCEnv "pymain_run_startup" [a_config, (evalUnOp .addr .null)] (defaultCEnv "pymain_set_inspect" [a_config, (.int 0)] (defaultCEnv "stdin_is_interactive" [a_config] h).2).2).2).2).1)) ∧
    (((defaultCEnv "stdin_is_interactive" [a_config] h).1).truthy = false → (callCFuncRet c_Modules_main_c_pymain_run_stdin_L616_fn [a_config] h = (defaultCEnv "_pymain_run_repl" [a_config, (.int 0)] (defaultCEnv "stdin_is_interactive" [a_config] h).2).1))

theorem c_Modules_main_c_pymain_run_stdin_L616_thm : c_Modules_main_c_pymain_run_stdin_L616_spec := by unfold c_Modules_main_c_pymain_run_stdin_L616_spec c_Modules_main_c_pymain_run_stdin_L616_fn; c_wp

/-- Mirror of `Modules/main.c:778-789` (`pymain_free`). -/
def c_Modules_main_c_pymain_free_L778_fn : CFunc :=
  { name := "pymain_free"
    pyFile := "Modules/main.c"
    lineStart := 778
    lineEnd := 789
    params := []
    body := (.seq (.exprStmt (.call "_PyImport_Fini2" [])) (.seq (.exprStmt (.call "_PyPathConfig_ClearGlobal" [])) (.seq (.exprStmt (.call "_Py_ClearArgcArgv" [])) (.exprStmt (.call "_PyRuntime_Finalize" []))))) }

def c_Modules_main_c_pymain_free_L778_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Modules_main_c_pymain_free_L778_fn [] h).fields = ((defaultCEnv "_PyRuntime_Finalize" [] (defaultCEnv "_Py_ClearArgcArgv" [] (defaultCEnv "_PyPathConfig_ClearGlobal" [] (defaultCEnv "_PyImport_Fini2" [] h).2).2).2).2).fields ∧
    (callCFuncHeap c_Modules_main_c_pymain_free_L778_fn [] h).exc = ((defaultCEnv "_PyRuntime_Finalize" [] (defaultCEnv "_Py_ClearArgcArgv" [] (defaultCEnv "_PyPathConfig_ClearGlobal" [] (defaultCEnv "_PyImport_Fini2" [] h).2).2).2).2).exc

theorem c_Modules_main_c_pymain_free_L778_thm : c_Modules_main_c_pymain_free_L778_spec := by unfold c_Modules_main_c_pymain_free_L778_spec c_Modules_main_c_pymain_free_L778_fn; c_wp

/-- Mirror of `Modules/main.c:793-815` (`exit_sigint`). -/
def c_Modules_main_c_exit_sigint_L793_fn : CFunc :=
  { name := "exit_sigint"
    pyFile := "Modules/main.c"
    lineStart := 793
    lineEnd := 815
    params := []
    body := (.seq (.ifElse (.binop .eq (.call "PyOS_setsig" [(.int 2), (.int 0)]) (.unop .neg (.int 1))) (.exprStmt (.call "perror" [(.str "signal")])) (.exprStmt (.call "kill" [(.call "getpid" []), (.int 2)]))) (.ret (.binop .add (.int 2) (.int 128)))) }

def c_Modules_main_c_exit_sigint_L793_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyOS_setsig" [(.int 2), (.int 0)] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Modules_main_c_exit_sigint_L793_fn [] h = (evalBinOp .add (.int 2) (.int 128)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyOS_setsig" [(.int 2), (.int 0)] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Modules_main_c_exit_sigint_L793_fn [] h = (evalBinOp .add (.int 2) (.int 128))))

theorem c_Modules_main_c_exit_sigint_L793_thm : c_Modules_main_c_exit_sigint_L793_spec := by unfold c_Modules_main_c_exit_sigint_L793_spec c_Modules_main_c_exit_sigint_L793_fn; c_wp

/-- Mirror of `Modules/main.c:819-828` (`pymain_exit_error`). -/
def c_Modules_main_c_pymain_exit_error_L819_fn : CFunc :=
  { name := "pymain_exit_error"
    pyFile := "Modules/main.c"
    lineStart := 819
    lineEnd := 828
    params := ["status"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "status") "_type") (.var "_PyStatus_TYPE_EXIT")) (.exprStmt (.call "pymain_free" [])) .nop) (.exprStmt (.call "Py_ExitStatusException" [(.var "status")]))) }

def c_Modules_main_c_pymain_exit_error_L819_spec : Prop :=
  ∀ (h : CHeap) (o_status : Nat),
    (((evalBinOp .eq (h.fields o_status "_type") .null)).truthy = true → ((callCFuncHeap c_Modules_main_c_pymain_exit_error_L819_fn [(.ptr o_status)] h).fields = ((defaultCEnv "Py_ExitStatusException" [(.ptr o_status)] (defaultCEnv "pymain_free" [] h).2).2).fields ∧ (callCFuncHeap c_Modules_main_c_pymain_exit_error_L819_fn [(.ptr o_status)] h).exc = ((defaultCEnv "Py_ExitStatusException" [(.ptr o_status)] (defaultCEnv "pymain_free" [] h).2).2).exc)) ∧
    (((evalBinOp .eq (h.fields o_status "_type") .null)).truthy = false → ((callCFuncHeap c_Modules_main_c_pymain_exit_error_L819_fn [(.ptr o_status)] h).fields = ((defaultCEnv "Py_ExitStatusException" [(.ptr o_status)] h).2).fields ∧ (callCFuncHeap c_Modules_main_c_pymain_exit_error_L819_fn [(.ptr o_status)] h).exc = ((defaultCEnv "Py_ExitStatusException" [(.ptr o_status)] h).2).exc))

theorem c_Modules_main_c_pymain_exit_error_L819_thm : c_Modules_main_c_pymain_exit_error_L819_spec := by unfold c_Modules_main_c_pymain_exit_error_L819_spec c_Modules_main_c_pymain_exit_error_L819_fn; c_wp

/-- Mirror of `Modules/main.c:873-881` (`Py_Main`). -/
def c_Modules_main_c_Py_Main_L873_fn : CFunc :=
  { name := "Py_Main"
    pyFile := "Modules/main.c"
    lineStart := 873
    lineEnd := 881
    params := ["argc", "argv"]
    body := (.seq (.assignLocal "args" (.opaque "init_list" [(.var "argc"), (.int 0), (.int 0), (.var "argv")])) (.ret (.call "pymain_main" [(.unop .addr (.var "args"))]))) }

def c_Modules_main_c_Py_Main_L873_spec : Prop :=
  ∀ (h : CHeap) (a_argc : CVal) (a_argv : CVal),
    callCFuncRet c_Modules_main_c_Py_Main_L873_fn [a_argc, a_argv] h = (defaultCEnv "pymain_main" [(evalUnOp .addr (.opaque "init_list" [a_argc, (.int 0), (.int 0), a_argv]))] h).1

theorem c_Modules_main_c_Py_Main_L873_thm : c_Modules_main_c_Py_Main_L873_spec := by unfold c_Modules_main_c_Py_Main_L873_spec c_Modules_main_c_Py_Main_L873_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:535-541` (`_codecs_latin_1_decode_impl`). -/
def c_Modules__codecsmodule_c__codecs_latin_1_decode_impl_L535_fn : CFunc :=
  { name := "_codecs_latin_1_decode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 535
    lineEnd := 541
    params := ["module", "data", "errors"]
    body := (.seq (.callAssign "decoded" "PyUnicode_DecodeLatin1" [(.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "errors")]) (.ret (.call "codec_tuple" [(.var "decoded"), (.field (.var "data") "len")]))) }

def c_Modules__codecsmodule_c__codecs_latin_1_decode_impl_L535_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_data : Nat) (a_errors : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_latin_1_decode_impl_L535_fn [a_module, (.ptr o_data), a_errors] h = (defaultCEnv "codec_tuple" [(defaultCEnv "PyUnicode_DecodeLatin1" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors] h).1, ((defaultCEnv "PyUnicode_DecodeLatin1" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors] h).2.fields o_data "len")] (defaultCEnv "PyUnicode_DecodeLatin1" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors] h).2).1

theorem c_Modules__codecsmodule_c__codecs_latin_1_decode_impl_L535_thm : c_Modules__codecsmodule_c__codecs_latin_1_decode_impl_L535_spec := by unfold c_Modules__codecsmodule_c__codecs_latin_1_decode_impl_L535_spec c_Modules__codecsmodule_c__codecs_latin_1_decode_impl_L535_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:551-557` (`_codecs_ascii_decode_impl`). -/
def c_Modules__codecsmodule_c__codecs_ascii_decode_impl_L551_fn : CFunc :=
  { name := "_codecs_ascii_decode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 551
    lineEnd := 557
    params := ["module", "data", "errors"]
    body := (.seq (.callAssign "decoded" "PyUnicode_DecodeASCII" [(.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "errors")]) (.ret (.call "codec_tuple" [(.var "decoded"), (.field (.var "data") "len")]))) }

def c_Modules__codecsmodule_c__codecs_ascii_decode_impl_L551_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_data : Nat) (a_errors : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_ascii_decode_impl_L551_fn [a_module, (.ptr o_data), a_errors] h = (defaultCEnv "codec_tuple" [(defaultCEnv "PyUnicode_DecodeASCII" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors] h).1, ((defaultCEnv "PyUnicode_DecodeASCII" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors] h).2.fields o_data "len")] (defaultCEnv "PyUnicode_DecodeASCII" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors] h).2).1

theorem c_Modules__codecsmodule_c__codecs_ascii_decode_impl_L551_thm : c_Modules__codecsmodule_c__codecs_ascii_decode_impl_L551_spec := by unfold c_Modules__codecsmodule_c__codecs_ascii_decode_impl_L551_spec c_Modules__codecsmodule_c__codecs_ascii_decode_impl_L551_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:568-579` (`_codecs_charmap_decode_impl`). -/
def c_Modules__codecsmodule_c__codecs_charmap_decode_impl_L568_fn : CFunc :=
  { name := "_codecs_charmap_decode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 568
    lineEnd := 579
    params := ["module", "data", "errors", "mapping"]
    body := (.seq (.ifElse (.binop .eq (.var "mapping") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "mapping" (.int 0)) .nop) (.seq (.callAssign "decoded" "PyUnicode_DecodeCharmap" [(.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "mapping"), (.var "errors")]) (.ret (.call "codec_tuple" [(.var "decoded"), (.field (.var "data") "len")])))) }

def c_Modules__codecsmodule_c__codecs_charmap_decode_impl_L568_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_data : Nat) (a_errors : CVal) (a_mapping : CVal),
    (((evalBinOp .eq a_mapping (evalUnOp .addr (.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__codecsmodule_c__codecs_charmap_decode_impl_L568_fn [a_module, (.ptr o_data), a_errors, a_mapping] h = (defaultCEnv "codec_tuple" [(defaultCEnv "PyUnicode_DecodeCharmap" [(h.fields o_data "buf"), (h.fields o_data "len"), (.int 0), a_errors] h).1, ((defaultCEnv "PyUnicode_DecodeCharmap" [(h.fields o_data "buf"), (h.fields o_data "len"), (.int 0), a_errors] h).2.fields o_data "len")] (defaultCEnv "PyUnicode_DecodeCharmap" [(h.fields o_data "buf"), (h.fields o_data "len"), (.int 0), a_errors] h).2).1)) ∧
    (((evalBinOp .eq a_mapping (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → (callCFuncRet c_Modules__codecsmodule_c__codecs_charmap_decode_impl_L568_fn [a_module, (.ptr o_data), a_errors, a_mapping] h = (defaultCEnv "codec_tuple" [(defaultCEnv "PyUnicode_DecodeCharmap" [(h.fields o_data "buf"), (h.fields o_data "len"), a_mapping, a_errors] h).1, ((defaultCEnv "PyUnicode_DecodeCharmap" [(h.fields o_data "buf"), (h.fields o_data "len"), a_mapping, a_errors] h).2.fields o_data "len")] (defaultCEnv "PyUnicode_DecodeCharmap" [(h.fields o_data "buf"), (h.fields o_data "len"), a_mapping, a_errors] h).2).1))

theorem c_Modules__codecsmodule_c__codecs_charmap_decode_impl_L568_thm : c_Modules__codecsmodule_c__codecs_charmap_decode_impl_L568_spec := by unfold c_Modules__codecsmodule_c__codecs_charmap_decode_impl_L568_spec c_Modules__codecsmodule_c__codecs_charmap_decode_impl_L568_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:655-661` (`_codecs_readbuffer_encode_impl`). -/
def c_Modules__codecsmodule_c__codecs_readbuffer_encode_impl_L655_fn : CFunc :=
  { name := "_codecs_readbuffer_encode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 655
    lineEnd := 661
    params := ["module", "data", "errors"]
    body := (.seq (.callAssign "result" "PyBytes_FromStringAndSize" [(.field (.var "data") "buf"), (.field (.var "data") "len")]) (.ret (.call "codec_tuple" [(.var "result"), (.field (.var "data") "len")]))) }

def c_Modules__codecsmodule_c__codecs_readbuffer_encode_impl_L655_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_data : Nat) (a_errors : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_readbuffer_encode_impl_L655_fn [a_module, (.ptr o_data), a_errors] h = (defaultCEnv "codec_tuple" [(defaultCEnv "PyBytes_FromStringAndSize" [(h.fields o_data "buf"), (h.fields o_data "len")] h).1, ((defaultCEnv "PyBytes_FromStringAndSize" [(h.fields o_data "buf"), (h.fields o_data "len")] h).2.fields o_data "len")] (defaultCEnv "PyBytes_FromStringAndSize" [(h.fields o_data "buf"), (h.fields o_data "len")] h).2).1

theorem c_Modules__codecsmodule_c__codecs_readbuffer_encode_impl_L655_thm : c_Modules__codecsmodule_c__codecs_readbuffer_encode_impl_L655_spec := by unfold c_Modules__codecsmodule_c__codecs_readbuffer_encode_impl_L655_spec c_Modules__codecsmodule_c__codecs_readbuffer_encode_impl_L655_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:671-677` (`_codecs_utf_7_encode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_7_encode_impl_L671_fn : CFunc :=
  { name := "_codecs_utf_7_encode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 671
    lineEnd := 677
    params := ["module", "str", "errors"]
    body := (.ret (.call "codec_tuple" [(.call "_PyUnicode_EncodeUTF7" [(.var "str"), (.var "errors")]), (.call "PyUnicode_GET_LENGTH" [(.var "str")])])) }

def c_Modules__codecsmodule_c__codecs_utf_7_encode_impl_L671_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_str : CVal) (a_errors : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_utf_7_encode_impl_L671_fn [a_module, a_str, a_errors] h = (defaultCEnv "codec_tuple" [(defaultCEnv "_PyUnicode_EncodeUTF7" [a_str, a_errors] h).1, (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeUTF7" [a_str, a_errors] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeUTF7" [a_str, a_errors] h).2).2).1

theorem c_Modules__codecsmodule_c__codecs_utf_7_encode_impl_L671_thm : c_Modules__codecsmodule_c__codecs_utf_7_encode_impl_L671_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_7_encode_impl_L671_spec c_Modules__codecsmodule_c__codecs_utf_7_encode_impl_L671_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-io-fileio-c-new-buffersize-L712"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["new_buffersize"]
    statement := "new_buffersize satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_io/fileio.c:712-728"
    status := .proven
    prop := ``c_Modules__io_fileio_c_new_buffersize_L712_spec
    thm := some ``c_Modules__io_fileio_c_new_buffersize_L712_thm },
  { id := "c-wp-Modules-io-fileio-c-io-FileIO-seek-impl-L1040"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["_io_FileIO_seek_impl"]
    statement := "_io_FileIO_seek_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/fileio.c:1040-1047"
    status := .proven
    prop := ``c_Modules__io_fileio_c__io_FileIO_seek_impl_L1040_spec
    thm := some ``c_Modules__io_fileio_c__io_FileIO_seek_impl_L1040_thm },
  { id := "c-wp-Modules-io-fileio-c-io-FileIO-tell-impl-L1058"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["_io_FileIO_tell_impl"]
    statement := "_io_FileIO_tell_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/fileio.c:1058-1065"
    status := .proven
    prop := ``c_Modules__io_fileio_c__io_FileIO_tell_impl_L1058_spec
    thm := some ``c_Modules__io_fileio_c__io_FileIO_tell_impl_L1058_thm },
  { id := "c-wp-Modules-io-fileio-c-io-FileIO-isatty-impl-L1223"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["_io_FileIO_isatty_impl"]
    statement := "_io_FileIO_isatty_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/fileio.c:1223-1236"
    status := .proven
    prop := ``c_Modules__io_fileio_c__io_FileIO_isatty_impl_L1223_spec
    thm := some ``c_Modules__io_fileio_c__io_FileIO_isatty_impl_L1223_thm },
  { id := "c-wp-Modules-io-fileio-c-fileio-get-closed-L1281"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["fileio_get_closed"]
    statement := "fileio_get_closed satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/fileio.c:1281-1285"
    status := .proven
    prop := ``c_Modules__io_fileio_c_fileio_get_closed_L1281_spec
    thm := some ``c_Modules__io_fileio_c_fileio_get_closed_L1281_thm },
  { id := "c-wp-Modules-io-fileio-c-fileio-get-closefd-L1288"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["fileio_get_closefd"]
    statement := "fileio_get_closefd satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/fileio.c:1288-1292"
    status := .proven
    prop := ``c_Modules__io_fileio_c_fileio_get_closefd_L1288_spec
    thm := some ``c_Modules__io_fileio_c_fileio_get_closefd_L1288_thm },
  { id := "c-wp-Modules-io-fileio-c-fileio-get-mode-L1295"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["fileio_get_mode"]
    statement := "fileio_get_mode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/fileio.c:1295-1299"
    status := .proven
    prop := ``c_Modules__io_fileio_c_fileio_get_mode_L1295_spec
    thm := some ``c_Modules__io_fileio_c_fileio_get_mode_L1295_thm },
  { id := "c-wp-Modules-main-c-Py-BytesMain-L885"
    pyFile := "Modules/main.c"
    pyFns := ["Py_BytesMain"]
    statement := "Py_BytesMain satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/main.c:885-893"
    status := .proven
    prop := ``c_Modules_main_c_Py_BytesMain_L885_spec
    thm := some ``c_Modules_main_c_Py_BytesMain_L885_thm },
  { id := "c-wp-Python-assemble-c-same-location-L30"
    pyFile := "Python/assemble.c"
    pyFns := ["same_location"]
    statement := "same_location satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/assemble.c:30-36"
    status := .proven
    prop := ``c_Python_assemble_c_same_location_L30_spec
    thm := some ``c_Python_assemble_c_same_location_L30_thm },
  { id := "c-wp-Python-assemble-c-write-except-byte-L98"
    pyFile := "Python/assemble.c"
    pyFns := ["write_except_byte"]
    statement := "write_except_byte satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/assemble.c:98-101"
    status := .proven
    prop := ``c_Python_assemble_c_write_except_byte_L98_spec
    thm := some ``c_Python_assemble_c_write_except_byte_L98_thm },
  { id := "c-wp-Python-assemble-c-write-location-byte-L196"
    pyFile := "Python/assemble.c"
    pyFns := ["write_location_byte"]
    statement := "write_location_byte satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/assemble.c:196-200"
    status := .proven
    prop := ``c_Python_assemble_c_write_location_byte_L196_spec
    thm := some ``c_Python_assemble_c_write_location_byte_L196_thm },
  { id := "c-wp-Python-assemble-c-location-pointer-L204"
    pyFile := "Python/assemble.c"
    pyFns := ["location_pointer"]
    statement := "location_pointer satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/assemble.c:204-208"
    status := .proven
    prop := ``c_Python_assemble_c_location_pointer_L204_spec
    thm := some ``c_Python_assemble_c_location_pointer_L204_thm },
  { id := "c-wp-Python-assemble-c-write-location-first-byte-L211"
    pyFile := "Python/assemble.c"
    pyFns := ["write_location_first_byte"]
    statement := "write_location_first_byte satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/assemble.c:211-215"
    status := .proven
    prop := ``c_Python_assemble_c_write_location_first_byte_L211_spec
    thm := some ``c_Python_assemble_c_write_location_first_byte_L211_thm },
  { id := "c-wp-Python-assemble-c-write-location-varint-L218"
    pyFile := "Python/assemble.c"
    pyFns := ["write_location_varint"]
    statement := "write_location_varint satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/assemble.c:218-222"
    status := .proven
    prop := ``c_Python_assemble_c_write_location_varint_L218_spec
    thm := some ``c_Python_assemble_c_write_location_varint_L218_thm },
  { id := "c-wp-Python-assemble-c-write-location-signed-varint-L226"
    pyFile := "Python/assemble.c"
    pyFns := ["write_location_signed_varint"]
    statement := "write_location_signed_varint satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/assemble.c:226-230"
    status := .proven
    prop := ``c_Python_assemble_c_write_location_signed_varint_L226_spec
    thm := some ``c_Python_assemble_c_write_location_signed_varint_L226_thm },
  { id := "c-wp-Python-assemble-c-write-location-info-short-form-L233"
    pyFile := "Python/assemble.c"
    pyFns := ["write_location_info_short_form"]
    statement := "write_location_info_short_form satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/assemble.c:233-243"
    status := .proven
    prop := ``c_Python_assemble_c_write_location_info_short_form_L233_spec
    thm := some ``c_Python_assemble_c_write_location_info_short_form_L233_thm },
  { id := "c-wp-Python-assemble-c-write-location-info-oneline-form-L246"
    pyFile := "Python/assemble.c"
    pyFns := ["write_location_info_oneline_form"]
    statement := "write_location_info_oneline_form satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/assemble.c:246-255"
    status := .proven
    prop := ``c_Python_assemble_c_write_location_info_oneline_form_L246_spec
    thm := some ``c_Python_assemble_c_write_location_info_oneline_form_L246_thm },
  { id := "c-wp-Python-assemble-c-write-location-info-none-L270"
    pyFile := "Python/assemble.c"
    pyFns := ["write_location_info_none"]
    statement := "write_location_info_none satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/assemble.c:270-273"
    status := .proven
    prop := ``c_Python_assemble_c_write_location_info_none_L270_spec
    thm := some ``c_Python_assemble_c_write_location_info_none_L270_thm },
  { id := "c-wp-Python-assemble-c-write-location-info-no-column-L276"
    pyFile := "Python/assemble.c"
    pyFns := ["write_location_info_no_column"]
    statement := "write_location_info_no_column satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/assemble.c:276-280"
    status := .proven
    prop := ``c_Python_assemble_c_write_location_info_no_column_L276_spec
    thm := some ``c_Python_assemble_c_write_location_info_no_column_L276_thm },
  { id := "c-wp-Modules-main-c-pymain-check-signals-L84"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_check_signals"]
    statement := "pymain_check_signals satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/main.c:84-87"
    status := .proven
    prop := ``c_Modules_main_c_pymain_check_signals_L84_spec
    thm := some ``c_Modules_main_c_pymain_check_signals_L84_thm },
  { id := "c-wp-Modules-main-c-config-run-code-L91"
    pyFile := "Modules/main.c"
    pyFns := ["config_run_code"]
    statement := "config_run_code satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/main.c:91-96"
    status := .proven
    prop := ``c_Modules_main_c_config_run_code_L91_spec
    thm := some ``c_Modules_main_c_config_run_code_L91_thm },
  { id := "c-wp-Modules-main-c-stdin-is-interactive-L101"
    pyFile := "Modules/main.c"
    pyFns := ["stdin_is_interactive"]
    statement := "stdin_is_interactive satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/main.c:101-104"
    status := .proven
    prop := ``c_Modules_main_c_stdin_is_interactive_L101_spec
    thm := some ``c_Modules_main_c_stdin_is_interactive_L101_thm },
  { id := "c-wp-Modules-main-c-pymain-err-print-L109"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_err_print"]
    statement := "pymain_err_print satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/main.c:109-119"
    status := .proven
    prop := ``c_Modules_main_c_pymain_err_print_L109_spec
    thm := some ``c_Modules_main_c_pymain_err_print_L109_thm },
  { id := "c-wp-Modules-main-c-pymain-exit-err-print-L123"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_exit_err_print"]
    statement := "pymain_exit_err_print satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/main.c:123-128"
    status := .proven
    prop := ``c_Modules_main_c_pymain_exit_err_print_L123_spec
    thm := some ``c_Modules_main_c_pymain_exit_err_print_L123_thm },
  { id := "c-wp-Modules-main-c-pymain-set-inspect-L561"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_set_inspect"]
    statement := "pymain_set_inspect satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/main.c:561-572"
    status := .proven
    prop := ``c_Modules_main_c_pymain_set_inspect_L561_spec
    thm := some ``c_Modules_main_c_pymain_set_inspect_L561_thm },
  { id := "c-wp-Modules-main-c-pymain-run-stdin-L616"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_run_stdin"]
    statement := "pymain_run_stdin satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/main.c:616-633"
    status := .proven
    prop := ``c_Modules_main_c_pymain_run_stdin_L616_spec
    thm := some ``c_Modules_main_c_pymain_run_stdin_L616_thm },
  { id := "c-wp-Modules-main-c-pymain-free-L778"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_free"]
    statement := "pymain_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/main.c:778-789"
    status := .proven
    prop := ``c_Modules_main_c_pymain_free_L778_spec
    thm := some ``c_Modules_main_c_pymain_free_L778_thm },
  { id := "c-wp-Modules-main-c-exit-sigint-L793"
    pyFile := "Modules/main.c"
    pyFns := ["exit_sigint"]
    statement := "exit_sigint satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/main.c:793-815"
    status := .proven
    prop := ``c_Modules_main_c_exit_sigint_L793_spec
    thm := some ``c_Modules_main_c_exit_sigint_L793_thm },
  { id := "c-wp-Modules-main-c-pymain-exit-error-L819"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_exit_error"]
    statement := "pymain_exit_error satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/main.c:819-828"
    status := .proven
    prop := ``c_Modules_main_c_pymain_exit_error_L819_spec
    thm := some ``c_Modules_main_c_pymain_exit_error_L819_thm },
  { id := "c-wp-Modules-main-c-Py-Main-L873"
    pyFile := "Modules/main.c"
    pyFns := ["Py_Main"]
    statement := "Py_Main satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/main.c:873-881"
    status := .proven
    prop := ``c_Modules_main_c_Py_Main_L873_spec
    thm := some ``c_Modules_main_c_Py_Main_L873_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-latin-1-decode-impl-L535"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_latin_1_decode_impl"]
    statement := "_codecs_latin_1_decode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:535-541"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_latin_1_decode_impl_L535_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_latin_1_decode_impl_L535_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-ascii-decode-impl-L551"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_ascii_decode_impl"]
    statement := "_codecs_ascii_decode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:551-557"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_ascii_decode_impl_L551_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_ascii_decode_impl_L551_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-charmap-decode-impl-L568"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_charmap_decode_impl"]
    statement := "_codecs_charmap_decode_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_codecsmodule.c:568-579"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_charmap_decode_impl_L568_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_charmap_decode_impl_L568_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-readbuffer-encode-impl-L655"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_readbuffer_encode_impl"]
    statement := "_codecs_readbuffer_encode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:655-661"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_readbuffer_encode_impl_L655_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_readbuffer_encode_impl_L655_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-7-encode-impl-L671"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_7_encode_impl"]
    statement := "_codecs_utf_7_encode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:671-677"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_7_encode_impl_L671_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_7_encode_impl_L671_thm }
]

end PyLean.CWP.CWave6b
