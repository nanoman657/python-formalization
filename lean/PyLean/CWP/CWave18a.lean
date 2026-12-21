import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave18a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_ctypes/cfield.c:434-456` (`PyCField_repr`). -/
def c_Modules__ctypes_cfield_c_PyCField_repr_L434_fn : CFunc :=
  { name := "PyCField_repr"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 434
    lineEnd := 456
    params := ["self"]
    body := (.seq (.assignLocal "field" (.var "self")) (.seq (.assignLocal "tp_name" (.field (.field (.var "field") "proto") "tp_name")) (.seq (.ifElse (.field (.var "field") "bitfield_size") (.callAssign "result" "PyUnicode_FromFormat" [(.str "<%T %R type=%s, ofs=%zd, bit_size=%zd, bit_offset=%zd>"), (.var "self"), (.field (.var "field") "name"), (.var "tp_name"), (.field (.var "field") "byte_offset"), (.field (.var "field") "bitfield_size"), (.field (.var "field") "bit_offset")]) (.callAssign "result" "PyUnicode_FromFormat" [(.str "<%T %R type=%s, ofs=%zd, size=%zd>"), (.var "self"), (.field (.var "field") "name"), (.var "tp_name"), (.field (.var "field") "byte_offset"), (.field (.var "field") "byte_size")])) (.ret (.var "result"))))) }

def c_Modules__ctypes_cfield_c_PyCField_repr_L434_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "bitfield_size")).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_PyCField_repr_L434_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<%T %R type=%s, ofs=%zd, bit_size=%zd, bit_offset=%zd>"), (CVal.ptr o_self), (h.fields o_self "name"), (match (h.fields o_self "proto") with | CVal.ptr o => (h.fields o "tp_name", h) | _ => (CVal.opaque (toString "field:" ++ toString "tp_name") [(h.fields o_self "proto")], h)).1, (h.fields o_self "byte_offset"), (h.fields o_self "bitfield_size"), (h.fields o_self "bit_offset")] h).1)) ∧
    (((h.fields o_self "bitfield_size")).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_PyCField_repr_L434_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<%T %R type=%s, ofs=%zd, size=%zd>"), (CVal.ptr o_self), (h.fields o_self "name"), (match (h.fields o_self "proto") with | CVal.ptr o => (h.fields o "tp_name", h) | _ => (CVal.opaque (toString "field:" ++ toString "tp_name") [(h.fields o_self "proto")], h)).1, (h.fields o_self "byte_offset"), (h.fields o_self "byte_size")] h).1))

theorem c_Modules__ctypes_cfield_c_PyCField_repr_L434_thm : c_Modules__ctypes_cfield_c_PyCField_repr_L434_spec := by unfold c_Modules__ctypes_cfield_c_PyCField_repr_L434_spec c_Modules__ctypes_cfield_c_PyCField_repr_L434_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:718-728` (`g_set`). -/
def c_Modules__ctypes_cfield_c_g_set_L718_fn : CFunc :=
  { name := "g_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 718
    lineEnd := 728
    params := ["ptr", "value", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_long_double" [])))])) (.seq (.callAssign "x" "PyFloat_AsDouble" [(.var "value")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "x") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "ptr"), (.unop .addr (.var "x")), (.opaque "sizeof_long_double" [])])) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Modules__ctypes_cfield_c_g_set_L718_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_value : CVal) (a_size : CVal),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_g_set_L718_fn [a_ptr, a_value, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_g_set_L718_fn [a_ptr, a_value, a_size] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__ctypes_cfield_c_g_set_L718_thm : c_Modules__ctypes_cfield_c_g_set_L718_spec := by unfold c_Modules__ctypes_cfield_c_g_set_L718_spec c_Modules__ctypes_cfield_c_g_set_L718_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:741-751` (`d_set`). -/
def c_Modules__ctypes_cfield_c_d_set_L741_fn : CFunc :=
  { name := "d_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 741
    lineEnd := 751
    params := ["ptr", "value", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_double" [])))])) (.seq (.callAssign "x" "PyFloat_AsDouble" [(.var "value")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "x") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "ptr"), (.unop .addr (.var "x")), (.opaque "sizeof_double" [])])) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Modules__ctypes_cfield_c_d_set_L741_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_value : CVal) (a_size : CVal),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_d_set_L741_fn [a_ptr, a_value, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_d_set_L741_fn [a_ptr, a_value, a_size] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__ctypes_cfield_c_d_set_L741_thm : c_Modules__ctypes_cfield_c_d_set_L741_spec := by unfold c_Modules__ctypes_cfield_c_d_set_L741_spec c_Modules__ctypes_cfield_c_d_set_L741_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:925-941` (`d_set_sw`). -/
def c_Modules__ctypes_cfield_c_d_set_sw_L925_fn : CFunc :=
  { name := "d_set_sw"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 925
    lineEnd := 941
    params := ["ptr", "value", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_double" [])))])) (.seq (.callAssign "x" "PyFloat_AsDouble" [(.var "value")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "x") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "PyFloat_Pack8" [(.var "x"), (.var "ptr"), (.int 0)]) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Modules__ctypes_cfield_c_d_set_sw_L925_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_value : CVal) (a_size : CVal),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_d_set_sw_L925_fn [a_ptr, a_value, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = false → ((defaultCEnv "PyFloat_Pack8" [(defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1, a_ptr, (CVal.int 0)] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).2).1).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_d_set_sw_L925_fn [a_ptr, a_value, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = false → ((defaultCEnv "PyFloat_Pack8" [(defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1, a_ptr, (CVal.int 0)] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).2).1).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_d_set_sw_L925_fn [a_ptr, a_value, a_size] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__ctypes_cfield_c_d_set_sw_L925_thm : c_Modules__ctypes_cfield_c_d_set_sw_L925_spec := by unfold c_Modules__ctypes_cfield_c_d_set_sw_L925_spec c_Modules__ctypes_cfield_c_d_set_sw_L925_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:956-966` (`f_set`). -/
def c_Modules__ctypes_cfield_c_f_set_L956_fn : CFunc :=
  { name := "f_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 956
    lineEnd := 966
    params := ["ptr", "value", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_float" [])))])) (.seq (.callAssign "x" "PyFloat_AsDouble" [(.var "value")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "x") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "ptr"), (.unop .addr (.var "x")), (.opaque "sizeof_" [])])) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Modules__ctypes_cfield_c_f_set_L956_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_value : CVal) (a_size : CVal),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_f_set_L956_fn [a_ptr, a_value, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_f_set_L956_fn [a_ptr, a_value, a_size] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__ctypes_cfield_c_f_set_L956_thm : c_Modules__ctypes_cfield_c_f_set_L956_spec := by unfold c_Modules__ctypes_cfield_c_f_set_L956_spec c_Modules__ctypes_cfield_c_f_set_L956_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:978-994` (`f_set_sw`). -/
def c_Modules__ctypes_cfield_c_f_set_sw_L978_fn : CFunc :=
  { name := "f_set_sw"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 978
    lineEnd := 994
    params := ["ptr", "value", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_float" [])))])) (.seq (.callAssign "x" "PyFloat_AsDouble" [(.var "value")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "x") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "PyFloat_Pack4" [(.var "x"), (.var "ptr"), (.int 0)]) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Modules__ctypes_cfield_c_f_set_sw_L978_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_value : CVal) (a_size : CVal),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_f_set_sw_L978_fn [a_ptr, a_value, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = false → ((defaultCEnv "PyFloat_Pack4" [(defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1, a_ptr, (CVal.int 0)] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).2).1).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_f_set_sw_L978_fn [a_ptr, a_value, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = false → ((defaultCEnv "PyFloat_Pack4" [(defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1, a_ptr, (CVal.int 0)] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).2).1).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_f_set_sw_L978_fn [a_ptr, a_value, a_size] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__ctypes_cfield_c_f_set_sw_L978_thm : c_Modules__ctypes_cfield_c_f_set_sw_L978_spec := by unfold c_Modules__ctypes_cfield_c_f_set_sw_L978_spec c_Modules__ctypes_cfield_c_f_set_sw_L978_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:1019-1031` (`O_get`). -/
def c_Modules__ctypes_cfield_c_O_get_L1019_fn : CFunc :=
  { name := "O_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1019
    lineEnd := 1031
    params := ["ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_PyObject__" [])))])) (.seq (.assignLocal "ob" (.unop .deref (.var "ptr"))) (.seq (.ifElse (.binop .eq (.var "ob") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "PyObject is NULL")])) .nop) (.ret (.int 0))) .nop) (.ret (.call "__cwp_Py_NewRef" [(.var "ob")]))))) }

