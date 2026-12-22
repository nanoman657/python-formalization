import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave27e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_abc.c:271-288` (`_abc__reset_registry`). -/
def c_Modules__abc_c__abc__reset_registry_L271_fn : CFunc :=
  { name := "_abc__reset_registry"
    pyFile := "Modules/_abc.c"
    lineStart := 271
    lineEnd := 288
    params := ["module", "self"]
    body := (.seq (.callAssign "impl" "_get_impl" [(.var "module"), (.var "self")]) (.seq (.ifElse (.binop .eq (.var "impl") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "impl")])) (.seq (.assignLocal "registry" (.field (.var "impl") "_abc_registry")) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.seq (.ifElse (.binop .and (.binop .ne (.var "registry") (.int 0)) (.binop .lt (.call "PySet_Clear" [(.var "registry")]) (.int 0))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "impl")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "impl")])) (.ret (.call "__cwp_Py_None" []))))))))) }

def c_Modules__abc_c__abc__reset_registry_L271_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_self : CVal),
    (let s_1 := defaultCEnv "_get_impl" [a_module, a_self] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__reset_registry_L271_fn [a_module, a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_impl" [a_module, a_self] h; let s_2 := defaultCEnv "PySet_Clear" [(fieldVal s_1.2 s_1.1 "_abc_registry")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne (fieldVal s_1.2 s_1.1 "_abc_registry") (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__reset_registry_L271_fn [a_module, a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_impl" [a_module, a_self] h; let s_2 := defaultCEnv "PySet_Clear" [(fieldVal s_1.2 s_1.1 "_abc_registry")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne (fieldVal s_1.2 s_1.1 "_abc_registry") (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Modules__abc_c__abc__reset_registry_L271_fn [a_module, a_self] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__abc_c__abc__reset_registry_L271_thm : c_Modules__abc_c__abc__reset_registry_L271_spec := by unfold c_Modules__abc_c__abc__reset_registry_L271_spec c_Modules__abc_c__abc__reset_registry_L271_fn; c_wp_loop

/-- Mirror of `Modules/_abc.c:302-325` (`_abc__reset_caches`). -/
def c_Modules__abc_c__abc__reset_caches_L302_fn : CFunc :=
  { name := "_abc__reset_caches"
    pyFile := "Modules/_abc.c"
    lineStart := 302
    lineEnd := 325
    params := ["module", "self"]
    body := (.seq (.callAssign "impl" "_get_impl" [(.var "module"), (.var "self")]) (.seq (.ifElse (.binop .eq (.var "impl") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "impl")])) (.seq (.assignLocal "cache" (.field (.var "impl") "_abc_cache")) (.seq (.assignLocal "negative_cache" (.field (.var "impl") "_abc_negative_cache")) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.seq (.ifElse (.binop .and (.binop .ne (.var "cache") (.int 0)) (.binop .lt (.call "PySet_Clear" [(.var "cache")]) (.int 0))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "impl")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "negative_cache") (.int 0)) (.binop .lt (.call "PySet_Clear" [(.var "negative_cache")]) (.int 0))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "impl")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "impl")])) (.ret (.call "__cwp_Py_None" []))))))))))) }

def c_Modules__abc_c__abc__reset_caches_L302_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_self : CVal),
    (let s_1 := defaultCEnv "_get_impl" [a_module, a_self] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__reset_caches_L302_fn [a_module, a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_impl" [a_module, a_self] h; let s_2 := defaultCEnv "PySet_Clear" [(fieldVal s_1.2 s_1.1 "_abc_cache")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne (fieldVal s_1.2 s_1.1 "_abc_cache") (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__reset_caches_L302_fn [a_module, a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_impl" [a_module, a_self] h; let s_2 := defaultCEnv "PySet_Clear" [(fieldVal s_1.2 s_1.1 "_abc_cache")] s_1.2; let s_3 := defaultCEnv "PySet_Clear" [(fieldVal s_1.2 s_1.1 "_abc_negative_cache")] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne (fieldVal s_1.2 s_1.1 "_abc_cache") (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .ne (fieldVal s_1.2 s_1.1 "_abc_negative_cache") (CVal.int 0)) (evalBinOp .lt s_3.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__reset_caches_L302_fn [a_module, a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_impl" [a_module, a_self] h; let s_2 := defaultCEnv "PySet_Clear" [(fieldVal s_1.2 s_1.1 "_abc_cache")] s_1.2; let s_3 := defaultCEnv "PySet_Clear" [(fieldVal s_1.2 s_1.1 "_abc_negative_cache")] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne (fieldVal s_1.2 s_1.1 "_abc_cache") (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .ne (fieldVal s_1.2 s_1.1 "_abc_negative_cache") (CVal.int 0)) (evalBinOp .lt s_3.1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Modules__abc_c__abc__reset_caches_L302_fn [a_module, a_self] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__abc_c__abc__reset_caches_L302_thm : c_Modules__abc_c__abc__reset_caches_L302_spec := by unfold c_Modules__abc_c__abc__reset_caches_L302_spec c_Modules__abc_c__abc__reset_caches_L302_fn; c_wp_loop

/-- Mirror of `Modules/_abc.c:341-358` (`_abc__get_dump`). -/
def c_Modules__abc_c__abc__get_dump_L341_fn : CFunc :=
  { name := "_abc__get_dump"
    pyFile := "Modules/_abc.c"
    lineStart := 341
    lineEnd := 358
    params := ["module", "self"]
    body := (.seq (.callAssign "impl" "_get_impl" [(.var "module"), (.var "self")]) (.seq (.ifElse (.binop .eq (.var "impl") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "impl")])) (.seq (.callAssign "res" "Py_BuildValue" [(.str "NNNK"), (.call "PySet_New" [(.field (.var "impl") "_abc_registry")]), (.call "PySet_New" [(.field (.var "impl") "_abc_cache")]), (.call "PySet_New" [(.field (.var "impl") "_abc_negative_cache")]), (.call "get_cache_version" [(.var "impl")])]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "impl")])) (.ret (.var "res")))))))) }

def c_Modules__abc_c__abc__get_dump_L341_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_self : CVal),
    (let s_1 := defaultCEnv "_get_impl" [a_module, a_self] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__get_dump_L341_fn [a_module, a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_impl" [a_module, a_self] h; let s_2 := defaultCEnv "PySet_New" [(fieldVal s_1.2 s_1.1 "_abc_registry")] s_1.2; let s_3 := defaultCEnv "PySet_New" [(fieldVal s_2.2 s_1.1 "_abc_cache")] s_2.2; let s_4 := defaultCEnv "PySet_New" [(fieldVal s_3.2 s_1.1 "_abc_negative_cache")] s_3.2; let s_5 := defaultCEnv "get_cache_version" [s_1.1] s_4.2; let s_6 := defaultCEnv "Py_BuildValue" [(CVal.str "NNNK"), s_2.1, s_3.1, s_4.1, s_5.1] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__abc_c__abc__get_dump_L341_fn [a_module, a_self] h = s_6.1)))

theorem c_Modules__abc_c__abc__get_dump_L341_thm : c_Modules__abc_c__abc__get_dump_L341_spec := by unfold c_Modules__abc_c__abc__get_dump_L341_spec c_Modules__abc_c__abc__get_dump_L341_fn; c_wp_loop

/-- Mirror of `Modules/_io/fileio.c:198-218` (`fileio_new`). -/
def c_Modules__io_fileio_c_fileio_new_L198_fn : CFunc :=
  { name := "fileio_new"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 198
    lineEnd := 218
    params := ["type", "args", "kwds"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "fd" (.unop .neg (.int 1))) (.seq (.assignField (.var "self") "created" (.int 0)) (.seq (.assignField (.var "self") "readable" (.int 0)) (.seq (.assignField (.var "self") "writable" (.int 0)) (.seq (.assignField (.var "self") "appending" (.int 0)) (.seq (.assignField (.var "self") "seekable" (.unop .neg (.int 1))) (.seq (.assignField (.var "self") "truncate" (.int 0)) (.seq (.assignField (.var "self") "stat_atopen" (.int 0)) (.seq (.assignField (.var "self") "closefd" (.int 1)) (.seq (.assignField (.var "self") "weakreflist" (.int 0)) (.ret (.var "self"))))))))))))))) }

def c_Modules__io_fileio_c_fileio_new_L198_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_fileio_c_fileio_new_L198_fn [a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_fileio_c_fileio_new_L198_fn [a_type, a_args, a_kwds] h = s_1.1)))

theorem c_Modules__io_fileio_c_fileio_new_L198_thm : c_Modules__io_fileio_c_fileio_new_L198_spec := by unfold c_Modules__io_fileio_c_fileio_new_L198_spec c_Modules__io_fileio_c_fileio_new_L198_fn; c_wp_loop

/-- Mirror of `Modules/_io/fileio.c:683-709` (`_io_FileIO_readinto_impl`). -/
def c_Modules__io_fileio_c__io_FileIO_readinto_impl_L683_fn : CFunc :=
  { name := "_io_FileIO_readinto_impl"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 683
    lineEnd := 709
    params := ["self", "cls", "buffer"]
    body := (.seq (.ifElse (.binop .lt (.field (.var "self") "fd") (.int 0)) (.ret (.call "err_closed" [])) .nop) (.seq (.ifElse (.unop .not (.field (.var "self") "readable")) (.seq (.callAssign "state" "get_io_state_by_cls" [(.var "cls")]) (.ret (.call "err_mode" [(.var "state"), (.str "reading")]))) .nop) (.seq (.callAssign "n" "_Py_read" [(.field (.var "self") "fd"), (.field (.var "buffer") "buf"), (.field (.var "buffer") "len")]) (.seq (.assignLocal "err" (.unop .deref (.call "__errno_location" []))) (.seq (.ifElse (.binop .eq (.var "n") (.unop .neg (.int 1))) (.seq (.ifElse (.binop .eq (.var "err") (.int 11)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.unop .addr (.opaque "Py_None" [])))) .nop) (.ret (.int 0))) .nop) (.ret (.call "PyLong_FromSsize_t" [(.var "n")]))))))) }

def c_Modules__io_fileio_c__io_FileIO_readinto_impl_L683_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (o_buffer : Nat),
    (let s_1 := defaultCEnv "err_closed" [] h; (((evalBinOp .lt (h.fields o_self "fd") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_readinto_impl_L683_fn [(CVal.ptr o_self), a_cls, (CVal.ptr o_buffer)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "get_io_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "err_mode" [s_1.1, (CVal.str "reading")] s_1.2; (((evalBinOp .lt (h.fields o_self "fd") (CVal.int 0))).truthy = false → ((evalUnOp .not (h.fields o_self "readable"))).truthy = true → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_readinto_impl_L683_fn [(CVal.ptr o_self), a_cls, (CVal.ptr o_buffer)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_read" [(h.fields o_self "fd"), (h.fields o_buffer "buf"), (h.fields o_buffer "len")] h; let s_2 := defaultCEnv "__errno_location" [] s_1.2; (((evalBinOp .lt (h.fields o_self "fd") (CVal.int 0))).truthy = false → ((evalUnOp .not (h.fields o_self "readable"))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .eq (evalUnOp .deref s_2.1) (CVal.int 11))).truthy = true → ((callCFuncHeap c_Modules__io_fileio_c__io_FileIO_readinto_impl_L683_fn [(CVal.ptr o_self), a_cls, (CVal.ptr o_buffer)] h).exc = none ∧ callCFuncRet c_Modules__io_fileio_c__io_FileIO_readinto_impl_L683_fn [(CVal.ptr o_self), a_cls, (CVal.ptr o_buffer)] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "_Py_read" [(h.fields o_self "fd"), (h.fields o_buffer "buf"), (h.fields o_buffer "len")] h; let s_2 := defaultCEnv "__errno_location" [] s_1.2; (((evalBinOp .lt (h.fields o_self "fd") (CVal.int 0))).truthy = false → ((evalUnOp .not (h.fields o_self "readable"))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .eq (evalUnOp .deref s_2.1) (CVal.int 11))).truthy = false → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_readinto_impl_L683_fn [(CVal.ptr o_self), a_cls, (CVal.ptr o_buffer)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_read" [(h.fields o_self "fd"), (h.fields o_buffer "buf"), (h.fields o_buffer "len")] h; let s_2 := defaultCEnv "__errno_location" [] s_1.2; let s_3 := defaultCEnv "PyLong_FromSsize_t" [s_1.1] s_2.2; (((evalBinOp .lt (h.fields o_self "fd") (CVal.int 0))).truthy = false → ((evalUnOp .not (h.fields o_self "readable"))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_readinto_impl_L683_fn [(CVal.ptr o_self), a_cls, (CVal.ptr o_buffer)] h = s_3.1)))

theorem c_Modules__io_fileio_c__io_FileIO_readinto_impl_L683_thm : c_Modules__io_fileio_c__io_FileIO_readinto_impl_L683_spec := by unfold c_Modules__io_fileio_c__io_FileIO_readinto_impl_L683_spec c_Modules__io_fileio_c__io_FileIO_readinto_impl_L683_fn; c_wp_loop

/-- Mirror of `Modules/_io/fileio.c:927-953` (`_io_FileIO_write_impl`). -/
def c_Modules__io_fileio_c__io_FileIO_write_impl_L927_fn : CFunc :=
  { name := "_io_FileIO_write_impl"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 927
    lineEnd := 953
    params := ["self", "cls", "b"]
    body := (.seq (.ifElse (.binop .lt (.field (.var "self") "fd") (.int 0)) (.ret (.call "err_closed" [])) .nop) (.seq (.ifElse (.unop .not (.field (.var "self") "writable")) (.seq (.callAssign "state" "get_io_state_by_cls" [(.var "cls")]) (.ret (.call "err_mode" [(.var "state"), (.str "writing")]))) .nop) (.seq (.callAssign "n" "_Py_write" [(.field (.var "self") "fd"), (.field (.var "b") "buf"), (.field (.var "b") "len")]) (.seq (.assignLocal "err" (.unop .deref (.call "__errno_location" []))) (.seq (.ifElse (.binop .lt (.var "n") (.int 0)) (.seq (.ifElse (.binop .eq (.var "err") (.int 11)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.unop .addr (.opaque "Py_None" [])))) .nop) (.ret (.int 0))) .nop) (.ret (.call "PyLong_FromSsize_t" [(.var "n")]))))))) }

def c_Modules__io_fileio_c__io_FileIO_write_impl_L927_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (o_b : Nat),
    (let s_1 := defaultCEnv "err_closed" [] h; (((evalBinOp .lt (h.fields o_self "fd") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_write_impl_L927_fn [(CVal.ptr o_self), a_cls, (CVal.ptr o_b)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "get_io_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "err_mode" [s_1.1, (CVal.str "writing")] s_1.2; (((evalBinOp .lt (h.fields o_self "fd") (CVal.int 0))).truthy = false → ((evalUnOp .not (h.fields o_self "writable"))).truthy = true → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_write_impl_L927_fn [(CVal.ptr o_self), a_cls, (CVal.ptr o_b)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_write" [(h.fields o_self "fd"), (h.fields o_b "buf"), (h.fields o_b "len")] h; let s_2 := defaultCEnv "__errno_location" [] s_1.2; (((evalBinOp .lt (h.fields o_self "fd") (CVal.int 0))).truthy = false → ((evalUnOp .not (h.fields o_self "writable"))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (evalUnOp .deref s_2.1) (CVal.int 11))).truthy = true → ((callCFuncHeap c_Modules__io_fileio_c__io_FileIO_write_impl_L927_fn [(CVal.ptr o_self), a_cls, (CVal.ptr o_b)] h).exc = none ∧ callCFuncRet c_Modules__io_fileio_c__io_FileIO_write_impl_L927_fn [(CVal.ptr o_self), a_cls, (CVal.ptr o_b)] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "_Py_write" [(h.fields o_self "fd"), (h.fields o_b "buf"), (h.fields o_b "len")] h; let s_2 := defaultCEnv "__errno_location" [] s_1.2; (((evalBinOp .lt (h.fields o_self "fd") (CVal.int 0))).truthy = false → ((evalUnOp .not (h.fields o_self "writable"))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (evalUnOp .deref s_2.1) (CVal.int 11))).truthy = false → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_write_impl_L927_fn [(CVal.ptr o_self), a_cls, (CVal.ptr o_b)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_write" [(h.fields o_self "fd"), (h.fields o_b "buf"), (h.fields o_b "len")] h; let s_2 := defaultCEnv "__errno_location" [] s_1.2; let s_3 := defaultCEnv "PyLong_FromSsize_t" [s_1.1] s_2.2; (((evalBinOp .lt (h.fields o_self "fd") (CVal.int 0))).truthy = false → ((evalUnOp .not (h.fields o_self "writable"))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_write_impl_L927_fn [(CVal.ptr o_self), a_cls, (CVal.ptr o_b)] h = s_3.1)))

theorem c_Modules__io_fileio_c__io_FileIO_write_impl_L927_thm : c_Modules__io_fileio_c__io_FileIO_write_impl_L927_spec := by unfold c_Modules__io_fileio_c__io_FileIO_write_impl_L927_spec c_Modules__io_fileio_c__io_FileIO_write_impl_L927_fn; c_wp_loop

/-- Mirror of `Modules/_io/fileio.c:1179-1214` (`fileio_repr`). -/
def c_Modules__io_fileio_c_fileio_repr_L1179_fn : CFunc :=
  { name := "fileio_repr"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 1179
    lineEnd := 1214
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "type_name" (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_name")) (.seq (.ifElse (.binop .lt (.field (.var "self") "fd") (.int 0)) (.ret (.call "PyUnicode_FromFormat" [(.str "<%.100s [closed]>"), (.var "type_name")])) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "self"), (.unop .addr (.opaque "_Py_ID:name" [])), (.unop .addr (.var "nameobj"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "nameobj") (.int 0)) (.callAssign "res" "PyUnicode_FromFormat" [(.str "<%.100s fd=%d mode='%s' closefd=%s>"), (.var "type_name"), (.field (.var "self") "fd"), (.call "mode_string" [(.var "self")]), (.ite (.field (.var "self") "closefd") (.str "True") (.str "False"))]) (.seq (.callAssign "status" "Py_ReprEnter" [(.var "self")]) (.seq (.assignLocal "res" (.int 0)) (.seq (.ifElse (.binop .eq (.var "status") (.int 0)) (.seq (.callAssign "res" "PyUnicode_FromFormat" [(.str "<%.100s name=%R mode='%s' closefd=%s>"), (.var "type_name"), (.var "nameobj"), (.call "mode_string" [(.var "self")]), (.ite (.field (.var "self") "closefd") (.str "True") (.str "False"))]) (.exprStmt (.call "Py_ReprLeave" [(.var "self")]))) (.ifElse (.binop .gt (.var "status") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeError"), (.str "reentrant call inside %.100s.__repr__"), (.var "type_name")])) .nop)) (.exprStmt (.call "Py_DECREF" [(.var "nameobj")])))))) (.ret (.var "res"))))))) }

def c_Modules__io_fileio_c_fileio_repr_L1179_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<%.100s [closed]>"), (fieldVal s_1.2 s_1.1 "tp_name")] s_1.2; (((evalBinOp .lt (s_1.2.fields o_op "fd") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_fileio_c_fileio_repr_L1179_fn [(CVal.ptr o_op)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [(CVal.ptr o_op), (evalUnOp .addr (CVal.opaque "_Py_ID:name" [])), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt (s_1.2.fields o_op "fd") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_fileio_c_fileio_repr_L1179_fn [(CVal.ptr o_op)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [(CVal.ptr o_op), (evalUnOp .addr (CVal.opaque "_Py_ID:name" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "Py_ReprEnter" [(CVal.ptr o_op)] s_2.2; let s_4 := defaultCEnv "mode_string" [(CVal.ptr o_op)] s_3.2; let s_5 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<%.100s name=%R mode='%s' closefd=%s>"), (fieldVal s_1.2 s_1.1 "tp_name"), CVal.null, s_4.1, (if ((s_4.2.fields o_op "closefd")).truthy then ((CVal.str "True"), s_4.2) else ((CVal.str "False"), s_4.2)).1] (if ((s_4.2.fields o_op "closefd")).truthy then ((CVal.str "True"), s_4.2) else ((CVal.str "False"), s_4.2)).2; (((evalBinOp .lt (s_1.2.fields o_op "fd") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_fileio_c_fileio_repr_L1179_fn [(CVal.ptr o_op)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [(CVal.ptr o_op), (evalUnOp .addr (CVal.opaque "_Py_ID:name" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "Py_ReprEnter" [(CVal.ptr o_op)] s_2.2; (((evalBinOp .lt (s_1.2.fields o_op "fd") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_fileio_c_fileio_repr_L1179_fn [(CVal.ptr o_op)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_fileio_c_fileio_repr_L1179_fn [(CVal.ptr o_op)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [(CVal.ptr o_op), (evalUnOp .addr (CVal.opaque "_Py_ID:name" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "Py_ReprEnter" [(CVal.ptr o_op)] s_2.2; (((evalBinOp .lt (s_1.2.fields o_op "fd") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_fileio_c_fileio_repr_L1179_fn [(CVal.ptr o_op)] h = (CVal.int 0))))

theorem c_Modules__io_fileio_c_fileio_repr_L1179_thm : c_Modules__io_fileio_c_fileio_repr_L1179_spec := by unfold c_Modules__io_fileio_c_fileio_repr_L1179_spec c_Modules__io_fileio_c_fileio_repr_L1179_fn; c_wp_loop

/-- Mirror of `Modules/mathmodule.c:172-180` (`tl_fma`). -/
def c_Modules_mathmodule_c_tl_fma_L172_fn : CFunc :=
  { name := "tl_fma"
    pyFile := "Modules/mathmodule.c"
    lineStart := 172
    lineEnd := 180
    params := ["x", "y", "total"]
    body := (.seq (.callAssign "pr" "dl_mul" [(.var "x"), (.var "y")]) (.seq (.callAssign "sm" "dl_sum" [(.field (.var "total") "hi"), (.field (.var "pr") "hi")]) (.seq (.callAssign "r1" "dl_sum" [(.field (.var "total") "lo"), (.field (.var "pr") "lo")]) (.seq (.callAssign "r2" "dl_sum" [(.field (.var "r1") "hi"), (.field (.var "sm") "lo")]) (.ret (.opaque "compound_lit" [])))))) }

def c_Modules_mathmodule_c_tl_fma_L172_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal) (a_y : CVal) (o_total : Nat),
    (callCFuncRet c_Modules_mathmodule_c_tl_fma_L172_fn [a_x, a_y, (CVal.ptr o_total)] h = (CVal.opaque "compound_lit" []))

theorem c_Modules_mathmodule_c_tl_fma_L172_thm : c_Modules_mathmodule_c_tl_fma_L172_spec := by unfold c_Modules_mathmodule_c_tl_fma_L172_spec c_Modules_mathmodule_c_tl_fma_L172_fn; c_wp_loop

/-- Mirror of `Modules/mathmodule.c:223-254` (`m_sinpi`). -/
def c_Modules_mathmodule_c_m_sinpi_L223_fn : CFunc :=
  { name := "m_sinpi"
    pyFile := "Modules/mathmodule.c"
    lineStart := 223
    lineEnd := 254
    params := ["x"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "__builtin_isfinite" [(.var "x")])])) (.seq (.callAssign "y" "fmod" [(.call "fabs" [(.var "x")]), (.opaque "float_2" [])]) (.seq (.callAssign "n" "round" [(.binop .mul (.opaque "float_2" []) (.var "y"))]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .le (.int 0) (.var "n")) (.binop .le (.var "n") (.int 4)))])) (.seq (.switch (.var "n") [(0, (.callAssign "r" "sin" [(.binop .mul (.var "pi") (.var "y"))])), (1, (.callAssign "r" "cos" [(.binop .mul (.var "pi") (.binop .sub (.var "y") (.opaque "float_0.5" [])))])), (2, (.callAssign "r" "sin" [(.binop .mul (.var "pi") (.binop .sub (.opaque "float_1" []) (.var "y")))])), (3, (.assignLocal "r" (.unop .neg (.call "cos" [(.binop .mul (.var "pi") (.binop .sub (.var "y") (.opaque "float_1.5" [])))])))), (4, (.callAssign "r" "sin" [(.binop .mul (.var "pi") (.binop .sub (.var "y") (.opaque "float_2" [])))]))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) (.ret (.binop .mul (.call "copysign" [(.opaque "float_1" []), (.var "x")]) (.var "r")))))))) }

def c_Modules_mathmodule_c_m_sinpi_L223_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal),
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_x] h; let s_2 := defaultCEnv "fabs" [a_x] s_1.2; let s_3 := defaultCEnv "fmod" [s_2.1, (CVal.opaque "float_2" [])] s_2.2; let s_4 := defaultCEnv "round" [(evalBinOp .mul (CVal.opaque "float_2" []) s_3.1)] s_3.2; let s_5 := defaultCEnv "sin" [(evalBinOp .mul CVal.null s_3.1)] s_4.2; let s_6 := defaultCEnv "copysign" [(CVal.opaque "float_1" []), a_x] s_5.2; (s_4.1 = CVal.int 0 → (callCFuncRet c_Modules_mathmodule_c_m_sinpi_L223_fn [a_x] h = (evalBinOp .mul s_6.1 s_5.1)))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_x] h; let s_2 := defaultCEnv "fabs" [a_x] s_1.2; let s_3 := defaultCEnv "fmod" [s_2.1, (CVal.opaque "float_2" [])] s_2.2; let s_4 := defaultCEnv "round" [(evalBinOp .mul (CVal.opaque "float_2" []) s_3.1)] s_3.2; let s_5 := defaultCEnv "cos" [(evalBinOp .mul CVal.null (evalBinOp .sub s_3.1 (CVal.opaque "float_0.5" [])))] s_4.2; let s_6 := defaultCEnv "copysign" [(CVal.opaque "float_1" []), a_x] s_5.2; (s_4.1 = CVal.int 1 → (callCFuncRet c_Modules_mathmodule_c_m_sinpi_L223_fn [a_x] h = (evalBinOp .mul s_6.1 s_5.1)))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_x] h; let s_2 := defaultCEnv "fabs" [a_x] s_1.2; let s_3 := defaultCEnv "fmod" [s_2.1, (CVal.opaque "float_2" [])] s_2.2; let s_4 := defaultCEnv "round" [(evalBinOp .mul (CVal.opaque "float_2" []) s_3.1)] s_3.2; let s_5 := defaultCEnv "sin" [(evalBinOp .mul CVal.null (evalBinOp .sub (CVal.opaque "float_1" []) s_3.1))] s_4.2; let s_6 := defaultCEnv "copysign" [(CVal.opaque "float_1" []), a_x] s_5.2; (s_4.1 = CVal.int 2 → (callCFuncRet c_Modules_mathmodule_c_m_sinpi_L223_fn [a_x] h = (evalBinOp .mul s_6.1 s_5.1)))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_x] h; let s_2 := defaultCEnv "fabs" [a_x] s_1.2; let s_3 := defaultCEnv "fmod" [s_2.1, (CVal.opaque "float_2" [])] s_2.2; let s_4 := defaultCEnv "round" [(evalBinOp .mul (CVal.opaque "float_2" []) s_3.1)] s_3.2; let s_5 := defaultCEnv "cos" [(evalBinOp .mul CVal.null (evalBinOp .sub s_3.1 (CVal.opaque "float_1.5" [])))] s_4.2; let s_6 := defaultCEnv "copysign" [(CVal.opaque "float_1" []), a_x] s_5.2; (s_4.1 = CVal.int 3 → (callCFuncRet c_Modules_mathmodule_c_m_sinpi_L223_fn [a_x] h = (evalBinOp .mul s_6.1 (evalUnOp .neg s_5.1))))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_x] h; let s_2 := defaultCEnv "fabs" [a_x] s_1.2; let s_3 := defaultCEnv "fmod" [s_2.1, (CVal.opaque "float_2" [])] s_2.2; let s_4 := defaultCEnv "round" [(evalBinOp .mul (CVal.opaque "float_2" []) s_3.1)] s_3.2; let s_5 := defaultCEnv "sin" [(evalBinOp .mul CVal.null (evalBinOp .sub s_3.1 (CVal.opaque "float_2" [])))] s_4.2; let s_6 := defaultCEnv "copysign" [(CVal.opaque "float_1" []), a_x] s_5.2; (s_4.1 = CVal.int 4 → (callCFuncRet c_Modules_mathmodule_c_m_sinpi_L223_fn [a_x] h = (evalBinOp .mul s_6.1 s_5.1)))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_x] h; let s_2 := defaultCEnv "fabs" [a_x] s_1.2; let s_3 := defaultCEnv "fmod" [s_2.1, (CVal.opaque "float_2" [])] s_2.2; let s_4 := defaultCEnv "round" [(evalBinOp .mul (CVal.opaque "float_2" []) s_3.1)] s_3.2; let s_5 := defaultCEnv "copysign" [(CVal.opaque "float_1" []), a_x] s_4.2; ((∀ k ∈ [0, 1, 2, 3, 4], s_4.1 ≠ CVal.int k) → (callCFuncRet c_Modules_mathmodule_c_m_sinpi_L223_fn [a_x] h = (evalBinOp .mul s_5.1 CVal.null))))

theorem c_Modules_mathmodule_c_m_sinpi_L223_thm : c_Modules_mathmodule_c_m_sinpi_L223_spec := by unfold c_Modules_mathmodule_c_m_sinpi_L223_spec c_Modules_mathmodule_c_m_sinpi_L223_fn; c_wp_loop

/-- Mirror of `Modules/mathmodule.c:1583-1612` (`loghelper_int`). -/
def c_Modules_mathmodule_c_loghelper_int_L1583_fn : CFunc :=
  { name := "loghelper_int"
    pyFile := "Modules/mathmodule.c"
    lineStart := 1583
    lineEnd := 1612
    params := ["arg", "func"]
    body := (.seq (.ifElse (.unop .not (.call "_PyLong_IsPositive" [(.var "arg")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "expected a positive input")])) (.ret (.int 0))) .nop) (.seq (.callAssign "x" "PyLong_AsDouble" [(.var "arg")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "x") (.unop .neg (.opaque "float_1" []))) (.call "PyErr_Occurred" [])) (.seq (.ifElse (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_OverflowError")])) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.callAssign "x" "_PyLong_Frexp" [(.var "arg"), (.unop .addr (.var "e"))]) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.callAssign "result" "fma" [(.call "func" [(.opaque "float_2" [])]), (.var "e"), (.call "func" [(.var "x")])]))))) (.callAssign "result" "func" [(.var "x")])) (.ret (.call "PyFloat_FromDouble" [(.var "result")]))))) }

def c_Modules_mathmodule_c_loghelper_int_L1583_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal) (a_func : CVal),
    (let s_1 := defaultCEnv "_PyLong_IsPositive" [a_arg] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Modules_mathmodule_c_loghelper_int_L1583_fn [a_arg, a_func] h).exc.isSome = true ∧ callCFuncRet c_Modules_mathmodule_c_loghelper_int_L1583_fn [a_arg, a_func] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyLong_IsPositive" [a_arg] h; let s_2 := defaultCEnv "PyLong_AsDouble" [a_arg] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.opaque "float_1" []))) s_3.1)).truthy = true → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules_mathmodule_c_loghelper_int_L1583_fn [a_arg, a_func] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyLong_IsPositive" [a_arg] h; let s_2 := defaultCEnv "PyLong_AsDouble" [a_arg] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_3.2; let s_5 := defaultCEnv "_PyLong_Frexp" [a_arg, (evalUnOp .addr CVal.null)] (s_4.2.setExc none); let s_6 := defaultCEnv "PyErr_Occurred" [] s_5.2; let s_7 := defaultCEnv "func" [(CVal.opaque "float_2" [])] s_6.2; let s_8 := defaultCEnv "func" [s_5.1] s_7.2; let s_9 := defaultCEnv "fma" [s_7.1, CVal.null, s_8.1] s_8.2; let s_10 := defaultCEnv "PyFloat_FromDouble" [s_9.1] s_9.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.opaque "float_1" []))) s_3.1)).truthy = true → ((evalUnOp .not s_4.1)).truthy = false → ((callCFuncHeap c_Modules_mathmodule_c_loghelper_int_L1583_fn [a_arg, a_func] h).exc = none ∧ callCFuncRet c_Modules_mathmodule_c_loghelper_int_L1583_fn [a_arg, a_func] h = s_10.1))) ∧
    (let s_1 := defaultCEnv "_PyLong_IsPositive" [a_arg] h; let s_2 := defaultCEnv "PyLong_AsDouble" [a_arg] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "func" [s_2.1] s_3.2; let s_5 := defaultCEnv "PyFloat_FromDouble" [s_4.1] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.opaque "float_1" []))) s_3.1)).truthy = false → (callCFuncRet c_Modules_mathmodule_c_loghelper_int_L1583_fn [a_arg, a_func] h = s_5.1)))

theorem c_Modules_mathmodule_c_loghelper_int_L1583_thm : c_Modules_mathmodule_c_loghelper_int_L1583_spec := by unfold c_Modules_mathmodule_c_loghelper_int_L1583_spec c_Modules_mathmodule_c_loghelper_int_L1583_fn; c_wp_loop

/-- Mirror of `Modules/mathmodule.c:1897-1945` (`vector_norm`). -/
def c_Modules_mathmodule_c_vector_norm_L1897_fn (fuel : Nat) : CFunc :=
  { name := "vector_norm"
    pyFile := "Modules/mathmodule.c"
    lineStart := 1897
    lineEnd := 1945
    params := ["n", "vec", "max", "found_nan"]
    body := (.seq (.seq (.assignLocal "csum" (.opaque "float_1" [])) (.seq (.assignLocal "frac1" (.opaque "float_0" [])) (.assignLocal "frac2" (.opaque "float_0" [])))) (.seq (.ifElse (.call "__builtin_isinf_sign" [(.var "max")]) (.ret (.var "max")) .nop) (.seq (.ifElse (.var "found_nan") (.ret (.call "__builtin_nanf" [(.str "")])) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "max") (.opaque "float_0" [])) (.binop .le (.var "n") (.int 1))) (.ret (.var "max")) .nop) (.seq (.exprStmt (.call "frexp" [(.var "max"), (.unop .addr (.var "max_e"))])) (.seq (.ifElse (.binop .lt (.var "max_e") (.unop .neg (.int 1023))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.assignIndex (.var "vec") (.var "i") (.binop .div (.index (.var "vec") (.var "i")) (.opaque "float_2.2250738585072014E-308" []))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.binop .mul (.opaque "float_2.2250738585072014E-308" []) (.call "vector_norm" [(.var "n"), (.var "vec"), (.binop .div (.var "max") (.opaque "float_2.2250738585072014E-308" [])), (.var "found_nan")])))) .nop) (.seq (.callAssign "scale" "ldexp" [(.opaque "float_1" []), (.unop .neg (.var "max_e"))]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.binop .mul (.var "max") (.var "scale")) (.opaque "float_0.5" []))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.binop .mul (.var "max") (.var "scale")) (.opaque "float_1" []))])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "x" (.index (.var "vec") (.var "i"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.call "__builtin_isfinite" [(.var "x")]) (.binop .le (.call "fabs" [(.var "x")]) (.var "max")))])) (.seq (.assignLocal "x" (.binop .mul (.var "x") (.var "scale"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.call "fabs" [(.var "x")]) (.opaque "float_1" []))])) (.seq (.callAssign "pr" "dl_mul" [(.var "x"), (.var "x")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.field (.var "pr") "hi") (.opaque "float_1" []))])) (.seq (.callAssign "sm" "dl_fast_sum" [(.var "csum"), (.field (.var "pr") "hi")]) (.seq (.assignLocal "csum" (.field (.var "sm") "hi")) (.seq (.assignLocal "frac1" (.binop .add (.var "frac1") (.field (.var "pr") "lo"))) (.assignLocal "frac2" (.binop .add (.var "frac2") (.field (.var "sm") "lo")))))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "h" "sqrt" [(.binop .add (.binop .sub (.var "csum") (.opaque "float_1" [])) (.binop .add (.var "frac1") (.var "frac2")))]) (.seq (.callAssign "pr" "dl_mul" [(.unop .neg (.var "h")), (.var "h")]) (.seq (.callAssign "sm" "dl_fast_sum" [(.var "csum"), (.field (.var "pr") "hi")]) (.seq (.assignLocal "csum" (.field (.var "sm") "hi")) (.seq (.assignLocal "frac1" (.binop .add (.var "frac1") (.field (.var "pr") "lo"))) (.seq (.assignLocal "frac2" (.binop .add (.var "frac2") (.field (.var "sm") "lo"))) (.seq (.assignLocal "x" (.binop .add (.binop .sub (.var "csum") (.opaque "float_1" [])) (.binop .add (.var "frac1") (.var "frac2")))) (.seq (.assignLocal "h" (.binop .add (.var "h") (.binop .div (.var "x") (.binop .mul (.opaque "float_2" []) (.var "h"))))) (.ret (.binop .div (.var "h") (.var "scale"))))))))))))))))))))) }

def c_Modules_mathmodule_c_vector_norm_L1897_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_n : CVal) (o_vec : Nat) (a_max : CVal) (a_found_nan : CVal),
    (let s_1 := defaultCEnv "__builtin_isinf_sign" [a_max] h; ((s_1.1).truthy = true → (callCFuncRet (c_Modules_mathmodule_c_vector_norm_L1897_fn (fuel + 2)) [a_n, (CVal.ptr o_vec), a_max, a_found_nan] h = a_max))) ∧
    (let s_1 := defaultCEnv "__builtin_isinf_sign" [a_max] h; let s_2 := defaultCEnv "__builtin_nanf" [(CVal.str "")] s_1.2; ((s_1.1).truthy = false → (a_found_nan).truthy = true → (callCFuncRet (c_Modules_mathmodule_c_vector_norm_L1897_fn (fuel + 2)) [a_n, (CVal.ptr o_vec), a_max, a_found_nan] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "__builtin_isinf_sign" [a_max] h; ((s_1.1).truthy = false → (a_found_nan).truthy = false → ((evalBinOp .or (evalBinOp .eq a_max (CVal.opaque "float_0" [])) (evalBinOp .le a_n (CVal.int 1)))).truthy = true → (callCFuncRet (c_Modules_mathmodule_c_vector_norm_L1897_fn (fuel + 2)) [a_n, (CVal.ptr o_vec), a_max, a_found_nan] h = a_max)))

theorem c_Modules_mathmodule_c_vector_norm_L1897_thm : c_Modules_mathmodule_c_vector_norm_L1897_spec := by unfold c_Modules_mathmodule_c_vector_norm_L1897_spec c_Modules_mathmodule_c_vector_norm_L1897_fn; c_wp_loop

/-- Mirror of `Objects/lazyimportobject.c:133-150` (`_PyEval_LazyImportFrom`). -/
def c_Objects_lazyimportobject_c__PyEval_LazyImportFrom_L133_fn : CFunc :=
  { name := "_PyEval_LazyImportFrom"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 133
    lineEnd := 150
    params := ["tstate", "frame", "v", "name"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "lz" (.var "v")) (.seq (.ifElse (.binop .and (.binop .and (.binop .ne (.field (.var "lz") "lz_attr") (.int 0)) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.field (.var "lz") "lz_attr")]), (.binop .shl (.int 1) (.int 26))])) (.binop .gt (.call "PyTuple_GET_SIZE" [(.field (.var "lz") "lz_attr")]) (.int 0))) (.seq (.callAssign "attr" "lazy_import_get_loaded_attr" [(.var "tstate"), (.field (.var "lz") "lz_from"), (.var "name")]) (.ifElse (.binop .or (.binop .ne (.var "attr") (.int 0)) (.call "PyErr_Occurred" [])) (.ret (.var "attr")) .nop)) .nop) (.ret (.call "_PyLazyImport_New" [(.var "frame"), (.int 0), (.var "v"), (.var "name")]))))))) }

def c_Objects_lazyimportobject_c__PyEval_LazyImportFrom_L133_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_frame : CVal) (o_v : Nat) (a_name : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(h.fields o_v "lz_attr")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [(s_2.2.fields o_v "lz_attr")] s_2.2; let s_4 := defaultCEnv "lazy_import_get_loaded_attr" [a_tstate, (s_3.2.fields o_v "lz_from"), a_name] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalBinOp .and (evalBinOp .and (evalBinOp .ne (h.fields o_v "lz_attr") (CVal.int 0)) s_2.1) (evalBinOp .gt s_3.1 (CVal.int 0)))).truthy = true → ((evalBinOp .or (evalBinOp .ne s_4.1 (CVal.int 0)) s_5.1)).truthy = true → (callCFuncRet c_Objects_lazyimportobject_c__PyEval_LazyImportFrom_L133_fn [a_tstate, a_frame, (CVal.ptr o_v), a_name] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(h.fields o_v "lz_attr")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [(s_2.2.fields o_v "lz_attr")] s_2.2; let s_4 := defaultCEnv "lazy_import_get_loaded_attr" [a_tstate, (s_3.2.fields o_v "lz_from"), a_name] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; let s_6 := defaultCEnv "_PyLazyImport_New" [a_frame, (CVal.int 0), (CVal.ptr o_v), a_name] s_5.2; (((evalBinOp .and (evalBinOp .and (evalBinOp .ne (h.fields o_v "lz_attr") (CVal.int 0)) s_2.1) (evalBinOp .gt s_3.1 (CVal.int 0)))).truthy = true → ((evalBinOp .or (evalBinOp .ne s_4.1 (CVal.int 0)) s_5.1)).truthy = false → (callCFuncRet c_Objects_lazyimportobject_c__PyEval_LazyImportFrom_L133_fn [a_tstate, a_frame, (CVal.ptr o_v), a_name] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(h.fields o_v "lz_attr")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [(s_2.2.fields o_v "lz_attr")] s_2.2; let s_4 := defaultCEnv "_PyLazyImport_New" [a_frame, (CVal.int 0), (CVal.ptr o_v), a_name] s_3.2; (((evalBinOp .and (evalBinOp .and (evalBinOp .ne (h.fields o_v "lz_attr") (CVal.int 0)) s_2.1) (evalBinOp .gt s_3.1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_lazyimportobject_c__PyEval_LazyImportFrom_L133_fn [a_tstate, a_frame, (CVal.ptr o_v), a_name] h = s_4.1)))

theorem c_Objects_lazyimportobject_c__PyEval_LazyImportFrom_L133_thm : c_Objects_lazyimportobject_c__PyEval_LazyImportFrom_L133_spec := by unfold c_Objects_lazyimportobject_c__PyEval_LazyImportFrom_L133_spec c_Objects_lazyimportobject_c__PyEval_LazyImportFrom_L133_fn; c_wp_loop

/-- Mirror of `Objects/lazyimportobject.c:184-200` (`lazy_import_getattro`). -/
def c_Objects_lazyimportobject_c_lazy_import_getattro_L184_fn : CFunc :=
  { name := "lazy_import_getattro"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 184
    lineEnd := 200
    params := ["op", "name"]
    body := (.seq (.callAssign "value" "_PyObject_GenericGetAttrWithDict" [(.var "op"), (.var "name"), (.int 0), (.int 1)]) (.seq (.ifElse (.binop .or (.binop .ne (.var "value") (.int 0)) (.call "PyErr_Occurred" [])) (.ret (.var "value")) .nop) (.seq (.callAssign "lz_name" "lazy_import_name" [(.var "op")]) (.seq (.ifElse (.binop .eq (.var "lz_name") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "cannot access attribute %R on unresolved lazy import %R"), (.var "name"), (.var "lz_name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "lz_name")])) (.ret (.int 0)))))))) }

def c_Objects_lazyimportobject_c_lazy_import_getattro_L184_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "_PyObject_GenericGetAttrWithDict" [a_op, a_name, (CVal.int 0), (CVal.int 1)] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .or (evalBinOp .ne s_1.1 (CVal.int 0)) s_2.1)).truthy = true → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_getattro_L184_fn [a_op, a_name] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_GenericGetAttrWithDict" [a_op, a_name, (CVal.int 0), (CVal.int 1)] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "lazy_import_name" [a_op] s_2.2; (((evalBinOp .or (evalBinOp .ne s_1.1 (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_getattro_L184_fn [a_op, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GenericGetAttrWithDict" [a_op, a_name, (CVal.int 0), (CVal.int 1)] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "lazy_import_name" [a_op] s_2.2; (((evalBinOp .or (evalBinOp .ne s_1.1 (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_lazyimportobject_c_lazy_import_getattro_L184_fn [a_op, a_name] h).exc.isSome = true ∧ callCFuncRet c_Objects_lazyimportobject_c_lazy_import_getattro_L184_fn [a_op, a_name] h = (CVal.int 0))))

theorem c_Objects_lazyimportobject_c_lazy_import_getattro_L184_thm : c_Objects_lazyimportobject_c_lazy_import_getattro_L184_spec := by unfold c_Objects_lazyimportobject_c_lazy_import_getattro_L184_spec c_Objects_lazyimportobject_c_lazy_import_getattro_L184_fn; c_wp_loop

/-- Mirror of `Objects/lazyimportobject.c:237-247` (`lazy_import_name`). -/
def c_Objects_lazyimportobject_c_lazy_import_name_L237_fn : CFunc :=
  { name := "lazy_import_name"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 237
    lineEnd := 247
    params := ["m"]
    body := (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.field (.var "m") "lz_from"), (.unop .addr (.var "PyLazyImport_Type"))]) (.ret (.call "lazy_import_path" [(.var "m")])) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "m") "lz_attr") (.int 0)) (.binop .or (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.field (.var "m") "lz_attr")]), (.binop .shl (.int 1) (.int 26))])) (.binop .gt (.call "PyTuple_GET_SIZE" [(.field (.var "m") "lz_attr")]) (.int 0)))) (.ret (.call "PyUnicode_FromFormat" [(.str "%U..."), (.field (.var "m") "lz_from")])) .nop) (.ret (.call "_Py_NewRef" [(.field (.var "m") "lz_from")])))) }

def c_Objects_lazyimportobject_c_lazy_import_name_L237_spec : Prop :=
  ∀ (h : CHeap) (o_m : Nat),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_m "lz_from"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "lazy_import_path" [(CVal.ptr o_m)] s_1.2; ((s_1.1).truthy = true → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_name_L237_fn [(CVal.ptr o_m)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_m "lz_from"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [(s_1.2.fields o_m "lz_attr")] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; let s_4 := defaultCEnv "PyTuple_GET_SIZE" [(s_3.2.fields o_m "lz_attr")] s_3.2; let s_5 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%U..."), (s_4.2.fields o_m "lz_from")] s_4.2; ((s_1.1).truthy = false → ((evalBinOp .and (evalBinOp .ne (s_1.2.fields o_m "lz_attr") (CVal.int 0)) (evalBinOp .or (evalUnOp .not s_3.1) (evalBinOp .gt s_4.1 (CVal.int 0))))).truthy = true → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_name_L237_fn [(CVal.ptr o_m)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_m "lz_from"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [(s_1.2.fields o_m "lz_attr")] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; let s_4 := defaultCEnv "PyTuple_GET_SIZE" [(s_3.2.fields o_m "lz_attr")] s_3.2; let s_5 := defaultCEnv "_Py_NewRef" [(s_4.2.fields o_m "lz_from")] s_4.2; ((s_1.1).truthy = false → ((evalBinOp .and (evalBinOp .ne (s_1.2.fields o_m "lz_attr") (CVal.int 0)) (evalBinOp .or (evalUnOp .not s_3.1) (evalBinOp .gt s_4.1 (CVal.int 0))))).truthy = false → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_name_L237_fn [(CVal.ptr o_m)] h = s_5.1)))

theorem c_Objects_lazyimportobject_c_lazy_import_name_L237_thm : c_Objects_lazyimportobject_c_lazy_import_name_L237_spec := by unfold c_Objects_lazyimportobject_c_lazy_import_name_L237_spec c_Objects_lazyimportobject_c_lazy_import_name_L237_fn; c_wp_loop

/-- Mirror of `Objects/lazyimportobject.c:278-296` (`lazy_import_replay_from`). -/
def c_Objects_lazyimportobject_c_lazy_import_replay_from_L278_fn : CFunc :=
  { name := "lazy_import_replay_from"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 278
    lineEnd := 296
    params := ["tstate", "mod", "lz"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.field (.var "lz") "lz_from"), (.unop .addr (.var "PyLazyImport_Type"))])) (.ret (.call "_Py_NewRef" [(.var "mod")])) .nop) (.seq (.ifElse (.call "_Py_EnterRecursiveCallTstate" [(.var "tstate"), (.str " while resolving a lazy import")]) (.ret (.int 0)) .nop) (.seq (.callAssign "from" "lazy_import_replay_from" [(.var "tstate"), (.var "mod"), (.field (.var "lz") "lz_from")]) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCallTstate" [(.var "tstate")])) (.seq (.ifElse (.binop .eq (.var "from") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "obj" "_PyEval_ImportFrom" [(.var "tstate"), (.var "from"), (.field (.var "lz") "lz_attr")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "from")])) (.ret (.call "lazy_import_resolve_result" [(.var "tstate"), (.var "obj")]))))))))) }

def c_Objects_lazyimportobject_c_lazy_import_replay_from_L278_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_mod : CVal) (o_lz : Nat),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_lz "lz_from"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_NewRef" [a_mod] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_replay_from_L278_fn [a_tstate, a_mod, (CVal.ptr o_lz)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_lz "lz_from"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_EnterRecursiveCallTstate" [a_tstate, (CVal.str " while resolving a lazy import")] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_replay_from_L278_fn [a_tstate, a_mod, (CVal.ptr o_lz)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_lz "lz_from"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_EnterRecursiveCallTstate" [a_tstate, (CVal.str " while resolving a lazy import")] s_1.2; let s_3 := defaultCEnv "lazy_import_replay_from" [a_tstate, a_mod, (s_2.2.fields o_lz "lz_from")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_replay_from_L278_fn [a_tstate, a_mod, (CVal.ptr o_lz)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_lz "lz_from"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_EnterRecursiveCallTstate" [a_tstate, (CVal.str " while resolving a lazy import")] s_1.2; let s_3 := defaultCEnv "lazy_import_replay_from" [a_tstate, a_mod, (s_2.2.fields o_lz "lz_from")] s_2.2; let s_4 := defaultCEnv "_Py_LeaveRecursiveCallTstate" [a_tstate] s_3.2; let s_5 := defaultCEnv "_PyEval_ImportFrom" [a_tstate, s_3.1, (s_4.2.fields o_lz "lz_attr")] s_4.2; let s_6 := defaultCEnv "Py_DECREF" [s_3.1] s_5.2; let s_7 := defaultCEnv "lazy_import_resolve_result" [a_tstate, s_5.1] s_6.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_replay_from_L278_fn [a_tstate, a_mod, (CVal.ptr o_lz)] h = s_7.1)))

theorem c_Objects_lazyimportobject_c_lazy_import_replay_from_L278_thm : c_Objects_lazyimportobject_c_lazy_import_replay_from_L278_spec := by unfold c_Objects_lazyimportobject_c_lazy_import_replay_from_L278_spec c_Objects_lazyimportobject_c_lazy_import_replay_from_L278_fn; c_wp_loop

/-- Mirror of `Python/jit_unwind.c:161-171` (`elfctx_append_sleb128`). -/
def c_Python_jit_unwind_c_elfctx_append_sleb128_L161_fn (fuel : Nat) : CFunc :=
  { name := "elfctx_append_sleb128"
    pyFile := "Python/jit_unwind.c"
    lineStart := 161
    lineEnd := 171
    params := ["ctx", "v"]
    body := (.seq (.assignLocal "p" (.field (.var "ctx") "p")) (.seq (.seq .nop (.whileLoop fuel (.binop .ge (.binop .add (.var "v") (.int 64)) (.int 128)) (.seq (.exprStmt (.binop .bor (.binop .band (.var "v") (.int 127)) (.int 128))) (.assignLocal "v" (.binop .shr (.var "v") (.int 7)))))) (.seq (.exprStmt (.binop .band (.var "v") (.int 127))) (.assignField (.var "ctx") "p" (.var "p"))))) }

def c_Python_jit_unwind_c_elfctx_append_sleb128_L161_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ctx : Nat) (a_v : CVal),
    (((evalBinOp .ge (evalBinOp .add a_v (CVal.int 64)) (CVal.int 128))).truthy = false → ((callCFuncHeap (c_Python_jit_unwind_c_elfctx_append_sleb128_L161_fn (fuel + 2)) [(CVal.ptr o_ctx), a_v] h).fields o_ctx "p" = (h.fields o_ctx "p") ∧ (∀ f' : String, f' ≠ "p" → (callCFuncHeap (c_Python_jit_unwind_c_elfctx_append_sleb128_L161_fn (fuel + 2)) [(CVal.ptr o_ctx), a_v] h).fields o_ctx f' = h.fields o_ctx f'))) ∧
    (((evalBinOp .ge (evalBinOp .add a_v (CVal.int 64)) (CVal.int 128))).truthy = true → ((evalBinOp .ge (evalBinOp .add (evalBinOp .shr a_v (CVal.int 7)) (CVal.int 64)) (CVal.int 128))).truthy = false → ((callCFuncHeap (c_Python_jit_unwind_c_elfctx_append_sleb128_L161_fn (fuel + 2)) [(CVal.ptr o_ctx), a_v] h).fields o_ctx "p" = (h.fields o_ctx "p") ∧ (∀ f' : String, f' ≠ "p" → (callCFuncHeap (c_Python_jit_unwind_c_elfctx_append_sleb128_L161_fn (fuel + 2)) [(CVal.ptr o_ctx), a_v] h).fields o_ctx f' = h.fields o_ctx f')))

theorem c_Python_jit_unwind_c_elfctx_append_sleb128_L161_thm : c_Python_jit_unwind_c_elfctx_append_sleb128_L161_spec := by unfold c_Python_jit_unwind_c_elfctx_append_sleb128_L161_spec c_Python_jit_unwind_c_elfctx_append_sleb128_L161_fn; c_wp_loop

/-- Mirror of `Python/jit_unwind.c:182-192` (`elfctx_append_uleb128`). -/
def c_Python_jit_unwind_c_elfctx_append_uleb128_L182_fn (fuel : Nat) : CFunc :=
  { name := "elfctx_append_uleb128"
    pyFile := "Python/jit_unwind.c"
    lineStart := 182
    lineEnd := 192
    params := ["ctx", "v"]
    body := (.seq (.assignLocal "p" (.field (.var "ctx") "p")) (.seq (.seq .nop (.whileLoop fuel (.binop .ge (.var "v") (.int 128)) (.seq (.exprStmt (.binop .bor (.binop .band (.var "v") (.int 127)) (.int 128))) (.assignLocal "v" (.binop .shr (.var "v") (.int 7)))))) (.seq (.exprStmt (.var "v")) (.assignField (.var "ctx") "p" (.var "p"))))) }

def c_Python_jit_unwind_c_elfctx_append_uleb128_L182_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ctx : Nat) (a_v : CVal),
    (((evalBinOp .ge a_v (CVal.int 128))).truthy = false → ((callCFuncHeap (c_Python_jit_unwind_c_elfctx_append_uleb128_L182_fn (fuel + 2)) [(CVal.ptr o_ctx), a_v] h).fields o_ctx "p" = (h.fields o_ctx "p") ∧ (∀ f' : String, f' ≠ "p" → (callCFuncHeap (c_Python_jit_unwind_c_elfctx_append_uleb128_L182_fn (fuel + 2)) [(CVal.ptr o_ctx), a_v] h).fields o_ctx f' = h.fields o_ctx f'))) ∧
    (((evalBinOp .ge a_v (CVal.int 128))).truthy = true → ((evalBinOp .ge (evalBinOp .shr a_v (CVal.int 7)) (CVal.int 128))).truthy = false → ((callCFuncHeap (c_Python_jit_unwind_c_elfctx_append_uleb128_L182_fn (fuel + 2)) [(CVal.ptr o_ctx), a_v] h).fields o_ctx "p" = (h.fields o_ctx "p") ∧ (∀ f' : String, f' ≠ "p" → (callCFuncHeap (c_Python_jit_unwind_c_elfctx_append_uleb128_L182_fn (fuel + 2)) [(CVal.ptr o_ctx), a_v] h).fields o_ctx f' = h.fields o_ctx f')))

theorem c_Python_jit_unwind_c_elfctx_append_uleb128_L182_thm : c_Python_jit_unwind_c_elfctx_append_uleb128_L182_spec := by unfold c_Python_jit_unwind_c_elfctx_append_uleb128_L182_spec c_Python_jit_unwind_c_elfctx_append_uleb128_L182_fn; c_wp_loop

/-- Mirror of `Python/jit_unwind.c:266-288` (`_PyJitUnwind_BuildEhFrame`). -/
def c_Python_jit_unwind_c__PyJitUnwind_BuildEhFrame_L266_fn : CFunc :=
  { name := "_PyJitUnwind_BuildEhFrame"
    pyFile := "Python/jit_unwind.c"
    lineStart := 266
    lineEnd := 288
    params := ["buffer", "buffer_size", "code_addr", "code_size", "absolute_addr"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "buffer") (.int 0)) (.binop .eq (.var "code_addr") (.int 0))) (.binop .eq (.var "code_size") (.int 0))) (.ret (.int 0)) .nop) (.seq (.callAssign "required" "_PyJitUnwind_EhFrameSize" [(.var "absolute_addr")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "required") (.int 0)) (.binop .gt (.var "required") (.var "buffer_size"))) (.ret (.int 0)) .nop) (.seq (.assignField (.var "ctx") "code_size" (.var "code_size")) (.seq (.assignField (.var "ctx") "code_addr" (.var "code_addr")) (.seq (.assignField (.var "ctx") "startp" (.var "buffer")) (.seq (.assignField (.var "ctx") "fde_p" (.int 0)) (.seq (.exprStmt (.call "elf_init_ehframe" [(.unop .addr (.var "ctx")), (.var "absolute_addr")])) (.seq (.assignLocal "written" (.binop .sub (.field (.var "ctx") "p") (.field (.var "ctx") "startp"))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "written")))))))))))) }

def c_Python_jit_unwind_c__PyJitUnwind_BuildEhFrame_L266_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_buffer_size : CVal) (a_code_addr : CVal) (a_code_size : CVal) (a_absolute_addr : CVal),
    (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_buffer (CVal.int 0)) (evalBinOp .eq a_code_addr (CVal.int 0))) (evalBinOp .eq a_code_size (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_jit_unwind_c__PyJitUnwind_BuildEhFrame_L266_fn [a_buffer, a_buffer_size, a_code_addr, a_code_size, a_absolute_addr] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyJitUnwind_EhFrameSize" [a_absolute_addr] h; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_buffer (CVal.int 0)) (evalBinOp .eq a_code_addr (CVal.int 0))) (evalBinOp .eq a_code_size (CVal.int 0)))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) (evalBinOp .gt s_1.1 a_buffer_size))).truthy = true → (callCFuncRet c_Python_jit_unwind_c__PyJitUnwind_BuildEhFrame_L266_fn [a_buffer, a_buffer_size, a_code_addr, a_code_size, a_absolute_addr] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyJitUnwind_EhFrameSize" [a_absolute_addr] h; let s_2 := defaultCEnv "elf_init_ehframe" [(evalUnOp .addr CVal.null), a_absolute_addr] (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 CVal.null "code_size" a_code_size) CVal.null "code_addr" a_code_addr) CVal.null "startp" a_buffer) CVal.null "fde_p" (CVal.int 0)); (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_buffer (CVal.int 0)) (evalBinOp .eq a_code_addr (CVal.int 0))) (evalBinOp .eq a_code_size (CVal.int 0)))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) (evalBinOp .gt s_1.1 a_buffer_size))).truthy = false → (callCFuncRet c_Python_jit_unwind_c__PyJitUnwind_BuildEhFrame_L266_fn [a_buffer, a_buffer_size, a_code_addr, a_code_size, a_absolute_addr] h = (evalBinOp .sub (fieldVal s_2.2 CVal.null "p") (fieldVal s_2.2 CVal.null "startp")))))

theorem c_Python_jit_unwind_c__PyJitUnwind_BuildEhFrame_L266_thm : c_Python_jit_unwind_c__PyJitUnwind_BuildEhFrame_L266_spec := by unfold c_Python_jit_unwind_c__PyJitUnwind_BuildEhFrame_L266_spec c_Python_jit_unwind_c__PyJitUnwind_BuildEhFrame_L266_fn; c_wp_loop

/-- Mirror of `Python/jit_unwind.c:318-649` (`elf_init_ehframe_perf`). -/
def c_Python_jit_unwind_c_elf_init_ehframe_perf_L318_fn (fuel : Nat) : CFunc :=
  { name := "elf_init_ehframe_perf"
    pyFile := "Python/jit_unwind.c"
    lineStart := 318
    lineEnd := 649
    params := ["ctx"]
    body := (.seq (.assignLocal "fde_ptr_enc" (.binop .bor (.int 16) (.int 11))) (.seq (.assignLocal "p" (.field (.var "ctx") "p")) (.seq (.assignLocal "framep" (.var "p")) (.seq (.seq (.assignLocal "szp_CIE" (.var "p")) (.seq (.assignLocal "p" (.binop .add (.var "p") (.int 4))) (.seq (.exprStmt (.opaque "CompoundAssignOperator" [])) (.seq (.exprStmt (.int 1)) (.seq (.exprStmt (.field (.var "ctx") "p")) (.seq (.exprStmt (.field (.var "ctx") "p")) (.seq (.exprStmt (.field (.var "ctx") "p")) (.seq (.exprStmt (.int 16)) (.seq (.exprStmt (.field (.var "ctx") "p")) (.seq (.exprStmt (.var "fde_ptr_enc")) (.seq (.exprStmt (.int 12)) (.seq (.exprStmt (.field (.var "ctx") "p")) (.seq (.exprStmt (.field (.var "ctx") "p")) (.seq (.exprStmt (.binop .bor (.int 128) (.int 16))) (.seq (.exprStmt (.field (.var "ctx") "p")) (.seq (.whileLoop fuel (.binop .band (.var "p") (.binop .sub (.opaque "sizeof_uintptr_t" []) (.int 1))) (.exprStmt (.int 0))) (.exprStmt (.binop .sub (.binop .sub (.var "p") (.var "szp_CIE")) (.int 4))))))))))))))))))) (.seq (.seq (.assignLocal "szp_FDE" (.var "p")) (.seq (.assignLocal "p" (.binop .add (.var "p") (.int 4))) (.seq (.exprStmt (.opaque "CompoundAssignOperator" [])) (.seq (.assignField (.var "ctx") "fde_p" (.var "p")) (.seq (.exprStmt (.opaque "CompoundAssignOperator" [])) (.seq (.exprStmt (.opaque "CompoundAssignOperator" [])) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.binop .bor (.int 64) (.int 1))) (.seq (.exprStmt (.int 14)) (.seq (.exprStmt (.field (.var "ctx") "p")) (.seq (.exprStmt (.binop .bor (.int 128) (.int 6))) (.seq (.exprStmt (.field (.var "ctx") "p")) (.seq (.exprStmt (.binop .bor (.int 64) (.int 3))) (.seq (.exprStmt (.int 13)) (.seq (.exprStmt (.field (.var "ctx") "p")) (.seq (.exprStmt (.binop .bor (.int 64) (.int 3))) (.seq (.exprStmt (.int 12)) (.seq (.exprStmt (.field (.var "ctx") "p")) (.seq (.exprStmt (.field (.var "ctx") "p")) (.seq (.whileLoop fuel (.binop .band (.var "p") (.binop .sub (.opaque "sizeof_uintptr_t" []) (.int 1))) (.exprStmt (.int 0))) (.exprStmt (.binop .sub (.binop .sub (.var "p") (.var "szp_FDE")) (.int 4))))))))))))))))))))))) (.seq (.assignField (.var "ctx") "p" (.var "p")) (.seq (.assignLocal "rounded_code_size" (.binop .band (.binop .add (.field (.var "ctx") "code_size") (.binop .sub (.int 8) (.int 1))) (.unop .bnot (.binop .sub (.int 8) (.int 1))))) (.seq (.assignLocal "fde_offset_in_frame" (.binop .sub (.field (.var "ctx") "fde_p") (.var "framep"))) (.exprStmt (.unop .neg (.binop .add (.var "rounded_code_size") (.var "fde_offset_in_frame")))))))))))) }

def c_Python_jit_unwind_c_elf_init_ehframe_perf_L318_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ctx : Nat),
    (((evalBinOp .band (evalBinOp .add (h.fields o_ctx "p") (CVal.int 4)) (evalBinOp .sub (CVal.opaque "sizeof_uintptr_t" []) (CVal.int 1)))).truthy = false → ((evalBinOp .band (evalBinOp .add (evalBinOp .add (h.fields o_ctx "p") (CVal.int 4)) (CVal.int 4)) (evalBinOp .sub (CVal.opaque "sizeof_uintptr_t" []) (CVal.int 1)))).truthy = false → ((callCFuncHeap (c_Python_jit_unwind_c_elf_init_ehframe_perf_L318_fn (fuel + 2)) [(CVal.ptr o_ctx)] h).fields o_ctx "fde_p" = (evalBinOp .add (evalBinOp .add (h.fields o_ctx "p") (CVal.int 4)) (CVal.int 4)) ∧ (callCFuncHeap (c_Python_jit_unwind_c_elf_init_ehframe_perf_L318_fn (fuel + 2)) [(CVal.ptr o_ctx)] h).fields o_ctx "p" = (evalBinOp .add (evalBinOp .add (h.fields o_ctx "p") (CVal.int 4)) (CVal.int 4)) ∧ (∀ f' : String, f' ≠ "fde_p" → f' ≠ "p" → (callCFuncHeap (c_Python_jit_unwind_c_elf_init_ehframe_perf_L318_fn (fuel + 2)) [(CVal.ptr o_ctx)] h).fields o_ctx f' = h.fields o_ctx f')))

theorem c_Python_jit_unwind_c_elf_init_ehframe_perf_L318_thm : c_Python_jit_unwind_c_elf_init_ehframe_perf_L318_spec := by unfold c_Python_jit_unwind_c_elf_init_ehframe_perf_L318_spec c_Python_jit_unwind_c_elf_init_ehframe_perf_L318_fn; c_wp_loop

/-- Mirror of `Python/modsupport.c:54-93` (`countformat`). -/
def c_Python_modsupport_c_countformat_L54_fn (fuel : Nat) : CFunc :=
  { name := "countformat"
    pyFile := "Python/modsupport.c"
    lineStart := 54
    lineEnd := 93
    params := ["format", "endchar"]
    body := (.seq (.assignLocal "count" (.int 0)) (.seq (.assignLocal "level" (.int 0)) (.seq (.whileLoop fuel (.binop .or (.binop .gt (.var "level") (.int 0)) (.binop .ne (.unop .deref (.var "format")) (.var "endchar"))) (.seq (.switch (.unop .deref (.var "format")) [(0, (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "unmatched paren in format")])) (.ret (.unop .neg (.int 1))))), (40, (.assignLocal "level" (.binop .add (.var "level") (.int 1)))), (41, .nop), (35, .nop)] (.ifElse (.binop .eq (.var "level") (.int 0)) (.assignLocal "count" (.binop .add (.var "count") (.int 1))) .nop)) (.assignLocal "format" (.binop .add (.var "format") (.int 1))))) (.ret (.var "count"))))) }

def c_Python_modsupport_c_countformat_L54_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_format : CVal) (a_endchar : CVal),
    (((evalBinOp .or (evalBinOp .gt (CVal.int 0) (CVal.int 0)) (evalBinOp .ne (evalUnOp .deref a_format) a_endchar))).truthy = false → (callCFuncRet (c_Python_modsupport_c_countformat_L54_fn (fuel + 2)) [a_format, a_endchar] h = (CVal.int 0)))

theorem c_Python_modsupport_c_countformat_L54_thm : c_Python_modsupport_c_countformat_L54_spec := by unfold c_Python_modsupport_c_countformat_L54_spec c_Python_modsupport_c_countformat_L54_fn; c_wp_loop

/-- Mirror of `Python/modsupport.c:106-122` (`check_end`). -/
def c_Python_modsupport_c_check_end_L106_fn (fuel : Nat) : CFunc :=
  { name := "check_end"
    pyFile := "Python/modsupport.c"
    lineStart := 106
    lineEnd := 122
    params := ["p_format", "endchar"]
    body := (.seq (.assignLocal "f" (.unop .deref (.var "p_format"))) (.seq (.whileLoop fuel (.binop .ne (.unop .deref (.var "f")) (.var "endchar")) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.binop .ne (.unop .deref (.var "f")) (.int 32)) (.binop .ne (.unop .deref (.var "f")) (.int 9))) (.binop .ne (.unop .deref (.var "f")) (.int 44))) (.binop .ne (.unop .deref (.var "f")) (.int 58))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "Unmatched paren in format")])) (.ret (.int 0))) .nop) (.assignLocal "f" (.binop .add (.var "f") (.int 1))))) (.seq (.ifElse (.var "endchar") (.assignLocal "f" (.binop .add (.var "f") (.int 1))) .nop) (.seq (.exprStmt (.var "f")) (.ret (.int 1)))))) }

def c_Python_modsupport_c_check_end_L106_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_p_format : CVal) (a_endchar : CVal),
    (((evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) a_endchar)).truthy = false → (a_endchar).truthy = true → (callCFuncRet (c_Python_modsupport_c_check_end_L106_fn (fuel + 2)) [a_p_format, a_endchar] h = (CVal.int 1))) ∧
    (((evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) a_endchar)).truthy = false → (a_endchar).truthy = false → (callCFuncRet (c_Python_modsupport_c_check_end_L106_fn (fuel + 2)) [a_p_format, a_endchar] h = (CVal.int 1))) ∧
    (((evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) a_endchar)).truthy = true → ((evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 32)) (evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 9))) (evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 44))) (evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 58)))).truthy = true → ((callCFuncHeap (c_Python_modsupport_c_check_end_L106_fn (fuel + 2)) [a_p_format, a_endchar] h).exc.isSome = true ∧ callCFuncRet (c_Python_modsupport_c_check_end_L106_fn (fuel + 2)) [a_p_format, a_endchar] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) a_endchar)).truthy = true → ((evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 32)) (evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 9))) (evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 44))) (evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 58)))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalBinOp .add (evalUnOp .deref a_p_format) (CVal.int 1))) a_endchar)).truthy = false → (a_endchar).truthy = true → (callCFuncRet (c_Python_modsupport_c_check_end_L106_fn (fuel + 2)) [a_p_format, a_endchar] h = (CVal.int 1))) ∧
    (((evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) a_endchar)).truthy = true → ((evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 32)) (evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 9))) (evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 44))) (evalBinOp .ne (evalUnOp .deref (evalUnOp .deref a_p_format)) (CVal.int 58)))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalBinOp .add (evalUnOp .deref a_p_format) (CVal.int 1))) a_endchar)).truthy = false → (a_endchar).truthy = false → (callCFuncRet (c_Python_modsupport_c_check_end_L106_fn (fuel + 2)) [a_p_format, a_endchar] h = (CVal.int 1)))

theorem c_Python_modsupport_c_check_end_L106_thm : c_Python_modsupport_c_check_end_L106_spec := by unfold c_Python_modsupport_c_check_end_L106_spec c_Python_modsupport_c_check_end_L106_fn; c_wp_loop

/-- Mirror of `Python/modsupport.c:195-222` (`do_mklist`). -/
def c_Python_modsupport_c_do_mklist_L195_fn (fuel : Nat) : CFunc :=
  { name := "do_mklist"
    pyFile := "Python/modsupport.c"
    lineStart := 195
    lineEnd := 222
    params := ["p_format", "p_va", "endchar", "n"]
    body := (.seq (.ifElse (.binop .lt (.var "n") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "v" "PyList_New" [(.var "n")]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.exprStmt (.call "do_ignore" [(.var "p_format"), (.var "p_va"), (.var "endchar"), (.var "n")])) (.ret (.int 0))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.callAssign "w" "do_mkvalue" [(.var "p_format"), (.var "p_va")]) (.seq (.ifElse (.binop .eq (.var "w") (.int 0)) (.seq (.exprStmt (.call "do_ignore" [(.var "p_format"), (.var "p_va"), (.var "endchar"), (.binop .sub (.binop .sub (.var "n") (.var "i")) (.int 1))])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "v")])) (.ret (.int 0)))) .nop) (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "v"), (.var "i"), (.var "w")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.unop .not (.call "check_end" [(.var "p_format"), (.var "endchar")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "v")])) (.ret (.int 0))) .nop) (.ret (.var "v"))))))) }

def c_Python_modsupport_c_do_mklist_L195_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_p_format : CVal) (a_p_va : CVal) (a_endchar : CVal) (a_n : CVal),
    (((evalBinOp .lt a_n (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_modsupport_c_do_mklist_L195_fn (fuel + 2)) [a_p_format, a_p_va, a_endchar, a_n] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyList_New" [a_n] h; (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_modsupport_c_do_mklist_L195_fn (fuel + 2)) [a_p_format, a_p_va, a_endchar, a_n] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [a_n] h; let s_2 := defaultCEnv "check_end" [a_p_format, a_endchar] s_1.2; (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_n)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Python_modsupport_c_do_mklist_L195_fn (fuel + 2)) [a_p_format, a_p_va, a_endchar, a_n] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [a_n] h; let s_2 := defaultCEnv "check_end" [a_p_format, a_endchar] s_1.2; (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_n)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet (c_Python_modsupport_c_do_mklist_L195_fn (fuel + 2)) [a_p_format, a_p_va, a_endchar, a_n] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyList_New" [a_n] h; let s_2 := defaultCEnv "do_mkvalue" [a_p_format, a_p_va] s_1.2; (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_n)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_modsupport_c_do_mklist_L195_fn (fuel + 2)) [a_p_format, a_p_va, a_endchar, a_n] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [a_n] h; let s_2 := defaultCEnv "do_mkvalue" [a_p_format, a_p_va] s_1.2; let s_3 := defaultCEnv "__cwp_PyList_SET_ITEM" [s_1.1, (CVal.int 0), s_2.1] s_2.2; let s_4 := defaultCEnv "check_end" [a_p_format, a_endchar] s_3.2; (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_n)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_n)).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet (c_Python_modsupport_c_do_mklist_L195_fn (fuel + 2)) [a_p_format, a_p_va, a_endchar, a_n] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [a_n] h; let s_2 := defaultCEnv "do_mkvalue" [a_p_format, a_p_va] s_1.2; let s_3 := defaultCEnv "__cwp_PyList_SET_ITEM" [s_1.1, (CVal.int 0), s_2.1] s_2.2; let s_4 := defaultCEnv "check_end" [a_p_format, a_endchar] s_3.2; (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_n)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_n)).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → (callCFuncRet (c_Python_modsupport_c_do_mklist_L195_fn (fuel + 2)) [a_p_format, a_p_va, a_endchar, a_n] h = s_1.1)))

theorem c_Python_modsupport_c_do_mklist_L195_thm : c_Python_modsupport_c_do_mklist_L195_spec := by unfold c_Python_modsupport_c_do_mklist_L195_spec c_Python_modsupport_c_do_mklist_L195_fn; c_wp_loop

/-- Mirror of `Python/modsupport.c:225-254` (`do_mkstack`). -/
def c_Python_modsupport_c_do_mkstack_L225_fn (fuel : Nat) : CFunc :=
  { name := "do_mkstack"
    pyFile := "Python/modsupport.c"
    lineStart := 225
    lineEnd := 254
    params := ["stack", "p_format", "p_va", "endchar", "n"]
    body := (.seq (.ifElse (.binop .lt (.var "n") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.callAssign "w" "do_mkvalue" [(.var "p_format"), (.var "p_va")]) (.seq (.ifElse (.binop .eq (.var "w") (.int 0)) (.exprStmt (.call "do_ignore" [(.var "p_format"), (.var "p_va"), (.var "endchar"), (.binop .sub (.binop .sub (.var "n") (.var "i")) (.int 1))])) .nop) (.assignIndex (.var "stack") (.var "i") (.var "w")))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.unop .not (.call "check_end" [(.var "p_format"), (.var "endchar")])) .nop .nop) (.seq (.ret (.int 0)) (.seq (.assignLocal "n" (.var "i")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.index (.var "stack") (.var "i"))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.unop .neg (.int 1))))))))) }

def c_Python_modsupport_c_do_mkstack_L225_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_stack : Nat) (a_p_format : CVal) (a_p_va : CVal) (a_endchar : CVal) (a_n : CVal),
    (((evalBinOp .lt a_n (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_modsupport_c_do_mkstack_L225_fn (fuel + 2)) [(CVal.ptr o_stack), a_p_format, a_p_va, a_endchar, a_n] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "check_end" [a_p_format, a_endchar] h; (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_n)).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_modsupport_c_do_mkstack_L225_fn (fuel + 2)) [(CVal.ptr o_stack), a_p_format, a_p_va, a_endchar, a_n] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_end" [a_p_format, a_endchar] h; (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_n)).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet (c_Python_modsupport_c_do_mkstack_L225_fn (fuel + 2)) [(CVal.ptr o_stack), a_p_format, a_p_va, a_endchar, a_n] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "do_mkvalue" [a_p_format, a_p_va] h; let s_2 := defaultCEnv "do_ignore" [a_p_format, a_p_va, a_endchar, (evalBinOp .sub (evalBinOp .sub a_n (CVal.int 0)) (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "check_end" [a_p_format, a_endchar] (s_2.2.setArr o_stack 0 s_1.1); (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_n)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_n)).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet (c_Python_modsupport_c_do_mkstack_L225_fn (fuel + 2)) [(CVal.ptr o_stack), a_p_format, a_p_va, a_endchar, a_n] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "do_mkvalue" [a_p_format, a_p_va] h; let s_2 := defaultCEnv "do_ignore" [a_p_format, a_p_va, a_endchar, (evalBinOp .sub (evalBinOp .sub a_n (CVal.int 0)) (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "check_end" [a_p_format, a_endchar] (s_2.2.setArr o_stack 0 s_1.1); (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_n)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_n)).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet (c_Python_modsupport_c_do_mkstack_L225_fn (fuel + 2)) [(CVal.ptr o_stack), a_p_format, a_p_va, a_endchar, a_n] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "do_mkvalue" [a_p_format, a_p_va] h; let s_2 := defaultCEnv "check_end" [a_p_format, a_endchar] (s_1.2.setArr o_stack 0 s_1.1); (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_n)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_n)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Python_modsupport_c_do_mkstack_L225_fn (fuel + 2)) [(CVal.ptr o_stack), a_p_format, a_p_va, a_endchar, a_n] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "do_mkvalue" [a_p_format, a_p_va] h; let s_2 := defaultCEnv "check_end" [a_p_format, a_endchar] (s_1.2.setArr o_stack 0 s_1.1); (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_n)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_n)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet (c_Python_modsupport_c_do_mkstack_L225_fn (fuel + 2)) [(CVal.ptr o_stack), a_p_format, a_p_va, a_endchar, a_n] h = (CVal.int 0))))

theorem c_Python_modsupport_c_do_mkstack_L225_thm : c_Python_modsupport_c_do_mkstack_L225_spec := by unfold c_Python_modsupport_c_do_mkstack_L225_spec c_Python_modsupport_c_do_mkstack_L225_fn; c_wp_loop

/-- Mirror of `Python/modsupport.c:257-283` (`do_mktuple`). -/
def c_Python_modsupport_c_do_mktuple_L257_fn (fuel : Nat) : CFunc :=
  { name := "do_mktuple"
    pyFile := "Python/modsupport.c"
    lineStart := 257
    lineEnd := 283
    params := ["p_format", "p_va", "endchar", "n"]
    body := (.seq (.ifElse (.binop .lt (.var "n") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.call "PyTuple_New" [(.var "n")]) (.int 0)) (.seq (.exprStmt (.call "do_ignore" [(.var "p_format"), (.var "p_va"), (.var "endchar"), (.var "n")])) (.ret (.int 0))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.callAssign "w" "do_mkvalue" [(.var "p_format"), (.var "p_va")]) (.seq (.ifElse (.binop .eq (.var "w") (.int 0)) (.seq (.exprStmt (.call "do_ignore" [(.var "p_format"), (.var "p_va"), (.var "endchar"), (.binop .sub (.binop .sub (.var "n") (.var "i")) (.int 1))])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "v")])) (.ret (.int 0)))) .nop) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "v"), (.var "i"), (.var "w")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.unop .not (.call "check_end" [(.var "p_format"), (.var "endchar")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "v")])) (.ret (.int 0))) .nop) (.ret (.var "v")))))) }

def c_Python_modsupport_c_do_mktuple_L257_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_p_format : CVal) (a_p_va : CVal) (a_endchar : CVal) (a_n : CVal),
    (((evalBinOp .lt a_n (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_modsupport_c_do_mktuple_L257_fn (fuel + 2)) [a_p_format, a_p_va, a_endchar, a_n] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_n] h; (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_modsupport_c_do_mktuple_L257_fn (fuel + 2)) [a_p_format, a_p_va, a_endchar, a_n] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_n] h; let s_2 := defaultCEnv "check_end" [a_p_format, a_endchar] s_1.2; (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_n)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Python_modsupport_c_do_mktuple_L257_fn (fuel + 2)) [a_p_format, a_p_va, a_endchar, a_n] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_n] h; let s_2 := defaultCEnv "check_end" [a_p_format, a_endchar] s_1.2; (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_n)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet (c_Python_modsupport_c_do_mktuple_L257_fn (fuel + 2)) [a_p_format, a_p_va, a_endchar, a_n] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_n] h; let s_2 := defaultCEnv "do_mkvalue" [a_p_format, a_p_va] s_1.2; (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_n)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_modsupport_c_do_mktuple_L257_fn (fuel + 2)) [a_p_format, a_p_va, a_endchar, a_n] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_n] h; let s_2 := defaultCEnv "do_mkvalue" [a_p_format, a_p_va] s_1.2; let s_3 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [CVal.null, (CVal.int 0), s_2.1] s_2.2; let s_4 := defaultCEnv "check_end" [a_p_format, a_endchar] s_3.2; (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_n)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_n)).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet (c_Python_modsupport_c_do_mktuple_L257_fn (fuel + 2)) [a_p_format, a_p_va, a_endchar, a_n] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_n] h; let s_2 := defaultCEnv "do_mkvalue" [a_p_format, a_p_va] s_1.2; let s_3 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [CVal.null, (CVal.int 0), s_2.1] s_2.2; let s_4 := defaultCEnv "check_end" [a_p_format, a_endchar] s_3.2; (((evalBinOp .lt a_n (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_n)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_n)).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → (callCFuncRet (c_Python_modsupport_c_do_mktuple_L257_fn (fuel + 2)) [a_p_format, a_p_va, a_endchar, a_n] h = CVal.null)))

theorem c_Python_modsupport_c_do_mktuple_L257_thm : c_Python_modsupport_c_do_mktuple_L257_spec := by unfold c_Python_modsupport_c_do_mktuple_L257_spec c_Python_modsupport_c_do_mktuple_L257_fn; c_wp_loop

/-- Mirror of `Python/modsupport.c:602-627` (`PyModule_AddObjectRef`). -/
def c_Python_modsupport_c_PyModule_AddObjectRef_L602_fn : CFunc :=
  { name := "PyModule_AddObjectRef"
    pyFile := "Python/modsupport.c"
    lineStart := 602
    lineEnd := 627
    params := ["mod", "name", "value"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "mod"), (.unop .addr (.var "PyModule_Type"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "PyModule_AddObjectRef() first argument must be a module")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.var "value")) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "PyModule_AddObjectRef() must be called with an exception raised if value is NULL")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "dict" "PyModule_GetDict" [(.var "mod")]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "module '%s' has no __dict__"), (.call "PyModule_GetName" [(.var "mod")])])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "PyDict_SetItemString" [(.var "dict"), (.var "name"), (.var "value")])))))) }

def c_Python_modsupport_c_PyModule_AddObjectRef_L602_spec : Prop :=
  ∀ (h : CHeap) (o_mod : Nat) (a_name : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Python_modsupport_c_PyModule_AddObjectRef_L602_fn [(CVal.ptr o_mod), a_name, a_value] h).exc.isSome = true ∧ callCFuncRet c_Python_modsupport_c_PyModule_AddObjectRef_L602_fn [(CVal.ptr o_mod), a_name, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not a_value)).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Python_modsupport_c_PyModule_AddObjectRef_L602_fn [(CVal.ptr o_mod), a_name, a_value] h).exc.isSome = true ∧ callCFuncRet c_Python_modsupport_c_PyModule_AddObjectRef_L602_fn [(CVal.ptr o_mod), a_name, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not a_value)).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Python_modsupport_c_PyModule_AddObjectRef_L602_fn [(CVal.ptr o_mod), a_name, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyModule_GetDict" [(CVal.ptr o_mod)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not a_value)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_modsupport_c_PyModule_AddObjectRef_L602_fn [(CVal.ptr o_mod), a_name, a_value] h).exc.isSome = true ∧ callCFuncRet c_Python_modsupport_c_PyModule_AddObjectRef_L602_fn [(CVal.ptr o_mod), a_name, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyModule_GetDict" [(CVal.ptr o_mod)] s_1.2; let s_3 := defaultCEnv "PyDict_SetItemString" [s_2.1, a_name, a_value] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not a_value)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_modsupport_c_PyModule_AddObjectRef_L602_fn [(CVal.ptr o_mod), a_name, a_value] h = s_3.1)))

theorem c_Python_modsupport_c_PyModule_AddObjectRef_L602_thm : c_Python_modsupport_c_PyModule_AddObjectRef_L602_spec := by unfold c_Python_modsupport_c_PyModule_AddObjectRef_L602_spec c_Python_modsupport_c_PyModule_AddObjectRef_L602_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:104-114` (`_testfunc_array_in_struct2`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct2_L104_fn (fuel : Nat) : CFunc :=
  { name := "_testfunc_array_in_struct2"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 104
    lineEnd := 114
    params := ["in"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" []))) (.seq (.assignLocal "result" (.binop .add (.var "result") (.index (.field (.var "in") "data") (.var "i")))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "memset" [(.field (.var "in") "data"), (.int 0), (.opaque "sizeof_" [])])) (.ret (.var "result"))))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct2_L104_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_in : Nat),
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct2_L104_fn (fuel + 2)) [(CVal.ptr o_in)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct2_L104_fn (fuel + 2)) [(CVal.ptr o_in)] h = (evalBinOp .add (CVal.int 0) (indexVal h (h.fields o_in "data") (CVal.int 0)))))