def c_Modules__ctypes_cfield_c_O_get_L1019_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    (((evalBinOp .eq (evalUnOp .deref a_ptr) (CVal.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "NUM_BITS" [a_size] h).2).1)).truthy = true → ((callCFuncHeap c_Modules__ctypes_cfield_c_O_get_L1019_fn [a_ptr, a_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes_cfield_c_O_get_L1019_fn [a_ptr, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (evalUnOp .deref a_ptr) (CVal.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "NUM_BITS" [a_size] h).2).1)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_O_get_L1019_fn [a_ptr, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (evalUnOp .deref a_ptr) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_O_get_L1019_fn [a_ptr, a_size] h = (defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .deref a_ptr)] (defaultCEnv "NUM_BITS" [a_size] h).2).1))

theorem c_Modules__ctypes_cfield_c_O_get_L1019_thm : c_Modules__ctypes_cfield_c_O_get_L1019_spec := by unfold c_Modules__ctypes_cfield_c_O_get_L1019_spec c_Modules__ctypes_cfield_c_O_get_L1019_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:1404-1433` (`P_set`). -/
def c_Modules__ctypes_cfield_c_P_set_L1404_fn : CFunc :=
  { name := "P_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1404
    lineEnd := 1433
    params := ["ptr", "value", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_void__" [])))])) (.seq (.ifElse (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.int 0)) (.ret (.call "__cwp_Py_None" []))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "value")]), (.binop .shl (.int 1) (.int 24))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "cannot be converted to pointer")])) (.ret (.int 0))) .nop) (.seq (.callAssign "v" "PyLong_AsUnsignedLongMask" [(.var "value")]) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop) (.seq (.exprStmt (.var "v")) (.ret (.call "__cwp_Py_None" [])))))))) }

def c_Modules__ctypes_cfield_c_P_set_L1404_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (o_value : Nat) (a_size : CVal),
    (((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_P_set_L1404_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.opaque "Py_None" []))) ∧
    (((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not (defaultCEnv "PyType_HasFeature" [((defaultCEnv "NUM_BITS" [a_size] h).2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "NUM_BITS" [a_size] h).2).1)).truthy = true → ((callCFuncHeap c_Modules__ctypes_cfield_c_P_set_L1404_fn [a_ptr, (CVal.ptr o_value), a_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes_cfield_c_P_set_L1404_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not (defaultCEnv "PyType_HasFeature" [((defaultCEnv "NUM_BITS" [a_size] h).2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "NUM_BITS" [a_size] h).2).1)).truthy = false → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsUnsignedLongMask" [(CVal.ptr o_value)] (defaultCEnv "PyType_HasFeature" [((defaultCEnv "NUM_BITS" [a_size] h).2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "NUM_BITS" [a_size] h).2).2).2).1).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_P_set_L1404_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not (defaultCEnv "PyType_HasFeature" [((defaultCEnv "NUM_BITS" [a_size] h).2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "NUM_BITS" [a_size] h).2).1)).truthy = false → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsUnsignedLongMask" [(CVal.ptr o_value)] (defaultCEnv "PyType_HasFeature" [((defaultCEnv "NUM_BITS" [a_size] h).2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "NUM_BITS" [a_size] h).2).2).2).1).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_P_set_L1404_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__ctypes_cfield_c_P_set_L1404_thm : c_Modules__ctypes_cfield_c_P_set_L1404_spec := by unfold c_Modules__ctypes_cfield_c_P_set_L1404_spec c_Modules__ctypes_cfield_c_P_set_L1404_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:1766-1773` (`_ctypes_get_complex_type_formats`). -/
def c_Modules__ctypes_cfield_c__ctypes_get_complex_type_formats_L1766_fn : CFunc :=
  { name := "_ctypes_get_complex_type_formats"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1766
    lineEnd := 1773
    params := []
    body := (.ifElse (.int 1) (.ret (.str "'Zf', 'Zd', 'Zg'")) (.ret (.int 0))) }

def c_Modules__ctypes_cfield_c__ctypes_get_complex_type_formats_L1766_spec : Prop :=
  ∀ (h : CHeap),
    (((CVal.int 1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c__ctypes_get_complex_type_formats_L1766_fn [] h = (CVal.str "'Zf', 'Zd', 'Zg'"))) ∧
    (((CVal.int 1)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c__ctypes_get_complex_type_formats_L1766_fn [] h = (CVal.int 0)))

theorem c_Modules__ctypes_cfield_c__ctypes_get_complex_type_formats_L1766_thm : c_Modules__ctypes_cfield_c__ctypes_get_complex_type_formats_L1766_spec := by unfold c_Modules__ctypes_cfield_c__ctypes_get_complex_type_formats_L1766_spec c_Modules__ctypes_cfield_c__ctypes_get_complex_type_formats_L1766_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:1615-1624` (`init_extended_context`). -/
def c_Modules__decimal__decimal_c_init_extended_context_L1615_fn : CFunc :=
  { name := "init_extended_context"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1615
    lineEnd := 1624
    params := ["v"]
    body := (.seq (.assignLocal "ctx" (.var "dflt_ctx")) (.seq (.assignField (.var "ctx") "prec" (.int 9)) (.seq (.assignField (.var "ctx") "traps" (.int 0)) (.seq (.exprStmt (.var "ctx")) (.assignField (.var "v") "capitals" (.int 1)))))) }

def c_Modules__decimal__decimal_c_init_extended_context_L1615_spec : Prop :=
  ∀ (h : CHeap) (o_v : Nat),
    (callCFuncHeap c_Modules__decimal__decimal_c_init_extended_context_L1615_fn [(CVal.ptr o_v)] h).fields = (((match CVal.null with | CVal.ptr o => (match CVal.null with | CVal.ptr o => h.setField o "prec" (CVal.int 9) | _ => h).setField o "traps" (CVal.int 0) | _ => (match CVal.null with | CVal.ptr o => h.setField o "prec" (CVal.int 9) | _ => h)).setField o_v "capitals" (CVal.int 1))).fields ∧
    (callCFuncHeap c_Modules__decimal__decimal_c_init_extended_context_L1615_fn [(CVal.ptr o_v)] h).exc = (((match CVal.null with | CVal.ptr o => (match CVal.null with | CVal.ptr o => h.setField o "prec" (CVal.int 9) | _ => h).setField o "traps" (CVal.int 0) | _ => (match CVal.null with | CVal.ptr o => h.setField o "prec" (CVal.int 9) | _ => h)).setField o_v "capitals" (CVal.int 1))).exc

theorem c_Modules__decimal__decimal_c_init_extended_context_L1615_thm : c_Modules__decimal__decimal_c_init_extended_context_L1615_spec := by unfold c_Modules__decimal__decimal_c_init_extended_context_L1615_spec c_Modules__decimal__decimal_c_init_extended_context_L1615_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:7181-7203` (`_decimal_Context_to_sci_string_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_to_sci_string_impl_L7181_fn : CFunc :=
  { name := "_decimal_Context_to_sci_string_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 7181
    lineEnd := 7203
    params := ["context", "cls", "x"]
    body := (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "a")), (.var "x"), (.var "context")])) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "mpd_free" [(.var "s")])) (.ret (.var "result")))))) }

def c_Modules__decimal__decimal_c__decimal_Context_to_sci_string_impl_L7181_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal) (a_cls : CVal) (a_x : CVal),
    (((evalUnOp .not (defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h).1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_to_sci_string_impl_L7181_fn [a_context, a_cls, a_x] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h).1)).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c__decimal_Context_to_sci_string_impl_L7181_fn [a_context, a_cls, a_x] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_to_sci_string_impl_L7181_fn [a_context, a_cls, a_x] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h).1)).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_to_sci_string_impl_L7181_fn [a_context, a_cls, a_x] h = CVal.null))

theorem c_Modules__decimal__decimal_c__decimal_Context_to_sci_string_impl_L7181_thm : c_Modules__decimal__decimal_c__decimal_Context_to_sci_string_impl_L7181_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_to_sci_string_impl_L7181_spec c_Modules__decimal__decimal_c__decimal_Context_to_sci_string_impl_L7181_fn; c_wp

/-- Mirror of `Modules/_decimal/_decimal.c:7212-7234` (`_decimal_Context_to_eng_string_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_to_eng_string_impl_L7212_fn : CFunc :=
  { name := "_decimal_Context_to_eng_string_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 7212
    lineEnd := 7234
    params := ["context", "cls", "x"]
    body := (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "a")), (.var "x"), (.var "context")])) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "mpd_free" [(.var "s")])) (.ret (.var "result")))))) }

def c_Modules__decimal__decimal_c__decimal_Context_to_eng_string_impl_L7212_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal) (a_cls : CVal) (a_x : CVal),
    (((evalUnOp .not (defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h).1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_to_eng_string_impl_L7212_fn [a_context, a_cls, a_x] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h).1)).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c__decimal_Context_to_eng_string_impl_L7212_fn [a_context, a_cls, a_x] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_to_eng_string_impl_L7212_fn [a_context, a_cls, a_x] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h).1)).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_to_eng_string_impl_L7212_fn [a_context, a_cls, a_x] h = CVal.null))

theorem c_Modules__decimal__decimal_c__decimal_Context_to_eng_string_impl_L7212_thm : c_Modules__decimal__decimal_c__decimal_Context_to_eng_string_impl_L7212_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_to_eng_string_impl_L7212_spec c_Modules__decimal__decimal_c__decimal_Context_to_eng_string_impl_L7212_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:185-198` (`add_new_exception`). -/
def c_Modules__interpchannelsmodule_c_add_new_exception_L185_fn : CFunc :=
  { name := "add_new_exception"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 185
    lineEnd := 198
    params := ["mod", "name", "base"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyObject_HasAttrStringWithError" [(.var "mod"), (.var "name")]))])) (.seq (.callAssign "exctype" "PyErr_NewException" [(.var "name"), (.var "base"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "exctype") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyModule_AddType" [(.var "mod"), (.var "exctype")]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "exctype")])) (.ret (.int 0))) .nop) (.ret (.var "exctype"))))))) }

def c_Modules__interpchannelsmodule_c_add_new_exception_L185_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (a_name : CVal) (a_base : CVal),
    (((evalBinOp .eq (defaultCEnv "PyErr_NewException" [a_name, a_base, (CVal.int 0)] (defaultCEnv "PyObject_HasAttrStringWithError" [a_mod, a_name] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_add_new_exception_L185_fn [a_mod, a_name, a_base] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyErr_NewException" [a_name, a_base, (CVal.int 0)] (defaultCEnv "PyObject_HasAttrStringWithError" [a_mod, a_name] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyModule_AddType" [a_mod, (defaultCEnv "PyErr_NewException" [a_name, a_base, (CVal.int 0)] (defaultCEnv "PyObject_HasAttrStringWithError" [a_mod, a_name] h).2).1] (defaultCEnv "PyErr_NewException" [a_name, a_base, (CVal.int 0)] (defaultCEnv "PyObject_HasAttrStringWithError" [a_mod, a_name] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_add_new_exception_L185_fn [a_mod, a_name, a_base] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyErr_NewException" [a_name, a_base, (CVal.int 0)] (defaultCEnv "PyObject_HasAttrStringWithError" [a_mod, a_name] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyModule_AddType" [a_mod, (defaultCEnv "PyErr_NewException" [a_name, a_base, (CVal.int 0)] (defaultCEnv "PyObject_HasAttrStringWithError" [a_mod, a_name] h).2).1] (defaultCEnv "PyErr_NewException" [a_name, a_base, (CVal.int 0)] (defaultCEnv "PyObject_HasAttrStringWithError" [a_mod, a_name] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_add_new_exception_L185_fn [a_mod, a_name, a_base] h = (defaultCEnv "PyErr_NewException" [a_name, a_base, (CVal.int 0)] (defaultCEnv "PyObject_HasAttrStringWithError" [a_mod, a_name] h).2).1))

theorem c_Modules__interpchannelsmodule_c_add_new_exception_L185_thm : c_Modules__interpchannelsmodule_c_add_new_exception_L185_spec := by unfold c_Modules__interpchannelsmodule_c_add_new_exception_L185_spec c_Modules__interpchannelsmodule_c_add_new_exception_L185_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:1987-1995` (`BinaryWriter_get_total_samples`). -/
def c_Modules__remote_debugging_module_c_BinaryWriter_get_total_samples_L1987_fn : CFunc :=
  { name := "BinaryWriter_get_total_samples"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 1987
    lineEnd := 1995
    params := ["op", "closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.unop .not (.field (.var "self") "writer")) (.ret (.call "PyLong_FromUnsignedLongLong" [(.field (.var "self") "cached_total_samples")])) .nop) (.ret (.call "PyLong_FromUnsignedLongLong" [(.field (.field (.var "self") "writer") "total_samples")])))) }

def c_Modules__remote_debugging_module_c_BinaryWriter_get_total_samples_L1987_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_closure : CVal),
    (((evalUnOp .not (h.fields o_op "writer"))).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c_BinaryWriter_get_total_samples_L1987_fn [(CVal.ptr o_op), a_closure] h = (defaultCEnv "PyLong_FromUnsignedLongLong" [(h.fields o_op "cached_total_samples")] h).1)) ∧
    (((evalUnOp .not (h.fields o_op "writer"))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c_BinaryWriter_get_total_samples_L1987_fn [(CVal.ptr o_op), a_closure] h = (defaultCEnv "PyLong_FromUnsignedLongLong" [(match (h.fields o_op "writer") with | CVal.ptr o => (h.fields o "total_samples", h) | _ => (CVal.opaque (toString "field:" ++ toString "total_samples") [(h.fields o_op "writer")], h)).1] h).1))

theorem c_Modules__remote_debugging_module_c_BinaryWriter_get_total_samples_L1987_thm : c_Modules__remote_debugging_module_c_BinaryWriter_get_total_samples_L1987_spec := by unfold c_Modules__remote_debugging_module_c_BinaryWriter_get_total_samples_L1987_spec c_Modules__remote_debugging_module_c_BinaryWriter_get_total_samples_L1987_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:1998-2002` (`BinaryWriter_get_limit_reached`). -/
def c_Modules__remote_debugging_module_c_BinaryWriter_get_limit_reached_L1998_fn : CFunc :=
  { name := "BinaryWriter_get_limit_reached"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 1998
    lineEnd := 2002
    params := ["op", "closure"]
    body := (.seq (.assignLocal "writer" (.field (.var "op") "writer")) (.ret (.call "PyBool_FromLong" [(.binop .and (.var "writer") (.binop .eq (.field (.var "writer") "state") (.var "BINARY_WRITER_LIMIT_REACHED")))]))) }

def c_Modules__remote_debugging_module_c_BinaryWriter_get_limit_reached_L1998_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_closure : CVal),
    callCFuncRet c_Modules__remote_debugging_module_c_BinaryWriter_get_limit_reached_L1998_fn [(CVal.ptr o_op), a_closure] h = (defaultCEnv "PyBool_FromLong" [(evalBinOp .and (h.fields o_op "writer") (evalBinOp .eq (match (h.fields o_op "writer") with | CVal.ptr o => (h.fields o "state", h) | _ => (CVal.opaque (toString "field:" ++ toString "state") [(h.fields o_op "writer")], h)).1 CVal.null))] h).1

theorem c_Modules__remote_debugging_module_c_BinaryWriter_get_limit_reached_L1998_thm : c_Modules__remote_debugging_module_c_BinaryWriter_get_limit_reached_L1998_spec := by unfold c_Modules__remote_debugging_module_c_BinaryWriter_get_limit_reached_L1998_spec c_Modules__remote_debugging_module_c_BinaryWriter_get_limit_reached_L1998_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:2222-2228` (`BinaryReader_get_sample_count`). -/
def c_Modules__remote_debugging_module_c_BinaryReader_get_sample_count_L2222_fn : CFunc :=
  { name := "BinaryReader_get_sample_count"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 2222
    lineEnd := 2228
    params := ["self", "closure"]
    body := (.seq (.ifElse (.unop .not (.field (.var "self") "reader")) (.ret (.call "PyLong_FromLong" [(.int 0)])) .nop) (.ret (.call "PyLong_FromUnsignedLongLong" [(.field (.field (.var "self") "reader") "sample_count")]))) }