theorem c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct2_L104_thm : c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct2_L104_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct2_L104_spec c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct2_L104_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:127-140` (`_testfunc_array_in_struct3A`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3A_L127_fn (fuel : Nat) : CFunc :=
  { name := "_testfunc_array_in_struct3A"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 127
    lineEnd := 140
    params := ["in"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" []))) (.seq (.assignLocal "result" (.binop .add (.var "result") (.index (.field (.var "in") "data") (.var "i")))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" []))) (.seq (.assignLocal "result" (.binop .add (.var "result") (.index (.field (.var "in") "more_data") (.var "i")))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "memset" [(.field (.var "in") "data"), (.int 0), (.opaque "sizeof_" [])])) (.ret (.var "result")))))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3A_L127_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_in : Nat),
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3A_L127_fn (fuel + 2)) [(CVal.ptr o_in)] h = (CVal.int 0)))

theorem c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3A_L127_thm : c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3A_L127_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3A_L127_spec c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3A_L127_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:173-176` (`_testfunc_array_in_struct3B`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_L173_fn (fuel : Nat) : CFunc :=
  { name := "_testfunc_array_in_struct3B"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 173
    lineEnd := 176
    params := ["in"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" []))) (.seq (.assignLocal "result" (.binop .add (.var "result") (.index (.field (.var "in") "data") (.var "i")))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "memset" [(.field (.var "in") "data"), (.int 0), (.opaque "sizeof_" [])])) (.ret (.var "result"))))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_L173_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_in : Nat),
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_L173_fn (fuel + 2)) [(CVal.ptr o_in)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_L173_fn (fuel + 2)) [(CVal.ptr o_in)] h = (evalBinOp .add (CVal.int 0) (indexVal h (h.fields o_in "data") (CVal.int 0)))))