def c_Modules__remote_debugging_module_c_BinaryReader_get_sample_count_L2222_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_closure : CVal),
    (((evalUnOp .not (h.fields o_self "reader"))).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c_BinaryReader_get_sample_count_L2222_fn [(CVal.ptr o_self), a_closure] h = (defaultCEnv "PyLong_FromLong" [(CVal.int 0)] h).1)) ∧
    (((evalUnOp .not (h.fields o_self "reader"))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c_BinaryReader_get_sample_count_L2222_fn [(CVal.ptr o_self), a_closure] h = (defaultCEnv "PyLong_FromUnsignedLongLong" [(match (h.fields o_self "reader") with | CVal.ptr o => (h.fields o "sample_count", h) | _ => (CVal.opaque (toString "field:" ++ toString "sample_count") [(h.fields o_self "reader")], h)).1] h).1))

theorem c_Modules__remote_debugging_module_c_BinaryReader_get_sample_count_L2222_thm : c_Modules__remote_debugging_module_c_BinaryReader_get_sample_count_L2222_spec := by unfold c_Modules__remote_debugging_module_c_BinaryReader_get_sample_count_L2222_spec c_Modules__remote_debugging_module_c_BinaryReader_get_sample_count_L2222_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:2231-2237` (`BinaryReader_get_sample_interval_us`). -/
def c_Modules__remote_debugging_module_c_BinaryReader_get_sample_interval_us_L2231_fn : CFunc :=
  { name := "BinaryReader_get_sample_interval_us"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 2231
    lineEnd := 2237
    params := ["self", "closure"]
    body := (.seq (.ifElse (.unop .not (.field (.var "self") "reader")) (.ret (.call "PyLong_FromLong" [(.int 0)])) .nop) (.ret (.call "PyLong_FromUnsignedLongLong" [(.field (.field (.var "self") "reader") "sample_interval_us")]))) }

def c_Modules__remote_debugging_module_c_BinaryReader_get_sample_interval_us_L2231_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_closure : CVal),
    (((evalUnOp .not (h.fields o_self "reader"))).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c_BinaryReader_get_sample_interval_us_L2231_fn [(CVal.ptr o_self), a_closure] h = (defaultCEnv "PyLong_FromLong" [(CVal.int 0)] h).1)) ∧
    (((evalUnOp .not (h.fields o_self "reader"))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c_BinaryReader_get_sample_interval_us_L2231_fn [(CVal.ptr o_self), a_closure] h = (defaultCEnv "PyLong_FromUnsignedLongLong" [(match (h.fields o_self "reader") with | CVal.ptr o => (h.fields o "sample_interval_us", h) | _ => (CVal.opaque (toString "field:" ++ toString "sample_interval_us") [(h.fields o_self "reader")], h)).1] h).1))

theorem c_Modules__remote_debugging_module_c_BinaryReader_get_sample_interval_us_L2231_thm : c_Modules__remote_debugging_module_c_BinaryReader_get_sample_interval_us_L2231_spec := by unfold c_Modules__remote_debugging_module_c_BinaryReader_get_sample_interval_us_L2231_spec c_Modules__remote_debugging_module_c_BinaryReader_get_sample_interval_us_L2231_fn; c_wp

/-- Mirror of `Objects/codeobject.c:1108-1112` (`next_code_delta`). -/
def c_Objects_codeobject_c_next_code_delta_L1108_fn : CFunc :=
  { name := "next_code_delta"
    pyFile := "Objects/codeobject.c"
    lineStart := 1108
    lineEnd := 1112
    params := ["bounds"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.binop .mul (.binop .add (.binop .band (.unop .deref (.field (.field (.var "bounds") "opaque") "lo_next")) (.int 7)) (.int 1)) (.opaque "sizeof__Py_CODEUNIT" [])))) }

def c_Objects_codeobject_c_next_code_delta_L1108_spec : Prop :=
  ∀ (h : CHeap) (o_bounds : Nat),
    callCFuncRet c_Objects_codeobject_c_next_code_delta_L1108_fn [(CVal.ptr o_bounds)] h = (evalBinOp .mul (evalBinOp .add (evalBinOp .band (evalUnOp .deref (match (h.fields o_bounds "opaque") with | CVal.ptr o => (h.fields o "lo_next", h) | _ => (CVal.opaque (toString "field:" ++ toString "lo_next") [(h.fields o_bounds "opaque")], h)).1) (CVal.int 7)) (CVal.int 1)) (CVal.opaque "sizeof__Py_CODEUNIT" []))

theorem c_Objects_codeobject_c_next_code_delta_L1108_thm : c_Objects_codeobject_c_next_code_delta_L1108_spec := by unfold c_Objects_codeobject_c_next_code_delta_L1108_spec c_Objects_codeobject_c_next_code_delta_L1108_fn; c_wp

/-- Mirror of `Objects/codeobject.c:1130-1133` (`read_byte`). -/
def c_Objects_codeobject_c_read_byte_L1130_fn : CFunc :=
  { name := "read_byte"
    pyFile := "Objects/codeobject.c"
    lineStart := 1130
    lineEnd := 1133
    params := ["bounds"]
    body := (.ret (.unop .deref (.binop .add (.field (.field (.var "bounds") "opaque") "lo_next") (.int 1)))) }

def c_Objects_codeobject_c_read_byte_L1130_spec : Prop :=
  ∀ (h : CHeap) (o_bounds : Nat),
    callCFuncRet c_Objects_codeobject_c_read_byte_L1130_fn [(CVal.ptr o_bounds)] h = (evalUnOp .deref (evalBinOp .add (match (h.fields o_bounds "opaque") with | CVal.ptr o => (h.fields o "lo_next", h) | _ => (CVal.opaque (toString "field:" ++ toString "lo_next") [(h.fields o_bounds "opaque")], h)).1 (CVal.int 1)))

theorem c_Objects_codeobject_c_read_byte_L1130_thm : c_Objects_codeobject_c_read_byte_L1130_spec := by unfold c_Objects_codeobject_c_read_byte_L1130_spec c_Objects_codeobject_c_read_byte_L1130_fn; c_wp

/-- Mirror of `Objects/codeobject.c:1277-1279` (`at_end`). -/
def c_Objects_codeobject_c_at_end_L1277_fn : CFunc :=
  { name := "at_end"
    pyFile := "Objects/codeobject.c"
    lineStart := 1277
    lineEnd := 1279
    params := ["bounds"]
    body := (.ret (.binop .ge (.field (.field (.var "bounds") "opaque") "lo_next") (.field (.field (.var "bounds") "opaque") "limit"))) }

def c_Objects_codeobject_c_at_end_L1277_spec : Prop :=
  ∀ (h : CHeap) (o_bounds : Nat),
    callCFuncRet c_Objects_codeobject_c_at_end_L1277_fn [(CVal.ptr o_bounds)] h = (evalBinOp .ge (match (h.fields o_bounds "opaque") with | CVal.ptr o => (h.fields o "lo_next", h) | _ => (CVal.opaque (toString "field:" ++ toString "lo_next") [(h.fields o_bounds "opaque")], h)).1 (match (h.fields o_bounds "opaque") with | CVal.ptr o => (h.fields o "limit", h) | _ => (CVal.opaque (toString "field:" ++ toString "limit") [(h.fields o_bounds "opaque")], h)).1)

theorem c_Objects_codeobject_c_at_end_L1277_thm : c_Objects_codeobject_c_at_end_L1277_spec := by unfold c_Objects_codeobject_c_at_end_L1277_spec c_Objects_codeobject_c_at_end_L1277_fn; c_wp

/-- Mirror of `Objects/descrobject.c:298-304` (`method_enter_call`). -/
def c_Objects_descrobject_c_method_enter_call_L298_fn : CFunc :=
  { name := "method_enter_call"
    pyFile := "Objects/descrobject.c"
    lineStart := 298
    lineEnd := 304
    params := ["tstate", "func"]
    body := (.seq (.ifElse (.call "_Py_EnterRecursiveCallTstate" [(.var "tstate"), (.str " while calling a Python object")]) (.ret (.int 0)) .nop) (.ret (.field (.field (.var "func") "d_method") "ml_meth"))) }

def c_Objects_descrobject_c_method_enter_call_L298_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (o_func : Nat),
    (((defaultCEnv "_Py_EnterRecursiveCallTstate" [a_tstate, (CVal.str " while calling a Python object")] h).1).truthy = true → (callCFuncRet c_Objects_descrobject_c_method_enter_call_L298_fn [a_tstate, (CVal.ptr o_func)] h = (CVal.int 0))) ∧
    (((defaultCEnv "_Py_EnterRecursiveCallTstate" [a_tstate, (CVal.str " while calling a Python object")] h).1).truthy = false → ((callCFuncHeap c_Objects_descrobject_c_method_enter_call_L298_fn [a_tstate, (CVal.ptr o_func)] h).fields = ((defaultCEnv "_Py_EnterRecursiveCallTstate" [a_tstate, (CVal.str " while calling a Python object")] h).2).fields ∧ (callCFuncHeap c_Objects_descrobject_c_method_enter_call_L298_fn [a_tstate, (CVal.ptr o_func)] h).exc = ((defaultCEnv "_Py_EnterRecursiveCallTstate" [a_tstate, (CVal.str " while calling a Python object")] h).2).exc))

theorem c_Objects_descrobject_c_method_enter_call_L298_thm : c_Objects_descrobject_c_method_enter_call_L298_spec := by unfold c_Objects_descrobject_c_method_enter_call_L298_spec c_Objects_descrobject_c_method_enter_call_L298_fn; c_wp

/-- Mirror of `Objects/descrobject.c:577-581` (`method_get_doc`). -/
def c_Objects_descrobject_c_method_get_doc_L577_fn : CFunc :=
  { name := "method_get_doc"
    pyFile := "Objects/descrobject.c"
    lineStart := 577
    lineEnd := 581
    params := ["_descr", "closure"]
    body := (.seq (.assignLocal "descr" (.var "_descr")) (.ret (.call "_PyType_GetDocFromInternalDoc" [(.field (.field (.var "descr") "d_method") "ml_name"), (.field (.field (.var "descr") "d_method") "ml_doc")]))) }

def c_Objects_descrobject_c_method_get_doc_L577_spec : Prop :=
  ∀ (h : CHeap) (o__descr : Nat) (a_closure : CVal),
    callCFuncRet c_Objects_descrobject_c_method_get_doc_L577_fn [(CVal.ptr o__descr), a_closure] h = (defaultCEnv "_PyType_GetDocFromInternalDoc" [(match (h.fields o__descr "d_method") with | CVal.ptr o => (h.fields o "ml_name", h) | _ => (CVal.opaque (toString "field:" ++ toString "ml_name") [(h.fields o__descr "d_method")], h)).1, (match (h.fields o__descr "d_method") with | CVal.ptr o => (h.fields o "ml_doc", h) | _ => (CVal.opaque (toString "field:" ++ toString "ml_doc") [(h.fields o__descr "d_method")], h)).1] h).1

theorem c_Objects_descrobject_c_method_get_doc_L577_thm : c_Objects_descrobject_c_method_get_doc_L577_spec := by unfold c_Objects_descrobject_c_method_get_doc_L577_spec c_Objects_descrobject_c_method_get_doc_L577_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:538-554` (`_queue_init`). -/
def c_Modules__interpqueuesmodule_c__queue_init_L538_fn : CFunc :=
  { name := "_queue_init"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 538
    lineEnd := 554
    params := ["queue", "maxsize", "defaults"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "check_unbound" [(.field (.var "defaults") "unboundop")])])) (.seq (.callAssign "mutex" "PyThread_allocate_lock" []) (.seq (.ifElse (.binop .eq (.var "mutex") (.int 0)) (.ret (.unop .neg (.int 12))) .nop) (.seq (.exprStmt (.opaque "compound_lit" [])) (.ret (.int 0)))))) }

def c_Modules__interpqueuesmodule_c__queue_init_L538_spec : Prop :=
  ∀ (h : CHeap) (a_queue : CVal) (a_maxsize : CVal) (o_defaults : Nat),
    (((evalBinOp .eq (defaultCEnv "PyThread_allocate_lock" [] (defaultCEnv "check_unbound" [(h.fields o_defaults "unboundop")] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queue_init_L538_fn [a_queue, a_maxsize, (CVal.ptr o_defaults)] h = (evalUnOp .neg (CVal.int 12)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyThread_allocate_lock" [] (defaultCEnv "check_unbound" [(h.fields o_defaults "unboundop")] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queue_init_L538_fn [a_queue, a_maxsize, (CVal.ptr o_defaults)] h = (CVal.int 0)))

theorem c_Modules__interpqueuesmodule_c__queue_init_L538_thm : c_Modules__interpqueuesmodule_c__queue_init_L538_spec := by unfold c_Modules__interpqueuesmodule_c__queue_init_L538_spec c_Modules__interpqueuesmodule_c__queue_init_L538_fn; c_wp

/-- Mirror of `Python/compile.c:947-951` (`_PyCompile_LookupCellvar`). -/
def c_Python_compile_c__PyCompile_LookupCellvar_L947_fn : CFunc :=
  { name := "_PyCompile_LookupCellvar"
    pyFile := "Python/compile.c"
    lineStart := 947
    lineEnd := 951
    params := ["c", "name"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.field (.field (.var "c") "u") "u_metadata") "u_cellvars")])) (.ret (.call "dict_lookup_arg" [(.field (.field (.field (.var "c") "u") "u_metadata") "u_cellvars"), (.var "name")]))) }

def c_Python_compile_c__PyCompile_LookupCellvar_L947_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat) (a_name : CVal),
    callCFuncRet c_Python_compile_c__PyCompile_LookupCellvar_L947_fn [(CVal.ptr o_c), a_name] h = (defaultCEnv "dict_lookup_arg" [(match (match (h.fields o_c "u") with | CVal.ptr o => (h.fields o "u_metadata", h) | _ => (CVal.opaque (toString "field:" ++ toString "u_metadata") [(h.fields o_c "u")], h)).1 with | CVal.ptr o => (h.fields o "u_cellvars", h) | _ => (CVal.opaque (toString "field:" ++ toString "u_cellvars") [(match (h.fields o_c "u") with | CVal.ptr o => (h.fields o "u_metadata", h) | _ => (CVal.opaque (toString "field:" ++ toString "u_metadata") [(h.fields o_c "u")], h)).1], h)).1, a_name] h).1

theorem c_Python_compile_c__PyCompile_LookupCellvar_L947_thm : c_Python_compile_c__PyCompile_LookupCellvar_L947_spec := by unfold c_Python_compile_c__PyCompile_LookupCellvar_L947_spec c_Python_compile_c__PyCompile_LookupCellvar_L947_fn; c_wp

/-- Mirror of `Python/compile.c:1280-1283` (`_PyCompile_Mangle`). -/
def c_Python_compile_c__PyCompile_Mangle_L1280_fn : CFunc :=
  { name := "_PyCompile_Mangle"
    pyFile := "Python/compile.c"
    lineStart := 1280
    lineEnd := 1283
    params := ["c", "name"]
    body := (.ret (.call "_Py_Mangle" [(.field (.field (.var "c") "u") "u_private"), (.var "name")])) }

def c_Python_compile_c__PyCompile_Mangle_L1280_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat) (a_name : CVal),
    callCFuncRet c_Python_compile_c__PyCompile_Mangle_L1280_fn [(CVal.ptr o_c), a_name] h = (defaultCEnv "_Py_Mangle" [(match (h.fields o_c "u") with | CVal.ptr o => (h.fields o "u_private", h) | _ => (CVal.opaque (toString "field:" ++ toString "u_private") [(h.fields o_c "u")], h)).1, a_name] h).1

theorem c_Python_compile_c__PyCompile_Mangle_L1280_thm : c_Python_compile_c__PyCompile_Mangle_L1280_spec := by unfold c_Python_compile_c__PyCompile_Mangle_L1280_spec c_Python_compile_c__PyCompile_Mangle_L1280_fn; c_wp

/-- Mirror of `Python/compile.c:1286-1289` (`_PyCompile_MaybeMangle`). -/
def c_Python_compile_c__PyCompile_MaybeMangle_L1286_fn : CFunc :=
  { name := "_PyCompile_MaybeMangle"
    pyFile := "Python/compile.c"
    lineStart := 1286
    lineEnd := 1289
    params := ["c", "name"]
    body := (.ret (.call "_Py_MaybeMangle" [(.field (.field (.var "c") "u") "u_private"), (.field (.field (.var "c") "u") "u_ste"), (.var "name")])) }

def c_Python_compile_c__PyCompile_MaybeMangle_L1286_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat) (a_name : CVal),
    callCFuncRet c_Python_compile_c__PyCompile_MaybeMangle_L1286_fn [(CVal.ptr o_c), a_name] h = (defaultCEnv "_Py_MaybeMangle" [(match (h.fields o_c "u") with | CVal.ptr o => (h.fields o "u_private", h) | _ => (CVal.opaque (toString "field:" ++ toString "u_private") [(h.fields o_c "u")], h)).1, (match (h.fields o_c "u") with | CVal.ptr o => (h.fields o "u_ste", h) | _ => (CVal.opaque (toString "field:" ++ toString "u_ste") [(h.fields o_c "u")], h)).1, a_name] h).1