theorem c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_L173_thm : c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_L173_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_L173_spec c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_L173_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:179-183` (`_testfunc_array_in_struct3B_set_defaults`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_set_defaults_L179_fn (fuel : Nat) : CFunc :=
  { name := "_testfunc_array_in_struct3B_set_defaults"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 179
    lineEnd := 183
    params := []
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" []))) (.seq (.assignIndex (.field (.var "s") "data") (.var "i") (.binop .add (.var "i") (.int 1))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "s"))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_set_defaults_L179_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_set_defaults_L179_fn (fuel + 2)) [] h = CVal.null)) ∧
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_set_defaults_L179_fn (fuel + 2)) [] h = CVal.null))

theorem c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_set_defaults_L179_thm : c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_set_defaults_L179_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_set_defaults_L179_spec c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_set_defaults_L179_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:197-200` (`_testfunc_array_in_struct3C`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_L197_fn (fuel : Nat) : CFunc :=
  { name := "_testfunc_array_in_struct3C"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 197
    lineEnd := 200
    params := ["in"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" []))) (.seq (.assignLocal "result" (.binop .add (.var "result") (.index (.field (.var "in") "data") (.var "i")))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "memset" [(.field (.var "in") "data"), (.int 0), (.opaque "sizeof_" [])])) (.ret (.var "result"))))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_L197_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_in : Nat),
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_L197_fn (fuel + 2)) [(CVal.ptr o_in)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_L197_fn (fuel + 2)) [(CVal.ptr o_in)] h = (evalBinOp .add (CVal.int 0) (indexVal h (h.fields o_in "data") (CVal.int 0)))))

theorem c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_L197_thm : c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_L197_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_L197_spec c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_L197_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:203-207` (`_testfunc_array_in_struct3C_set_defaults`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_set_defaults_L203_fn (fuel : Nat) : CFunc :=
  { name := "_testfunc_array_in_struct3C_set_defaults"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 203
    lineEnd := 207
    params := []
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" []))) (.seq (.assignIndex (.field (.var "s") "data") (.var "i") (.binop .add (.var "i") (.int 1))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "s"))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_set_defaults_L203_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_set_defaults_L203_fn (fuel + 2)) [] h = CVal.null)) ∧
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_set_defaults_L203_fn (fuel + 2)) [] h = CVal.null))

theorem c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_set_defaults_L203_thm : c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_set_defaults_L203_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_set_defaults_L203_spec c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_set_defaults_L203_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:221-224` (`_testfunc_array_in_struct3D`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_L221_fn (fuel : Nat) : CFunc :=
  { name := "_testfunc_array_in_struct3D"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 221
    lineEnd := 224
    params := ["in"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" []))) (.seq (.assignLocal "result" (.binop .add (.var "result") (.index (.field (.var "in") "data") (.var "i")))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "memset" [(.field (.var "in") "data"), (.int 0), (.opaque "sizeof_" [])])) (.ret (.var "result"))))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_L221_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_in : Nat),
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_L221_fn (fuel + 2)) [(CVal.ptr o_in)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_L221_fn (fuel + 2)) [(CVal.ptr o_in)] h = (evalBinOp .add (CVal.int 0) (indexVal h (h.fields o_in "data") (CVal.int 0)))))