theorem c_Python_compile_c__PyCompile_MaybeMangle_L1286_thm : c_Python_compile_c__PyCompile_MaybeMangle_L1286_spec := by unfold c_Python_compile_c__PyCompile_MaybeMangle_L1286_spec c_Python_compile_c__PyCompile_MaybeMangle_L1286_fn; c_wp

/-- Mirror of `Python/compile.c:1292-1295` (`_PyCompile_InstrSequence`). -/
def c_Python_compile_c__PyCompile_InstrSequence_L1292_fn : CFunc :=
  { name := "_PyCompile_InstrSequence"
    pyFile := "Python/compile.c"
    lineStart := 1292
    lineEnd := 1295
    params := ["c"]
    body := (.ret (.field (.field (.var "c") "u") "u_instr_sequence")) }

def c_Python_compile_c__PyCompile_InstrSequence_L1292_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    callCFuncRet c_Python_compile_c__PyCompile_InstrSequence_L1292_fn [(CVal.ptr o_c)] h = (match (h.fields o_c "u") with | CVal.ptr o => (h.fields o "u_instr_sequence", h) | _ => (CVal.opaque (toString "field:" ++ toString "u_instr_sequence") [(h.fields o_c "u")], h)).1

theorem c_Python_compile_c__PyCompile_InstrSequence_L1292_thm : c_Python_compile_c__PyCompile_InstrSequence_L1292_spec := by unfold c_Python_compile_c__PyCompile_InstrSequence_L1292_spec c_Python_compile_c__PyCompile_InstrSequence_L1292_fn; c_wp

/-- Mirror of `Python/compile.c:1327-1330` (`_PyCompile_FutureFeatures`). -/
def c_Python_compile_c__PyCompile_FutureFeatures_L1327_fn : CFunc :=
  { name := "_PyCompile_FutureFeatures"
    pyFile := "Python/compile.c"
    lineStart := 1327
    lineEnd := 1330
    params := ["c"]
    body := (.ret (.field (.field (.var "c") "c_future") "ff_features")) }

def c_Python_compile_c__PyCompile_FutureFeatures_L1327_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    callCFuncRet c_Python_compile_c__PyCompile_FutureFeatures_L1327_fn [(CVal.ptr o_c)] h = (match (h.fields o_c "c_future") with | CVal.ptr o => (h.fields o "ff_features", h) | _ => (CVal.opaque (toString "field:" ++ toString "ff_features") [(h.fields o_c "c_future")], h)).1

theorem c_Python_compile_c__PyCompile_FutureFeatures_L1327_thm : c_Python_compile_c__PyCompile_FutureFeatures_L1327_spec := by unfold c_Python_compile_c__PyCompile_FutureFeatures_L1327_spec c_Python_compile_c__PyCompile_FutureFeatures_L1327_fn; c_wp

/-- Mirror of `Python/compile.c:1339-1342` (`_PyCompile_SymtableEntry`). -/
def c_Python_compile_c__PyCompile_SymtableEntry_L1339_fn : CFunc :=
  { name := "_PyCompile_SymtableEntry"
    pyFile := "Python/compile.c"
    lineStart := 1339
    lineEnd := 1342
    params := ["c"]
    body := (.ret (.field (.field (.var "c") "u") "u_ste")) }

def c_Python_compile_c__PyCompile_SymtableEntry_L1339_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    callCFuncRet c_Python_compile_c__PyCompile_SymtableEntry_L1339_fn [(CVal.ptr o_c)] h = (match (h.fields o_c "u") with | CVal.ptr o => (h.fields o "u_ste", h) | _ => (CVal.opaque (toString "field:" ++ toString "u_ste") [(h.fields o_c "u")], h)).1

theorem c_Python_compile_c__PyCompile_SymtableEntry_L1339_thm : c_Python_compile_c__PyCompile_SymtableEntry_L1339_spec := by unfold c_Python_compile_c__PyCompile_SymtableEntry_L1339_spec c_Python_compile_c__PyCompile_SymtableEntry_L1339_fn; c_wp

/-- Mirror of `Python/compile.c:1351-1357` (`_PyCompile_IsInteractiveTopLevel`). -/
def c_Python_compile_c__PyCompile_IsInteractiveTopLevel_L1351_fn : CFunc :=
  { name := "_PyCompile_IsInteractiveTopLevel"
    pyFile := "Python/compile.c"
    lineStart := 1351
    lineEnd := 1357
    params := ["c"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "c") "c_stack") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.field (.var "c") "c_stack"), (.unop .addr (.var "PyList_Type"))])])) (.seq (.assignLocal "is_nested_scope" (.binop .gt (.call "__cwp_PyList_GET_SIZE" [(.field (.var "c") "c_stack")]) (.int 0))) (.ret (.binop .and (.field (.var "c") "c_interactive") (.unop .not (.var "is_nested_scope"))))))) }

def c_Python_compile_c__PyCompile_IsInteractiveTopLevel_L1351_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    callCFuncRet c_Python_compile_c__PyCompile_IsInteractiveTopLevel_L1351_fn [(CVal.ptr o_c)] h = (evalBinOp .and ((defaultCEnv "__cwp_PyList_GET_SIZE" [((defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_c "c_stack"), (evalUnOp .addr CVal.null)] h).2.fields o_c "c_stack")] (defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_c "c_stack"), (evalUnOp .addr CVal.null)] h).2).2.fields o_c "c_interactive") (evalUnOp .not (evalBinOp .gt (defaultCEnv "__cwp_PyList_GET_SIZE" [((defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_c "c_stack"), (evalUnOp .addr CVal.null)] h).2.fields o_c "c_stack")] (defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_c "c_stack"), (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0))))

theorem c_Python_compile_c__PyCompile_IsInteractiveTopLevel_L1351_thm : c_Python_compile_c__PyCompile_IsInteractiveTopLevel_L1351_spec := by unfold c_Python_compile_c__PyCompile_IsInteractiveTopLevel_L1351_spec c_Python_compile_c__PyCompile_IsInteractiveTopLevel_L1351_fn; c_wp

/-- Mirror of `Python/compile.c:1360-1363` (`_PyCompile_ScopeType`). -/
def c_Python_compile_c__PyCompile_ScopeType_L1360_fn : CFunc :=
  { name := "_PyCompile_ScopeType"
    pyFile := "Python/compile.c"
    lineStart := 1360
    lineEnd := 1363
    params := ["c"]
    body := (.ret (.field (.field (.var "c") "u") "u_scope_type")) }

def c_Python_compile_c__PyCompile_ScopeType_L1360_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    callCFuncRet c_Python_compile_c__PyCompile_ScopeType_L1360_fn [(CVal.ptr o_c)] h = (match (h.fields o_c "u") with | CVal.ptr o => (h.fields o "u_scope_type", h) | _ => (CVal.opaque (toString "field:" ++ toString "u_scope_type") [(h.fields o_c "u")], h)).1

theorem c_Python_compile_c__PyCompile_ScopeType_L1360_thm : c_Python_compile_c__PyCompile_ScopeType_L1360_spec := by unfold c_Python_compile_c__PyCompile_ScopeType_L1360_spec c_Python_compile_c__PyCompile_ScopeType_L1360_fn; c_wp

/-- Mirror of `Objects/descrobject.c:688-692` (`wrapperdescr_get_doc`). -/
def c_Objects_descrobject_c_wrapperdescr_get_doc_L688_fn : CFunc :=
  { name := "wrapperdescr_get_doc"
    pyFile := "Objects/descrobject.c"
    lineStart := 688
    lineEnd := 692
    params := ["self", "closure"]
    body := (.seq (.assignLocal "descr" (.var "self")) (.ret (.call "_PyType_GetDocFromInternalDoc" [(.field (.field (.var "descr") "d_base") "name"), (.field (.field (.var "descr") "d_base") "doc")]))) }