theorem c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_L221_thm : c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_L221_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_L221_spec c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_L221_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:227-231` (`_testfunc_array_in_struct3D_set_defaults`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_set_defaults_L227_fn (fuel : Nat) : CFunc :=
  { name := "_testfunc_array_in_struct3D_set_defaults"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 227
    lineEnd := 231
    params := []
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" []))) (.seq (.assignIndex (.field (.var "s") "data") (.var "i") (.binop .add (.var "i") (.int 1))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "s"))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_set_defaults_L227_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_set_defaults_L227_fn (fuel + 2)) [] h = CVal.null)) ∧
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_set_defaults_L227_fn (fuel + 2)) [] h = CVal.null))

theorem c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_set_defaults_L227_thm : c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_set_defaults_L227_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_set_defaults_L227_spec c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_set_defaults_L227_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:242-245` (`_testfunc_array_in_struct3E`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_L242_fn (fuel : Nat) : CFunc :=
  { name := "_testfunc_array_in_struct3E"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 242
    lineEnd := 245
    params := ["in"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" []))) (.seq (.assignLocal "result" (.binop .add (.var "result") (.index (.field (.var "in") "data") (.var "i")))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "memset" [(.field (.var "in") "data"), (.int 0), (.opaque "sizeof_" [])])) (.ret (.var "result"))))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_L242_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_in : Nat),
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_L242_fn (fuel + 2)) [(CVal.ptr o_in)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_L242_fn (fuel + 2)) [(CVal.ptr o_in)] h = (evalBinOp .add (CVal.int 0) (indexVal h (h.fields o_in "data") (CVal.int 0)))))