def c_Objects_descrobject_c_wrapperdescr_get_doc_L688_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_closure : CVal),
    callCFuncRet c_Objects_descrobject_c_wrapperdescr_get_doc_L688_fn [(CVal.ptr o_self), a_closure] h = (defaultCEnv "_PyType_GetDocFromInternalDoc" [(match (h.fields o_self "d_base") with | CVal.ptr o => (h.fields o "name", h) | _ => (CVal.opaque (toString "field:" ++ toString "name") [(h.fields o_self "d_base")], h)).1, (match (h.fields o_self "d_base") with | CVal.ptr o => (h.fields o "doc", h) | _ => (CVal.opaque (toString "field:" ++ toString "doc") [(h.fields o_self "d_base")], h)).1] h).1

theorem c_Objects_descrobject_c_wrapperdescr_get_doc_L688_thm : c_Objects_descrobject_c_wrapperdescr_get_doc_L688_spec := by unfold c_Objects_descrobject_c_wrapperdescr_get_doc_L688_spec c_Objects_descrobject_c_wrapperdescr_get_doc_L688_fn; c_wp

/-- Mirror of `Objects/descrobject.c:695-700` (`wrapperdescr_get_text_signature`). -/
def c_Objects_descrobject_c_wrapperdescr_get_text_signature_L695_fn : CFunc :=
  { name := "wrapperdescr_get_text_signature"
    pyFile := "Objects/descrobject.c"
    lineStart := 695
    lineEnd := 700
    params := ["self", "closure"]
    body := (.seq (.assignLocal "descr" (.var "self")) (.ret (.call "_PyType_GetTextSignatureFromInternalDoc" [(.field (.field (.var "descr") "d_base") "name"), (.field (.field (.var "descr") "d_base") "doc"), (.int 0)]))) }

def c_Objects_descrobject_c_wrapperdescr_get_text_signature_L695_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_closure : CVal),
    callCFuncRet c_Objects_descrobject_c_wrapperdescr_get_text_signature_L695_fn [(CVal.ptr o_self), a_closure] h = (defaultCEnv "_PyType_GetTextSignatureFromInternalDoc" [(match (h.fields o_self "d_base") with | CVal.ptr o => (h.fields o "name", h) | _ => (CVal.opaque (toString "field:" ++ toString "name") [(h.fields o_self "d_base")], h)).1, (match (h.fields o_self "d_base") with | CVal.ptr o => (h.fields o "doc", h) | _ => (CVal.opaque (toString "field:" ++ toString "doc") [(h.fields o_self "d_base")], h)).1, (CVal.int 0)] h).1

theorem c_Objects_descrobject_c_wrapperdescr_get_text_signature_L695_thm : c_Objects_descrobject_c_wrapperdescr_get_text_signature_L695_spec := by unfold c_Objects_descrobject_c_wrapperdescr_get_text_signature_L695_spec c_Objects_descrobject_c_wrapperdescr_get_text_signature_L695_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1411-1416` (`wrapper_objclass`). -/
def c_Objects_descrobject_c_wrapper_objclass_L1411_fn : CFunc :=
  { name := "wrapper_objclass"
    pyFile := "Objects/descrobject.c"
    lineStart := 1411
    lineEnd := 1416
    params := ["wp", "_unused_ignored"]
    body := (.seq (.assignLocal "c" (.field (.field (.var "wp") "descr") "d_type")) (.ret (.call "_Py_NewRef" [(.var "c")]))) }

def c_Objects_descrobject_c_wrapper_objclass_L1411_spec : Prop :=
  ∀ (h : CHeap) (o_wp : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_descrobject_c_wrapper_objclass_L1411_fn [(CVal.ptr o_wp), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [(match (h.fields o_wp "descr") with | CVal.ptr o => (h.fields o "d_type", h) | _ => (CVal.opaque (toString "field:" ++ toString "d_type") [(h.fields o_wp "descr")], h)).1] h).1

theorem c_Objects_descrobject_c_wrapper_objclass_L1411_thm : c_Objects_descrobject_c_wrapper_objclass_L1411_spec := by unfold c_Objects_descrobject_c_wrapper_objclass_L1411_spec c_Objects_descrobject_c_wrapper_objclass_L1411_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1419-1424` (`wrapper_name`). -/
def c_Objects_descrobject_c_wrapper_name_L1419_fn : CFunc :=
  { name := "wrapper_name"
    pyFile := "Objects/descrobject.c"
    lineStart := 1419
    lineEnd := 1424
    params := ["wp", "_unused_ignored"]
    body := (.seq (.assignLocal "s" (.field (.field (.field (.var "wp") "descr") "d_base") "name")) (.ret (.call "PyUnicode_FromString" [(.var "s")]))) }