theorem c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_L242_thm : c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_L242_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_L242_spec c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_L242_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:248-252` (`_testfunc_array_in_struct3E_set_defaults`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_set_defaults_L248_fn (fuel : Nat) : CFunc :=
  { name := "_testfunc_array_in_struct3E_set_defaults"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 248
    lineEnd := 252
    params := []
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" []))) (.seq (.assignIndex (.field (.var "s") "data") (.var "i") (.binop .add (.var "i") (.int 1))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "s"))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_set_defaults_L248_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_set_defaults_L248_fn (fuel + 2)) [] h = CVal.null)) ∧
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_set_defaults_L248_fn (fuel + 2)) [] h = CVal.null))

theorem c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_set_defaults_L248_thm : c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_set_defaults_L248_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_set_defaults_L248_spec c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_set_defaults_L248_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-abc-c-abc-reset-registry-L271"
    pyFile := "Modules/_abc.c"
    pyFns := ["_abc__reset_registry"]
    statement := "_abc__reset_registry satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_abc.c:271-288"
    status := .proven
    prop := ``c_Modules__abc_c__abc__reset_registry_L271_spec
    thm := some ``c_Modules__abc_c__abc__reset_registry_L271_thm },
  { id := "c-wp-Modules-abc-c-abc-reset-caches-L302"
    pyFile := "Modules/_abc.c"
    pyFns := ["_abc__reset_caches"]
    statement := "_abc__reset_caches satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_abc.c:302-325"
    status := .proven
    prop := ``c_Modules__abc_c__abc__reset_caches_L302_spec
    thm := some ``c_Modules__abc_c__abc__reset_caches_L302_thm },
  { id := "c-wp-Modules-abc-c-abc-get-dump-L341"
    pyFile := "Modules/_abc.c"
    pyFns := ["_abc__get_dump"]
    statement := "_abc__get_dump satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_abc.c:341-358"
    status := .proven
    prop := ``c_Modules__abc_c__abc__get_dump_L341_spec
    thm := some ``c_Modules__abc_c__abc__get_dump_L341_thm },
  { id := "c-wp-Modules-io-fileio-c-fileio-new-L198"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["fileio_new"]
    statement := "fileio_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/fileio.c:198-218"
    status := .proven
    prop := ``c_Modules__io_fileio_c_fileio_new_L198_spec
    thm := some ``c_Modules__io_fileio_c_fileio_new_L198_thm },
  { id := "c-wp-Modules-io-fileio-c-io-FileIO-readinto-impl-L683"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["_io_FileIO_readinto_impl"]
    statement := "_io_FileIO_readinto_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_io/fileio.c:683-709"
    status := .proven
    prop := ``c_Modules__io_fileio_c__io_FileIO_readinto_impl_L683_spec
    thm := some ``c_Modules__io_fileio_c__io_FileIO_readinto_impl_L683_thm },
  { id := "c-wp-Modules-io-fileio-c-io-FileIO-write-impl-L927"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["_io_FileIO_write_impl"]
    statement := "_io_FileIO_write_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_io/fileio.c:927-953"
    status := .proven
    prop := ``c_Modules__io_fileio_c__io_FileIO_write_impl_L927_spec
    thm := some ``c_Modules__io_fileio_c__io_FileIO_write_impl_L927_thm },
  { id := "c-wp-Modules-io-fileio-c-fileio-repr-L1179"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["fileio_repr"]
    statement := "fileio_repr satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_io/fileio.c:1179-1214"
    status := .proven
    prop := ``c_Modules__io_fileio_c_fileio_repr_L1179_spec
    thm := some ``c_Modules__io_fileio_c_fileio_repr_L1179_thm },
  { id := "c-wp-Modules-mathmodule-c-tl-fma-L172"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["tl_fma"]
    statement := "tl_fma satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/mathmodule.c:172-180"
    status := .proven
    prop := ``c_Modules_mathmodule_c_tl_fma_L172_spec
    thm := some ``c_Modules_mathmodule_c_tl_fma_L172_thm },
  { id := "c-wp-Modules-mathmodule-c-m-sinpi-L223"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["m_sinpi"]
    statement := "m_sinpi satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/mathmodule.c:223-254"
    status := .proven
    prop := ``c_Modules_mathmodule_c_m_sinpi_L223_spec
    thm := some ``c_Modules_mathmodule_c_m_sinpi_L223_thm },
  { id := "c-wp-Modules-mathmodule-c-loghelper-int-L1583"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["loghelper_int"]
    statement := "loghelper_int satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/mathmodule.c:1583-1612"
    status := .proven
    prop := ``c_Modules_mathmodule_c_loghelper_int_L1583_spec
    thm := some ``c_Modules_mathmodule_c_loghelper_int_L1583_thm },
  { id := "c-wp-Modules-mathmodule-c-vector-norm-L1897"
    pyFile := "Modules/mathmodule.c"
    pyFns := ["vector_norm"]
    statement := "vector_norm satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/mathmodule.c:1897-1945"
    status := .proven
    prop := ``c_Modules_mathmodule_c_vector_norm_L1897_spec
    thm := some ``c_Modules_mathmodule_c_vector_norm_L1897_thm },
  { id := "c-wp-Objects-lazyimportobject-c-PyEval-LazyImportFrom-L133"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["_PyEval_LazyImportFrom"]
    statement := "_PyEval_LazyImportFrom satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/lazyimportobject.c:133-150"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c__PyEval_LazyImportFrom_L133_spec
    thm := some ``c_Objects_lazyimportobject_c__PyEval_LazyImportFrom_L133_thm },
  { id := "c-wp-Objects-lazyimportobject-c-lazy-import-getattro-L184"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["lazy_import_getattro"]
    statement := "lazy_import_getattro satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/lazyimportobject.c:184-200"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c_lazy_import_getattro_L184_spec
    thm := some ``c_Objects_lazyimportobject_c_lazy_import_getattro_L184_thm },
  { id := "c-wp-Objects-lazyimportobject-c-lazy-import-name-L237"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["lazy_import_name"]
    statement := "lazy_import_name satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/lazyimportobject.c:237-247"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c_lazy_import_name_L237_spec
    thm := some ``c_Objects_lazyimportobject_c_lazy_import_name_L237_thm },
  { id := "c-wp-Objects-lazyimportobject-c-lazy-import-replay-from-L278"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["lazy_import_replay_from"]
    statement := "lazy_import_replay_from satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/lazyimportobject.c:278-296"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c_lazy_import_replay_from_L278_spec
    thm := some ``c_Objects_lazyimportobject_c_lazy_import_replay_from_L278_thm },
  { id := "c-wp-Python-jit-unwind-c-elfctx-append-sleb128-L161"
    pyFile := "Python/jit_unwind.c"
    pyFns := ["elfctx_append_sleb128"]
    statement := "elfctx_append_sleb128 satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/jit_unwind.c:161-171"
    status := .proven
    prop := ``c_Python_jit_unwind_c_elfctx_append_sleb128_L161_spec
    thm := some ``c_Python_jit_unwind_c_elfctx_append_sleb128_L161_thm },
  { id := "c-wp-Python-jit-unwind-c-elfctx-append-uleb128-L182"
    pyFile := "Python/jit_unwind.c"
    pyFns := ["elfctx_append_uleb128"]
    statement := "elfctx_append_uleb128 satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/jit_unwind.c:182-192"
    status := .proven
    prop := ``c_Python_jit_unwind_c_elfctx_append_uleb128_L182_spec
    thm := some ``c_Python_jit_unwind_c_elfctx_append_uleb128_L182_thm },
  { id := "c-wp-Python-jit-unwind-c-PyJitUnwind-BuildEhFrame-L266"
    pyFile := "Python/jit_unwind.c"
    pyFns := ["_PyJitUnwind_BuildEhFrame"]
    statement := "_PyJitUnwind_BuildEhFrame satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/jit_unwind.c:266-288"
    status := .proven
    prop := ``c_Python_jit_unwind_c__PyJitUnwind_BuildEhFrame_L266_spec
    thm := some ``c_Python_jit_unwind_c__PyJitUnwind_BuildEhFrame_L266_thm },
  { id := "c-wp-Python-jit-unwind-c-elf-init-ehframe-perf-L318"
    pyFile := "Python/jit_unwind.c"
    pyFns := ["elf_init_ehframe_perf"]
    statement := "elf_init_ehframe_perf satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/jit_unwind.c:318-649"
    status := .proven
    prop := ``c_Python_jit_unwind_c_elf_init_ehframe_perf_L318_spec
    thm := some ``c_Python_jit_unwind_c_elf_init_ehframe_perf_L318_thm },
  { id := "c-wp-Python-modsupport-c-countformat-L54"
    pyFile := "Python/modsupport.c"
    pyFns := ["countformat"]
    statement := "countformat satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/modsupport.c:54-93"
    status := .proven
    prop := ``c_Python_modsupport_c_countformat_L54_spec
    thm := some ``c_Python_modsupport_c_countformat_L54_thm },
  { id := "c-wp-Python-modsupport-c-check-end-L106"
    pyFile := "Python/modsupport.c"
    pyFns := ["check_end"]
    statement := "check_end satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Python/modsupport.c:106-122"
    status := .proven
    prop := ``c_Python_modsupport_c_check_end_L106_spec
    thm := some ``c_Python_modsupport_c_check_end_L106_thm },
  { id := "c-wp-Python-modsupport-c-do-mklist-L195"
    pyFile := "Python/modsupport.c"
    pyFns := ["do_mklist"]
    statement := "do_mklist satisfies universal fuel bounded-unroll postconditions on 7 loop path(s)"
    source := "Python/modsupport.c:195-222"
    status := .proven
    prop := ``c_Python_modsupport_c_do_mklist_L195_spec
    thm := some ``c_Python_modsupport_c_do_mklist_L195_thm },
  { id := "c-wp-Python-modsupport-c-do-mkstack-L225"
    pyFile := "Python/modsupport.c"
    pyFns := ["do_mkstack"]
    statement := "do_mkstack satisfies universal fuel bounded-unroll postconditions on 7 loop path(s)"
    source := "Python/modsupport.c:225-254"
    status := .proven
    prop := ``c_Python_modsupport_c_do_mkstack_L225_spec
    thm := some ``c_Python_modsupport_c_do_mkstack_L225_thm },
  { id := "c-wp-Python-modsupport-c-do-mktuple-L257"
    pyFile := "Python/modsupport.c"
    pyFns := ["do_mktuple"]
    statement := "do_mktuple satisfies universal fuel bounded-unroll postconditions on 7 loop path(s)"
    source := "Python/modsupport.c:257-283"
    status := .proven
    prop := ``c_Python_modsupport_c_do_mktuple_L257_spec
    thm := some ``c_Python_modsupport_c_do_mktuple_L257_thm },
  { id := "c-wp-Python-modsupport-c-PyModule-AddObjectRef-L602"
    pyFile := "Python/modsupport.c"
    pyFns := ["PyModule_AddObjectRef"]
    statement := "PyModule_AddObjectRef satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/modsupport.c:602-627"
    status := .proven
    prop := ``c_Python_modsupport_c_PyModule_AddObjectRef_L602_spec
    thm := some ``c_Python_modsupport_c_PyModule_AddObjectRef_L602_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-array-in-struct2-L104"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_array_in_struct2"]
    statement := "_testfunc_array_in_struct2 satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_ctypes/_ctypes_test.c:104-114"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct2_L104_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct2_L104_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-array-in-struct3A-L127"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_array_in_struct3A"]
    statement := "_testfunc_array_in_struct3A satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/_ctypes/_ctypes_test.c:127-140"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3A_L127_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3A_L127_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-array-in-struct3B-L173"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_array_in_struct3B"]
    statement := "_testfunc_array_in_struct3B satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_ctypes/_ctypes_test.c:173-176"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_L173_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_L173_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-array-in-struct3B-set-defaults-L179"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_array_in_struct3B_set_defaults"]
    statement := "_testfunc_array_in_struct3B_set_defaults satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_ctypes/_ctypes_test.c:179-183"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_set_defaults_L179_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_set_defaults_L179_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-array-in-struct3C-L197"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_array_in_struct3C"]
    statement := "_testfunc_array_in_struct3C satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_ctypes/_ctypes_test.c:197-200"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_L197_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_L197_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-array-in-struct3C-set-defaults-L203"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_array_in_struct3C_set_defaults"]
    statement := "_testfunc_array_in_struct3C_set_defaults satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_ctypes/_ctypes_test.c:203-207"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_set_defaults_L203_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_set_defaults_L203_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-array-in-struct3D-L221"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_array_in_struct3D"]
    statement := "_testfunc_array_in_struct3D satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_ctypes/_ctypes_test.c:221-224"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_L221_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_L221_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-array-in-struct3D-set-defaults-L227"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_array_in_struct3D_set_defaults"]
    statement := "_testfunc_array_in_struct3D_set_defaults satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_ctypes/_ctypes_test.c:227-231"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_set_defaults_L227_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_set_defaults_L227_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-array-in-struct3E-L242"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_array_in_struct3E"]
    statement := "_testfunc_array_in_struct3E satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_ctypes/_ctypes_test.c:242-245"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_L242_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_L242_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-array-in-struct3E-set-defaults-L248"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_array_in_struct3E_set_defaults"]
    statement := "_testfunc_array_in_struct3E_set_defaults satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_ctypes/_ctypes_test.c:248-252"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_set_defaults_L248_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_set_defaults_L248_thm }
]

end PyLean.CWP.CWave27e