def c_Objects_descrobject_c_wrapper_name_L1419_spec : Prop :=
  ∀ (h : CHeap) (o_wp : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_descrobject_c_wrapper_name_L1419_fn [(CVal.ptr o_wp), a__unused_ignored] h = (defaultCEnv "PyUnicode_FromString" [(match (match (h.fields o_wp "descr") with | CVal.ptr o => (h.fields o "d_base", h) | _ => (CVal.opaque (toString "field:" ++ toString "d_base") [(h.fields o_wp "descr")], h)).1 with | CVal.ptr o => (h.fields o "name", h) | _ => (CVal.opaque (toString "field:" ++ toString "name") [(match (h.fields o_wp "descr") with | CVal.ptr o => (h.fields o "d_base", h) | _ => (CVal.opaque (toString "field:" ++ toString "d_base") [(h.fields o_wp "descr")], h)).1], h)).1] h).1

theorem c_Objects_descrobject_c_wrapper_name_L1419_thm : c_Objects_descrobject_c_wrapper_name_L1419_spec := by unfold c_Objects_descrobject_c_wrapper_name_L1419_spec c_Objects_descrobject_c_wrapper_name_L1419_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-ctypes-cfield-c-PyCField-repr-L434"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["PyCField_repr"]
    statement := "PyCField_repr satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/cfield.c:434-456"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_PyCField_repr_L434_spec
    thm := some ``c_Modules__ctypes_cfield_c_PyCField_repr_L434_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-g-set-L718"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["g_set"]
    statement := "g_set satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/cfield.c:718-728"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_g_set_L718_spec
    thm := some ``c_Modules__ctypes_cfield_c_g_set_L718_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-d-set-L741"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["d_set"]
    statement := "d_set satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/cfield.c:741-751"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_d_set_L741_spec
    thm := some ``c_Modules__ctypes_cfield_c_d_set_L741_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-d-set-sw-L925"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["d_set_sw"]
    statement := "d_set_sw satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/cfield.c:925-941"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_d_set_sw_L925_spec
    thm := some ``c_Modules__ctypes_cfield_c_d_set_sw_L925_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-f-set-L956"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["f_set"]
    statement := "f_set satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/cfield.c:956-966"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_f_set_L956_spec
    thm := some ``c_Modules__ctypes_cfield_c_f_set_L956_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-f-set-sw-L978"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["f_set_sw"]
    statement := "f_set_sw satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/cfield.c:978-994"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_f_set_sw_L978_spec
    thm := some ``c_Modules__ctypes_cfield_c_f_set_sw_L978_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-O-get-L1019"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["O_get"]
    statement := "O_get satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/cfield.c:1019-1031"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_O_get_L1019_spec
    thm := some ``c_Modules__ctypes_cfield_c_O_get_L1019_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-P-set-L1404"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["P_set"]
    statement := "P_set satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_ctypes/cfield.c:1404-1433"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_P_set_L1404_spec
    thm := some ``c_Modules__ctypes_cfield_c_P_set_L1404_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-ctypes-get-complex-type-formats-L1766"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["_ctypes_get_complex_type_formats"]
    statement := "_ctypes_get_complex_type_formats satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/cfield.c:1766-1773"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c__ctypes_get_complex_type_formats_L1766_spec
    thm := some ``c_Modules__ctypes_cfield_c__ctypes_get_complex_type_formats_L1766_thm },
  { id := "c-wp-Modules-decimal-decimal-c-init-extended-context-L1615"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["init_extended_context"]
    statement := "init_extended_context satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_decimal/_decimal.c:1615-1624"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_init_extended_context_L1615_spec
    thm := some ``c_Modules__decimal__decimal_c_init_extended_context_L1615_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-to-sci-string-impl-L7181"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_to_sci_string_impl"]
    statement := "_decimal_Context_to_sci_string_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:7181-7203"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_to_sci_string_impl_L7181_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_to_sci_string_impl_L7181_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-to-eng-string-impl-L7212"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_to_eng_string_impl"]
    statement := "_decimal_Context_to_eng_string_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:7212-7234"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_to_eng_string_impl_L7212_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_to_eng_string_impl_L7212_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-add-new-exception-L185"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["add_new_exception"]
    statement := "add_new_exception satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:185-198"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_add_new_exception_L185_spec
    thm := some ``c_Modules__interpchannelsmodule_c_add_new_exception_L185_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-BinaryWriter-get-total-samples-L1987"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["BinaryWriter_get_total_samples"]
    statement := "BinaryWriter_get_total_samples satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/module.c:1987-1995"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c_BinaryWriter_get_total_samples_L1987_spec
    thm := some ``c_Modules__remote_debugging_module_c_BinaryWriter_get_total_samples_L1987_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-BinaryWriter-get-limit-reached-L1998"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["BinaryWriter_get_limit_reached"]
    statement := "BinaryWriter_get_limit_reached satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/module.c:1998-2002"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c_BinaryWriter_get_limit_reached_L1998_spec
    thm := some ``c_Modules__remote_debugging_module_c_BinaryWriter_get_limit_reached_L1998_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-BinaryReader-get-sample-count-L2222"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["BinaryReader_get_sample_count"]
    statement := "BinaryReader_get_sample_count satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/module.c:2222-2228"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c_BinaryReader_get_sample_count_L2222_spec
    thm := some ``c_Modules__remote_debugging_module_c_BinaryReader_get_sample_count_L2222_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-BinaryReader-get-sample-interval-us-L2231"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["BinaryReader_get_sample_interval_us"]
    statement := "BinaryReader_get_sample_interval_us satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/module.c:2231-2237"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c_BinaryReader_get_sample_interval_us_L2231_spec
    thm := some ``c_Modules__remote_debugging_module_c_BinaryReader_get_sample_interval_us_L2231_thm },
  { id := "c-wp-Objects-codeobject-c-next-code-delta-L1108"
    pyFile := "Objects/codeobject.c"
    pyFns := ["next_code_delta"]
    statement := "next_code_delta satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:1108-1112"
    status := .proven
    prop := ``c_Objects_codeobject_c_next_code_delta_L1108_spec
    thm := some ``c_Objects_codeobject_c_next_code_delta_L1108_thm },
  { id := "c-wp-Objects-codeobject-c-read-byte-L1130"
    pyFile := "Objects/codeobject.c"
    pyFns := ["read_byte"]
    statement := "read_byte satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:1130-1133"
    status := .proven
    prop := ``c_Objects_codeobject_c_read_byte_L1130_spec
    thm := some ``c_Objects_codeobject_c_read_byte_L1130_thm },
  { id := "c-wp-Objects-codeobject-c-at-end-L1277"
    pyFile := "Objects/codeobject.c"
    pyFns := ["at_end"]
    statement := "at_end satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:1277-1279"
    status := .proven
    prop := ``c_Objects_codeobject_c_at_end_L1277_spec
    thm := some ``c_Objects_codeobject_c_at_end_L1277_thm },
  { id := "c-wp-Objects-descrobject-c-method-enter-call-L298"
    pyFile := "Objects/descrobject.c"
    pyFns := ["method_enter_call"]
    statement := "method_enter_call satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/descrobject.c:298-304"
    status := .proven
    prop := ``c_Objects_descrobject_c_method_enter_call_L298_spec
    thm := some ``c_Objects_descrobject_c_method_enter_call_L298_thm },
  { id := "c-wp-Objects-descrobject-c-method-get-doc-L577"
    pyFile := "Objects/descrobject.c"
    pyFns := ["method_get_doc"]
    statement := "method_get_doc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:577-581"
    status := .proven
    prop := ``c_Objects_descrobject_c_method_get_doc_L577_spec
    thm := some ``c_Objects_descrobject_c_method_get_doc_L577_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-init-L538"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queue_init"]
    statement := "_queue_init satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:538-554"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queue_init_L538_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queue_init_L538_thm },
  { id := "c-wp-Python-compile-c-PyCompile-LookupCellvar-L947"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_LookupCellvar"]
    statement := "_PyCompile_LookupCellvar satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/compile.c:947-951"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_LookupCellvar_L947_spec
    thm := some ``c_Python_compile_c__PyCompile_LookupCellvar_L947_thm },
  { id := "c-wp-Python-compile-c-PyCompile-Mangle-L1280"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_Mangle"]
    statement := "_PyCompile_Mangle satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/compile.c:1280-1283"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_Mangle_L1280_spec
    thm := some ``c_Python_compile_c__PyCompile_Mangle_L1280_thm },
  { id := "c-wp-Python-compile-c-PyCompile-MaybeMangle-L1286"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_MaybeMangle"]
    statement := "_PyCompile_MaybeMangle satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/compile.c:1286-1289"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_MaybeMangle_L1286_spec
    thm := some ``c_Python_compile_c__PyCompile_MaybeMangle_L1286_thm },
  { id := "c-wp-Python-compile-c-PyCompile-InstrSequence-L1292"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_InstrSequence"]
    statement := "_PyCompile_InstrSequence satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/compile.c:1292-1295"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_InstrSequence_L1292_spec
    thm := some ``c_Python_compile_c__PyCompile_InstrSequence_L1292_thm },
  { id := "c-wp-Python-compile-c-PyCompile-FutureFeatures-L1327"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_FutureFeatures"]
    statement := "_PyCompile_FutureFeatures satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/compile.c:1327-1330"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_FutureFeatures_L1327_spec
    thm := some ``c_Python_compile_c__PyCompile_FutureFeatures_L1327_thm },
  { id := "c-wp-Python-compile-c-PyCompile-SymtableEntry-L1339"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_SymtableEntry"]
    statement := "_PyCompile_SymtableEntry satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/compile.c:1339-1342"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_SymtableEntry_L1339_spec
    thm := some ``c_Python_compile_c__PyCompile_SymtableEntry_L1339_thm },
  { id := "c-wp-Python-compile-c-PyCompile-IsInteractiveTopLevel-L1351"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_IsInteractiveTopLevel"]
    statement := "_PyCompile_IsInteractiveTopLevel satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/compile.c:1351-1357"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_IsInteractiveTopLevel_L1351_spec
    thm := some ``c_Python_compile_c__PyCompile_IsInteractiveTopLevel_L1351_thm },
  { id := "c-wp-Python-compile-c-PyCompile-ScopeType-L1360"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_ScopeType"]
    statement := "_PyCompile_ScopeType satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/compile.c:1360-1363"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_ScopeType_L1360_spec
    thm := some ``c_Python_compile_c__PyCompile_ScopeType_L1360_thm },
  { id := "c-wp-Objects-descrobject-c-wrapperdescr-get-doc-L688"
    pyFile := "Objects/descrobject.c"
    pyFns := ["wrapperdescr_get_doc"]
    statement := "wrapperdescr_get_doc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:688-692"
    status := .proven
    prop := ``c_Objects_descrobject_c_wrapperdescr_get_doc_L688_spec
    thm := some ``c_Objects_descrobject_c_wrapperdescr_get_doc_L688_thm },
  { id := "c-wp-Objects-descrobject-c-wrapperdescr-get-text-signature-L695"
    pyFile := "Objects/descrobject.c"
    pyFns := ["wrapperdescr_get_text_signature"]
    statement := "wrapperdescr_get_text_signature satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:695-700"
    status := .proven
    prop := ``c_Objects_descrobject_c_wrapperdescr_get_text_signature_L695_spec
    thm := some ``c_Objects_descrobject_c_wrapperdescr_get_text_signature_L695_thm },
  { id := "c-wp-Objects-descrobject-c-wrapper-objclass-L1411"
    pyFile := "Objects/descrobject.c"
    pyFns := ["wrapper_objclass"]
    statement := "wrapper_objclass satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1411-1416"
    status := .proven
    prop := ``c_Objects_descrobject_c_wrapper_objclass_L1411_spec
    thm := some ``c_Objects_descrobject_c_wrapper_objclass_L1411_thm },
  { id := "c-wp-Objects-descrobject-c-wrapper-name-L1419"
    pyFile := "Objects/descrobject.c"
    pyFns := ["wrapper_name"]
    statement := "wrapper_name satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1419-1424"
    status := .proven
    prop := ``c_Objects_descrobject_c_wrapper_name_L1419_spec
    thm := some ``c_Objects_descrobject_c_wrapper_name_L1419_thm }
]

end PyLean.CWP.CWave18a
