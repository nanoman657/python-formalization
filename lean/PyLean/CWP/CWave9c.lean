import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave9c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/bltinmodule.c:982-989` (`builtin_dir`). -/
def c_Python_bltinmodule_c_builtin_dir_L982_fn : CFunc :=
  { name := "builtin_dir"
    pyFile := "Python/bltinmodule.c"
    lineStart := 982
    lineEnd := 989
    params := ["self", "args"]
    body := (.seq (.assignLocal "arg" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "dir"), (.int 0), (.int 1), (.unop .addr (.var "arg"))])) (.ret (.int 0)) .nop) (.ret (.call "PyObject_Dir" [(.var "arg")])))) }

def c_Python_bltinmodule_c_builtin_dir_L982_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "dir"), (.int 0), (.int 1), (evalUnOp .addr (.int 0))] h).1)).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_dir_L982_fn [a_self, a_args] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "dir"), (.int 0), (.int 1), (evalUnOp .addr (.int 0))] h).1)).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_dir_L982_fn [a_self, a_args] h = (defaultCEnv "PyObject_Dir" [(.int 0)] (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "dir"), (.int 0), (.int 1), (evalUnOp .addr (.int 0))] h).2).1))

theorem c_Python_bltinmodule_c_builtin_dir_L982_thm : c_Python_bltinmodule_c_builtin_dir_L982_spec := by unfold c_Python_bltinmodule_c_builtin_dir_L982_spec c_Python_bltinmodule_c_builtin_dir_L982_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:1016-1020` (`builtin_divmod_impl`). -/
def c_Python_bltinmodule_c_builtin_divmod_impl_L1016_fn : CFunc :=
  { name := "builtin_divmod_impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1016
    lineEnd := 1020
    params := ["module", "x", "y"]
    body := (.ret (.call "PyNumber_Divmod" [(.var "x"), (.var "y")])) }

def c_Python_bltinmodule_c_builtin_divmod_impl_L1016_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_x : CVal) (a_y : CVal),
    callCFuncRet c_Python_bltinmodule_c_builtin_divmod_impl_L1016_fn [a_module, a_x, a_y] h = (defaultCEnv "PyNumber_Divmod" [a_x, a_y] h).1

theorem c_Python_bltinmodule_c_builtin_divmod_impl_L1016_thm : c_Python_bltinmodule_c_builtin_divmod_impl_L1016_spec := by unfold c_Python_bltinmodule_c_builtin_divmod_impl_L1016_spec c_Python_bltinmodule_c_builtin_divmod_impl_L1016_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:143-148` (`hashtable_compare_filename`). -/
def c_Python_tracemalloc_c_hashtable_compare_filename_L143_fn : CFunc :=
  { name := "hashtable_compare_filename"
    pyFile := "Python/tracemalloc.c"
    lineStart := 143
    lineEnd := 148
    params := ["key1", "key2"]
    body := (.seq (.assignLocal "filename1" (.var "key1")) (.seq (.assignLocal "filename2" (.var "key2")) (.ret (.binop .eq (.call "strcmp" [(.var "filename1"), (.var "filename2")]) (.int 0))))) }

def c_Python_tracemalloc_c_hashtable_compare_filename_L143_spec : Prop :=
  ∀ (h : CHeap) (a_key1 : CVal) (a_key2 : CVal),
    callCFuncRet c_Python_tracemalloc_c_hashtable_compare_filename_L143_fn [a_key1, a_key2] h = (evalBinOp .eq (defaultCEnv "strcmp" [a_key1, a_key2] h).1 (.int 0))

theorem c_Python_tracemalloc_c_hashtable_compare_filename_L143_thm : c_Python_tracemalloc_c_hashtable_compare_filename_L143_spec := by unfold c_Python_tracemalloc_c_hashtable_compare_filename_L143_spec c_Python_tracemalloc_c_hashtable_compare_filename_L143_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:152-156` (`hashtable_hash_uint`). -/
def c_Python_tracemalloc_c_hashtable_hash_uint_L152_fn : CFunc :=
  { name := "hashtable_hash_uint"
    pyFile := "Python/tracemalloc.c"
    lineStart := 152
    lineEnd := 156
    params := ["key_raw"]
    body := (.seq (.assignLocal "key" (.var "key_raw")) (.ret (.var "key"))) }

def c_Python_tracemalloc_c_hashtable_hash_uint_L152_spec : Prop :=
  ∀ (h : CHeap) (a_key_raw : CVal),
    callCFuncRet c_Python_tracemalloc_c_hashtable_hash_uint_L152_fn [a_key_raw] h = a_key_raw

theorem c_Python_tracemalloc_c_hashtable_hash_uint_L152_thm : c_Python_tracemalloc_c_hashtable_hash_uint_L152_spec := by unfold c_Python_tracemalloc_c_hashtable_hash_uint_L152_spec c_Python_tracemalloc_c_hashtable_hash_uint_L152_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:160-169` (`hashtable_new`). -/
def c_Python_tracemalloc_c_hashtable_new_L160_fn : CFunc :=
  { name := "hashtable_new"
    pyFile := "Python/tracemalloc.c"
    lineStart := 160
    lineEnd := 169
    params := ["hash_func", "compare_func", "key_destroy_func", "value_destroy_func"]
    body := (.seq (.assignLocal "hashtable_alloc" (.opaque "init_list" [(.var "malloc"), (.var "free")])) (.ret (.call "_Py_hashtable_new_full" [(.var "hash_func"), (.var "compare_func"), (.var "key_destroy_func"), (.var "value_destroy_func"), (.unop .addr (.var "hashtable_alloc"))]))) }

def c_Python_tracemalloc_c_hashtable_new_L160_spec : Prop :=
  ∀ (h : CHeap) (a_hash_func : CVal) (a_compare_func : CVal) (a_key_destroy_func : CVal) (a_value_destroy_func : CVal),
    callCFuncRet c_Python_tracemalloc_c_hashtable_new_L160_fn [a_hash_func, a_compare_func, a_key_destroy_func, a_value_destroy_func] h = (defaultCEnv "_Py_hashtable_new_full" [a_hash_func, a_compare_func, a_key_destroy_func, a_value_destroy_func, (evalUnOp .addr (.opaque "init_list" [.null, .null]))] h).1

theorem c_Python_tracemalloc_c_hashtable_new_L160_thm : c_Python_tracemalloc_c_hashtable_new_L160_spec := by unfold c_Python_tracemalloc_c_hashtable_new_L160_spec c_Python_tracemalloc_c_hashtable_new_L160_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:173-176` (`raw_malloc`). -/
def c_Python_tracemalloc_c_raw_malloc_L173_fn : CFunc :=
  { name := "raw_malloc"
    pyFile := "Python/tracemalloc.c"
    lineStart := 173
    lineEnd := 176
    params := ["size"]
    body := (.ret (.call "malloc" [(.field (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "allocators") "raw") "ctx"), (.var "size")])) }

def c_Python_tracemalloc_c_raw_malloc_L173_spec : Prop :=
  ∀ (h : CHeap) (a_size : CVal),
    callCFuncRet c_Python_tracemalloc_c_raw_malloc_L173_fn [a_size] h = (defaultCEnv "malloc" [(match (match (match (match .null with | CVal.ptr o => h.fields o "tracemalloc" | v => CVal.opaque "field:tracemalloc" [v]) with | CVal.ptr o => h.fields o "allocators" | v => CVal.opaque "field:allocators" [v]) with | CVal.ptr o => h.fields o "raw" | v => CVal.opaque "field:raw" [v]) with | CVal.ptr o => h.fields o "ctx" | v => CVal.opaque "field:ctx" [v]), a_size] h).1

theorem c_Python_tracemalloc_c_raw_malloc_L173_thm : c_Python_tracemalloc_c_raw_malloc_L173_spec := by unfold c_Python_tracemalloc_c_raw_malloc_L173_spec c_Python_tracemalloc_c_raw_malloc_L173_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:179-182` (`raw_free`). -/
def c_Python_tracemalloc_c_raw_free_L179_fn : CFunc :=
  { name := "raw_free"
    pyFile := "Python/tracemalloc.c"
    lineStart := 179
    lineEnd := 182
    params := ["ptr"]
    body := (.exprStmt (.call "free" [(.field (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "allocators") "raw") "ctx"), (.var "ptr")])) }

def c_Python_tracemalloc_c_raw_free_L179_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal),
    (callCFuncHeap c_Python_tracemalloc_c_raw_free_L179_fn [a_ptr] h).fields = ((defaultCEnv "free" [(match (match (match (match .null with | CVal.ptr o => h.fields o "tracemalloc" | v => CVal.opaque "field:tracemalloc" [v]) with | CVal.ptr o => h.fields o "allocators" | v => CVal.opaque "field:allocators" [v]) with | CVal.ptr o => h.fields o "raw" | v => CVal.opaque "field:raw" [v]) with | CVal.ptr o => h.fields o "ctx" | v => CVal.opaque "field:ctx" [v]), a_ptr] h).2).fields ∧
    (callCFuncHeap c_Python_tracemalloc_c_raw_free_L179_fn [a_ptr] h).exc = ((defaultCEnv "free" [(match (match (match (match .null with | CVal.ptr o => h.fields o "tracemalloc" | v => CVal.opaque "field:tracemalloc" [v]) with | CVal.ptr o => h.fields o "allocators" | v => CVal.opaque "field:allocators" [v]) with | CVal.ptr o => h.fields o "raw" | v => CVal.opaque "field:raw" [v]) with | CVal.ptr o => h.fields o "ctx" | v => CVal.opaque "field:ctx" [v]), a_ptr] h).2).exc

theorem c_Python_tracemalloc_c_raw_free_L179_thm : c_Python_tracemalloc_c_raw_free_L179_spec := by unfold c_Python_tracemalloc_c_raw_free_L179_spec c_Python_tracemalloc_c_raw_free_L179_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:280-284` (`hashtable_hash_traceback`). -/
def c_Python_tracemalloc_c_hashtable_hash_traceback_L280_fn : CFunc :=
  { name := "hashtable_hash_traceback"
    pyFile := "Python/tracemalloc.c"
    lineStart := 280
    lineEnd := 284
    params := ["key"]
    body := (.seq (.assignLocal "traceback" (.var "key")) (.ret (.field (.var "traceback") "hash"))) }

def c_Python_tracemalloc_c_hashtable_hash_traceback_L280_spec : Prop :=
  ∀ (h : CHeap) (o_key : Nat),
    callCFuncRet c_Python_tracemalloc_c_hashtable_hash_traceback_L280_fn [(.ptr o_key)] h = (h.fields o_key "hash")

theorem c_Python_tracemalloc_c_hashtable_hash_traceback_L280_thm : c_Python_tracemalloc_c_hashtable_hash_traceback_L280_spec := by unfold c_Python_tracemalloc_c_hashtable_hash_traceback_L280_spec c_Python_tracemalloc_c_hashtable_hash_traceback_L280_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:483-488` (`tracemalloc_create_traces_table`). -/
def c_Python_tracemalloc_c_tracemalloc_create_traces_table_L483_fn : CFunc :=
  { name := "tracemalloc_create_traces_table"
    pyFile := "Python/tracemalloc.c"
    lineStart := 483
    lineEnd := 488
    params := []
    body := (.ret (.call "hashtable_new" [(.var "_Py_hashtable_hash_ptr"), (.var "_Py_hashtable_compare_direct"), (.int 0), (.var "raw_free")])) }

def c_Python_tracemalloc_c_tracemalloc_create_traces_table_L483_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_tracemalloc_c_tracemalloc_create_traces_table_L483_fn [] h = (defaultCEnv "hashtable_new" [.null, .null, (.int 0), .null] h).1

theorem c_Python_tracemalloc_c_tracemalloc_create_traces_table_L483_thm : c_Python_tracemalloc_c_tracemalloc_create_traces_table_L483_spec := by unfold c_Python_tracemalloc_c_tracemalloc_create_traces_table_L483_spec c_Python_tracemalloc_c_tracemalloc_create_traces_table_L483_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:492-496` (`tracemalloc_destroy_domain`). -/
def c_Python_tracemalloc_c_tracemalloc_destroy_domain_L492_fn : CFunc :=
  { name := "tracemalloc_destroy_domain"
    pyFile := "Python/tracemalloc.c"
    lineStart := 492
    lineEnd := 496
    params := ["value"]
    body := (.seq (.assignLocal "ht" (.var "value")) (.exprStmt (.call "_Py_hashtable_destroy" [(.var "ht")]))) }

def c_Python_tracemalloc_c_tracemalloc_destroy_domain_L492_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal),
    (callCFuncHeap c_Python_tracemalloc_c_tracemalloc_destroy_domain_L492_fn [a_value] h).fields = ((defaultCEnv "_Py_hashtable_destroy" [a_value] h).2).fields ∧
    (callCFuncHeap c_Python_tracemalloc_c_tracemalloc_destroy_domain_L492_fn [a_value] h).exc = ((defaultCEnv "_Py_hashtable_destroy" [a_value] h).2).exc

theorem c_Python_tracemalloc_c_tracemalloc_destroy_domain_L492_thm : c_Python_tracemalloc_c_tracemalloc_destroy_domain_L492_spec := by unfold c_Python_tracemalloc_c_tracemalloc_destroy_domain_L492_spec c_Python_tracemalloc_c_tracemalloc_destroy_domain_L492_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:500-506` (`tracemalloc_create_domains_table`). -/
def c_Python_tracemalloc_c_tracemalloc_create_domains_table_L500_fn : CFunc :=
  { name := "tracemalloc_create_domains_table"
    pyFile := "Python/tracemalloc.c"
    lineStart := 500
    lineEnd := 506
    params := []
    body := (.ret (.call "hashtable_new" [(.var "hashtable_hash_uint"), (.var "_Py_hashtable_compare_direct"), (.int 0), (.var "tracemalloc_destroy_domain")])) }

def c_Python_tracemalloc_c_tracemalloc_create_domains_table_L500_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_tracemalloc_c_tracemalloc_create_domains_table_L500_fn [] h = (defaultCEnv "hashtable_new" [.null, .null, (.int 0), .null] h).1

theorem c_Python_tracemalloc_c_tracemalloc_create_domains_table_L500_thm : c_Python_tracemalloc_c_tracemalloc_create_domains_table_L500_spec := by unfold c_Python_tracemalloc_c_tracemalloc_create_domains_table_L500_spec c_Python_tracemalloc_c_tracemalloc_create_domains_table_L500_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:510-518` (`tracemalloc_get_traces_table`). -/
def c_Python_tracemalloc_c_tracemalloc_get_traces_table_L510_fn : CFunc :=
  { name := "tracemalloc_get_traces_table"
    pyFile := "Python/tracemalloc.c"
    lineStart := 510
    lineEnd := 518
    params := ["domain"]
    body := (.ifElse (.binop .eq (.var "domain") (.int 0)) (.ret (.field (.field (.var "_PyRuntime") "tracemalloc") "traces")) (.ret (.call "_Py_hashtable_get" [(.field (.field (.var "_PyRuntime") "tracemalloc") "domains"), (.var "domain")]))) }

def c_Python_tracemalloc_c_tracemalloc_get_traces_table_L510_spec : Prop :=
  ∀ (h : CHeap) (a_domain : CVal),
    (((evalBinOp .eq a_domain (.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_get_traces_table_L510_fn [a_domain] h = (match (match .null with | CVal.ptr o => h.fields o "tracemalloc" | v => CVal.opaque "field:tracemalloc" [v]) with | CVal.ptr o => h.fields o "traces" | v => CVal.opaque "field:traces" [v]))) ∧
    (((evalBinOp .eq a_domain (.int 0))).truthy = false → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_get_traces_table_L510_fn [a_domain] h = (defaultCEnv "_Py_hashtable_get" [(match (match .null with | CVal.ptr o => h.fields o "tracemalloc" | v => CVal.opaque "field:tracemalloc" [v]) with | CVal.ptr o => h.fields o "domains" | v => CVal.opaque "field:domains" [v]), a_domain] h).1))

theorem c_Python_tracemalloc_c_tracemalloc_get_traces_table_L510_thm : c_Python_tracemalloc_c_tracemalloc_get_traces_table_L510_spec := by unfold c_Python_tracemalloc_c_tracemalloc_get_traces_table_L510_spec c_Python_tracemalloc_c_tracemalloc_get_traces_table_L510_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:755-758` (`tracemalloc_malloc`). -/
def c_Python_tracemalloc_c_tracemalloc_malloc_L755_fn : CFunc :=
  { name := "tracemalloc_malloc"
    pyFile := "Python/tracemalloc.c"
    lineStart := 755
    lineEnd := 758
    params := ["ctx", "size"]
    body := (.ret (.call "tracemalloc_alloc" [(.int 0), (.var "ctx"), (.int 1), (.var "size")])) }

def c_Python_tracemalloc_c_tracemalloc_malloc_L755_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_size : CVal),
    callCFuncRet c_Python_tracemalloc_c_tracemalloc_malloc_L755_fn [a_ctx, a_size] h = (defaultCEnv "tracemalloc_alloc" [(.int 0), a_ctx, (.int 1), a_size] h).1

theorem c_Python_tracemalloc_c_tracemalloc_malloc_L755_thm : c_Python_tracemalloc_c_tracemalloc_malloc_L755_spec := by unfold c_Python_tracemalloc_c_tracemalloc_malloc_L755_spec c_Python_tracemalloc_c_tracemalloc_malloc_L755_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:762-765` (`tracemalloc_calloc`). -/
def c_Python_tracemalloc_c_tracemalloc_calloc_L762_fn : CFunc :=
  { name := "tracemalloc_calloc"
    pyFile := "Python/tracemalloc.c"
    lineStart := 762
    lineEnd := 765
    params := ["ctx", "nelem", "elsize"]
    body := (.ret (.call "tracemalloc_alloc" [(.int 1), (.var "ctx"), (.var "nelem"), (.var "elsize")])) }

def c_Python_tracemalloc_c_tracemalloc_calloc_L762_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_nelem : CVal) (a_elsize : CVal),
    callCFuncRet c_Python_tracemalloc_c_tracemalloc_calloc_L762_fn [a_ctx, a_nelem, a_elsize] h = (defaultCEnv "tracemalloc_alloc" [(.int 1), a_ctx, a_nelem, a_elsize] h).1

theorem c_Python_tracemalloc_c_tracemalloc_calloc_L762_thm : c_Python_tracemalloc_c_tracemalloc_calloc_L762_spec := by unfold c_Python_tracemalloc_c_tracemalloc_calloc_L762_spec c_Python_tracemalloc_c_tracemalloc_calloc_L762_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:1107-1124` (`tracemalloc_copy_trace`). -/
def c_Python_tracemalloc_c_tracemalloc_copy_trace_L1107_fn : CFunc :=
  { name := "tracemalloc_copy_trace"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1107
    lineEnd := 1124
    params := ["traces", "key", "value", "user_data"]
    body := (.seq (.assignLocal "traces2" (.var "user_data")) (.seq (.assignLocal "trace" (.var "value")) (.seq (.callAssign "trace2" "raw_malloc" [(.opaque "sizeof_trace_t" [])]) (.seq (.ifElse (.binop .eq (.var "trace2") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.unop .deref (.var "trace"))) (.seq (.ifElse (.binop .lt (.call "_Py_hashtable_set" [(.var "traces2"), (.var "key"), (.var "trace2")]) (.int 0)) (.seq (.exprStmt (.call "raw_free" [(.var "trace2")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))))))) }

def c_Python_tracemalloc_c_tracemalloc_copy_trace_L1107_spec : Prop :=
  ∀ (h : CHeap) (a_traces : CVal) (a_key : CVal) (a_value : CVal) (a_user_data : CVal),
    (((evalBinOp .eq (defaultCEnv "raw_malloc" [(.opaque "sizeof_trace_t" [])] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_copy_trace_L1107_fn [a_traces, a_key, a_value, a_user_data] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "raw_malloc" [(.opaque "sizeof_trace_t" [])] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_Py_hashtable_set" [a_user_data, a_key, (defaultCEnv "raw_malloc" [(.opaque "sizeof_trace_t" [])] h).1] (defaultCEnv "raw_malloc" [(.opaque "sizeof_trace_t" [])] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_copy_trace_L1107_fn [a_traces, a_key, a_value, a_user_data] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "raw_malloc" [(.opaque "sizeof_trace_t" [])] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_Py_hashtable_set" [a_user_data, a_key, (defaultCEnv "raw_malloc" [(.opaque "sizeof_trace_t" [])] h).1] (defaultCEnv "raw_malloc" [(.opaque "sizeof_trace_t" [])] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_copy_trace_L1107_fn [a_traces, a_key, a_value, a_user_data] h = (.int 0)))

theorem c_Python_tracemalloc_c_tracemalloc_copy_trace_L1107_thm : c_Python_tracemalloc_c_tracemalloc_copy_trace_L1107_spec := by unfold c_Python_tracemalloc_c_tracemalloc_copy_trace_L1107_spec c_Python_tracemalloc_c_tracemalloc_copy_trace_L1107_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:1128-1143` (`tracemalloc_copy_traces`). -/
def c_Python_tracemalloc_c_tracemalloc_copy_traces_L1128_fn : CFunc :=
  { name := "tracemalloc_copy_traces"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1128
    lineEnd := 1143
    params := ["traces"]
    body := (.seq (.callAssign "traces2" "tracemalloc_create_traces_table" []) (.seq (.ifElse (.binop .eq (.var "traces2") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "err" "_Py_hashtable_foreach" [(.var "traces"), (.var "tracemalloc_copy_trace"), (.var "traces2")]) (.seq (.ifElse (.var "err") (.seq (.exprStmt (.call "_Py_hashtable_destroy" [(.var "traces2")])) (.ret (.int 0))) .nop) (.ret (.var "traces2")))))) }

def c_Python_tracemalloc_c_tracemalloc_copy_traces_L1128_spec : Prop :=
  ∀ (h : CHeap) (a_traces : CVal),
    (((evalBinOp .eq (defaultCEnv "tracemalloc_create_traces_table" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_copy_traces_L1128_fn [a_traces] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "tracemalloc_create_traces_table" [] h).1 (.int 0))).truthy = false → ((defaultCEnv "_Py_hashtable_foreach" [a_traces, .null, (defaultCEnv "tracemalloc_create_traces_table" [] h).1] (defaultCEnv "tracemalloc_create_traces_table" [] h).2).1).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_copy_traces_L1128_fn [a_traces] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "tracemalloc_create_traces_table" [] h).1 (.int 0))).truthy = false → ((defaultCEnv "_Py_hashtable_foreach" [a_traces, .null, (defaultCEnv "tracemalloc_create_traces_table" [] h).1] (defaultCEnv "tracemalloc_create_traces_table" [] h).2).1).truthy = false → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_copy_traces_L1128_fn [a_traces] h = (defaultCEnv "tracemalloc_create_traces_table" [] h).1))

theorem c_Python_tracemalloc_c_tracemalloc_copy_traces_L1128_thm : c_Python_tracemalloc_c_tracemalloc_copy_traces_L1128_spec := by unfold c_Python_tracemalloc_c_tracemalloc_copy_traces_L1128_spec c_Python_tracemalloc_c_tracemalloc_copy_traces_L1128_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:1147-1164` (`tracemalloc_copy_domain`). -/
def c_Python_tracemalloc_c_tracemalloc_copy_domain_L1147_fn : CFunc :=
  { name := "tracemalloc_copy_domain"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1147
    lineEnd := 1164
    params := ["domains", "key", "value", "user_data"]
    body := (.seq (.assignLocal "domains2" (.var "user_data")) (.seq (.assignLocal "domain" (.var "key")) (.seq (.assignLocal "traces" (.var "value")) (.seq (.callAssign "traces2" "tracemalloc_copy_traces" [(.var "traces")]) (.seq (.ifElse (.binop .eq (.var "traces2") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "_Py_hashtable_set" [(.var "domains2"), (.var "domain"), (.var "traces2")]) (.int 0)) (.seq (.exprStmt (.call "_Py_hashtable_destroy" [(.var "traces2")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))))))) }

def c_Python_tracemalloc_c_tracemalloc_copy_domain_L1147_spec : Prop :=
  ∀ (h : CHeap) (a_domains : CVal) (a_key : CVal) (a_value : CVal) (a_user_data : CVal),
    (((evalBinOp .eq (defaultCEnv "tracemalloc_copy_traces" [a_value] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_copy_domain_L1147_fn [a_domains, a_key, a_value, a_user_data] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "tracemalloc_copy_traces" [a_value] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_Py_hashtable_set" [a_user_data, a_key, (defaultCEnv "tracemalloc_copy_traces" [a_value] h).1] (defaultCEnv "tracemalloc_copy_traces" [a_value] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_copy_domain_L1147_fn [a_domains, a_key, a_value, a_user_data] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "tracemalloc_copy_traces" [a_value] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_Py_hashtable_set" [a_user_data, a_key, (defaultCEnv "tracemalloc_copy_traces" [a_value] h).1] (defaultCEnv "tracemalloc_copy_traces" [a_value] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_copy_domain_L1147_fn [a_domains, a_key, a_value, a_user_data] h = (.int 0)))

theorem c_Python_tracemalloc_c_tracemalloc_copy_domain_L1147_thm : c_Python_tracemalloc_c_tracemalloc_copy_domain_L1147_spec := by unfold c_Python_tracemalloc_c_tracemalloc_copy_domain_L1147_spec c_Python_tracemalloc_c_tracemalloc_copy_domain_L1147_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:1168-1183` (`tracemalloc_copy_domains`). -/
def c_Python_tracemalloc_c_tracemalloc_copy_domains_L1168_fn : CFunc :=
  { name := "tracemalloc_copy_domains"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1168
    lineEnd := 1183
    params := ["domains"]
    body := (.seq (.callAssign "domains2" "tracemalloc_create_domains_table" []) (.seq (.ifElse (.binop .eq (.var "domains2") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "err" "_Py_hashtable_foreach" [(.var "domains"), (.var "tracemalloc_copy_domain"), (.var "domains2")]) (.seq (.ifElse (.var "err") (.seq (.exprStmt (.call "_Py_hashtable_destroy" [(.var "domains2")])) (.ret (.int 0))) .nop) (.ret (.var "domains2")))))) }

def c_Python_tracemalloc_c_tracemalloc_copy_domains_L1168_spec : Prop :=
  ∀ (h : CHeap) (a_domains : CVal),
    (((evalBinOp .eq (defaultCEnv "tracemalloc_create_domains_table" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_copy_domains_L1168_fn [a_domains] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "tracemalloc_create_domains_table" [] h).1 (.int 0))).truthy = false → ((defaultCEnv "_Py_hashtable_foreach" [a_domains, .null, (defaultCEnv "tracemalloc_create_domains_table" [] h).1] (defaultCEnv "tracemalloc_create_domains_table" [] h).2).1).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_copy_domains_L1168_fn [a_domains] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "tracemalloc_create_domains_table" [] h).1 (.int 0))).truthy = false → ((defaultCEnv "_Py_hashtable_foreach" [a_domains, .null, (defaultCEnv "tracemalloc_create_domains_table" [] h).1] (defaultCEnv "tracemalloc_create_domains_table" [] h).2).1).truthy = false → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_copy_domains_L1168_fn [a_domains] h = (defaultCEnv "tracemalloc_create_domains_table" [] h).1))

theorem c_Python_tracemalloc_c_tracemalloc_copy_domains_L1168_thm : c_Python_tracemalloc_c_tracemalloc_copy_domains_L1168_spec := by unfold c_Python_tracemalloc_c_tracemalloc_copy_domains_L1168_spec c_Python_tracemalloc_c_tracemalloc_copy_domains_L1168_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:1227-1231` (`tracemalloc_pyobject_decref`). -/
def c_Python_tracemalloc_c_tracemalloc_pyobject_decref_L1227_fn : CFunc :=
  { name := "tracemalloc_pyobject_decref"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1227
    lineEnd := 1231
    params := ["value"]
    body := (.seq (.assignLocal "obj" (.var "value")) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "obj")]))) }

def c_Python_tracemalloc_c_tracemalloc_pyobject_decref_L1227_spec : Prop :=
  ∀ (h : CHeap) (o_value : Nat),
    (callCFuncHeap c_Python_tracemalloc_c_tracemalloc_pyobject_decref_L1227_fn [(.ptr o_value)] h).refcnt o_value = h.refcnt o_value - 1

theorem c_Python_tracemalloc_c_tracemalloc_pyobject_decref_L1227_thm : c_Python_tracemalloc_c_tracemalloc_pyobject_decref_L1227_spec := by unfold c_Python_tracemalloc_c_tracemalloc_pyobject_decref_L1227_spec c_Python_tracemalloc_c_tracemalloc_pyobject_decref_L1227_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:1329-1337` (`tracemalloc_get_tracemalloc_memory_cb`). -/
def c_Python_tracemalloc_c_tracemalloc_get_tracemalloc_memory_cb_L1329_fn : CFunc :=
  { name := "tracemalloc_get_tracemalloc_memory_cb"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1329
    lineEnd := 1337
    params := ["domains", "key", "value", "user_data"]
    body := (.seq (.assignLocal "traces" (.var "value")) (.seq (.assignLocal "size" (.var "user_data")) (.ret (.int 0)))) }

def c_Python_tracemalloc_c_tracemalloc_get_tracemalloc_memory_cb_L1329_spec : Prop :=
  ∀ (h : CHeap) (a_domains : CVal) (a_key : CVal) (a_value : CVal) (a_user_data : CVal),
    callCFuncRet c_Python_tracemalloc_c_tracemalloc_get_tracemalloc_memory_cb_L1329_fn [a_domains, a_key, a_value, a_user_data] h = (.int 0)

theorem c_Python_tracemalloc_c_tracemalloc_get_tracemalloc_memory_cb_L1329_thm : c_Python_tracemalloc_c_tracemalloc_get_tracemalloc_memory_cb_L1329_spec := by unfold c_Python_tracemalloc_c_tracemalloc_get_tracemalloc_memory_cb_L1329_spec c_Python_tracemalloc_c_tracemalloc_get_tracemalloc_memory_cb_L1329_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:1389-1393` (`_PyTraceMalloc_Fini`). -/
def c_Python_tracemalloc_c__PyTraceMalloc_Fini_L1389_fn : CFunc :=
  { name := "_PyTraceMalloc_Fini"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1389
    lineEnd := 1393
    params := []
    body := (.seq (.exprStmt (.call "_Py_AssertHoldsTstateFunc" [(.str "__func__")])) (.exprStmt (.call "tracemalloc_deinit" []))) }

def c_Python_tracemalloc_c__PyTraceMalloc_Fini_L1389_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_tracemalloc_c__PyTraceMalloc_Fini_L1389_fn [] h).fields = ((defaultCEnv "tracemalloc_deinit" [] (defaultCEnv "_Py_AssertHoldsTstateFunc" [(.str "__func__")] h).2).2).fields ∧
    (callCFuncHeap c_Python_tracemalloc_c__PyTraceMalloc_Fini_L1389_fn [] h).exc = ((defaultCEnv "tracemalloc_deinit" [] (defaultCEnv "_Py_AssertHoldsTstateFunc" [(.str "__func__")] h).2).2).exc

theorem c_Python_tracemalloc_c__PyTraceMalloc_Fini_L1389_thm : c_Python_tracemalloc_c__PyTraceMalloc_Fini_L1389_spec := by unfold c_Python_tracemalloc_c__PyTraceMalloc_Fini_L1389_spec c_Python_tracemalloc_c__PyTraceMalloc_Fini_L1389_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:1572-1579` (`_PyTraceMalloc_GetObjectTraceback`). -/
def c_Python_tracemalloc_c__PyTraceMalloc_GetObjectTraceback_L1572_fn : CFunc :=
  { name := "_PyTraceMalloc_GetObjectTraceback"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1572
    lineEnd := 1579
    params := ["obj"]
    body := (.seq (.callAssign "type" "__cwp_Py_TYPE" [(.var "obj")]) (.seq (.callAssign "presize" "_PyType_PreHeaderSize" [(.var "type")]) (.seq (.assignLocal "ptr" (.binop .sub (.var "obj") (.var "presize"))) (.ret (.call "_PyTraceMalloc_GetTraceback" [(.int 0), (.var "ptr")]))))) }

def c_Python_tracemalloc_c__PyTraceMalloc_GetObjectTraceback_L1572_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    callCFuncRet c_Python_tracemalloc_c__PyTraceMalloc_GetObjectTraceback_L1572_fn [a_obj] h = (defaultCEnv "_PyTraceMalloc_GetTraceback" [(.int 0), (evalBinOp .sub a_obj (defaultCEnv "_PyType_PreHeaderSize" [(defaultCEnv "__cwp_Py_TYPE" [a_obj] h).1] (defaultCEnv "__cwp_Py_TYPE" [a_obj] h).2).1)] (defaultCEnv "_PyType_PreHeaderSize" [(defaultCEnv "__cwp_Py_TYPE" [a_obj] h).1] (defaultCEnv "__cwp_Py_TYPE" [a_obj] h).2).2).1

theorem c_Python_tracemalloc_c__PyTraceMalloc_GetObjectTraceback_L1572_thm : c_Python_tracemalloc_c__PyTraceMalloc_GetObjectTraceback_L1572_spec := by unfold c_Python_tracemalloc_c__PyTraceMalloc_GetObjectTraceback_L1572_spec c_Python_tracemalloc_c__PyTraceMalloc_GetObjectTraceback_L1572_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:1581-1584` (`_PyTraceMalloc_GetTracebackLimit`). -/
def c_Python_tracemalloc_c__PyTraceMalloc_GetTracebackLimit_L1581_fn : CFunc :=
  { name := "_PyTraceMalloc_GetTracebackLimit"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1581
    lineEnd := 1584
    params := []
    body := (.ret (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "max_nframe")) }

def c_Python_tracemalloc_c__PyTraceMalloc_GetTracebackLimit_L1581_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_tracemalloc_c__PyTraceMalloc_GetTracebackLimit_L1581_fn [] h = (match (match (match .null with | CVal.ptr o => h.fields o "tracemalloc" | v => CVal.opaque "field:tracemalloc" [v]) with | CVal.ptr o => h.fields o "config" | v => CVal.opaque "field:config" [v]) with | CVal.ptr o => h.fields o "max_nframe" | v => CVal.opaque "field:max_nframe" [v])

theorem c_Python_tracemalloc_c__PyTraceMalloc_GetTracebackLimit_L1581_thm : c_Python_tracemalloc_c__PyTraceMalloc_GetTracebackLimit_L1581_spec := by unfold c_Python_tracemalloc_c__PyTraceMalloc_GetTracebackLimit_L1581_spec c_Python_tracemalloc_c__PyTraceMalloc_GetTracebackLimit_L1581_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:2291-2296` (`builtin_pow_impl`). -/
def c_Python_bltinmodule_c_builtin_pow_impl_L2291_fn : CFunc :=
  { name := "builtin_pow_impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 2291
    lineEnd := 2296
    params := ["module", "base", "exp", "mod"]
    body := (.ret (.call "PyNumber_Power" [(.var "base"), (.var "exp"), (.var "mod")])) }

def c_Python_bltinmodule_c_builtin_pow_impl_L2291_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_base : CVal) (a_exp : CVal) (a_mod : CVal),
    callCFuncRet c_Python_bltinmodule_c_builtin_pow_impl_L2291_fn [a_module, a_base, a_exp, a_mod] h = (defaultCEnv "PyNumber_Power" [a_base, a_exp, a_mod] h).1

theorem c_Python_bltinmodule_c_builtin_pow_impl_L2291_thm : c_Python_bltinmodule_c_builtin_pow_impl_L2291_spec := by unfold c_Python_bltinmodule_c_builtin_pow_impl_L2291_spec c_Python_bltinmodule_c_builtin_pow_impl_L2291_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:2674-2678` (`builtin_repr`). -/
def c_Python_bltinmodule_c_builtin_repr_L2674_fn : CFunc :=
  { name := "builtin_repr"
    pyFile := "Python/bltinmodule.c"
    lineStart := 2674
    lineEnd := 2678
    params := ["module", "obj"]
    body := (.ret (.call "PyObject_Repr" [(.var "obj")])) }

def c_Python_bltinmodule_c_builtin_repr_L2674_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_obj : CVal),
    callCFuncRet c_Python_bltinmodule_c_builtin_repr_L2674_fn [a_module, a_obj] h = (defaultCEnv "PyObject_Repr" [a_obj] h).1

theorem c_Python_bltinmodule_c_builtin_repr_L2674_thm : c_Python_bltinmodule_c_builtin_repr_L2674_spec := by unfold c_Python_bltinmodule_c_builtin_repr_L2674_spec c_Python_bltinmodule_c_builtin_repr_L2674_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:2832-2835` (`cs_from_double`). -/
def c_Python_bltinmodule_c_cs_from_double_L2832_fn : CFunc :=
  { name := "cs_from_double"
    pyFile := "Python/bltinmodule.c"
    lineStart := 2832
    lineEnd := 2835
    params := ["x"]
    body := (.ret (.opaque "compound_lit" [])) }

def c_Python_bltinmodule_c_cs_from_double_L2832_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal),
    callCFuncRet c_Python_bltinmodule_c_cs_from_double_L2832_fn [a_x] h = (.opaque "compound_lit" [])

theorem c_Python_bltinmodule_c_cs_from_double_L2832_thm : c_Python_bltinmodule_c_cs_from_double_L2832_spec := by unfold c_Python_bltinmodule_c_cs_from_double_L2832_spec c_Python_bltinmodule_c_cs_from_double_L2832_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:2851-2860` (`cs_to_double`). -/
def c_Python_bltinmodule_c_cs_to_double_L2851_fn : CFunc :=
  { name := "cs_to_double"
    pyFile := "Python/bltinmodule.c"
    lineStart := 2851
    lineEnd := 2860
    params := ["total"]
    body := (.seq (.ifElse (.binop .and (.field (.var "total") "lo") (.call "__builtin_isfinite" [(.field (.var "total") "lo")])) (.ret (.binop .add (.field (.var "total") "hi") (.field (.var "total") "lo"))) .nop) (.ret (.field (.var "total") "hi"))) }

def c_Python_bltinmodule_c_cs_to_double_L2851_spec : Prop :=
  ∀ (h : CHeap) (o_total : Nat),
    (((evalBinOp .and (h.fields o_total "lo") (defaultCEnv "__builtin_isfinite" [(h.fields o_total "lo")] h).1)).truthy = true → (callCFuncRet c_Python_bltinmodule_c_cs_to_double_L2851_fn [(.ptr o_total)] h = (evalBinOp .add ((defaultCEnv "__builtin_isfinite" [(h.fields o_total "lo")] h).2.fields o_total "hi") ((defaultCEnv "__builtin_isfinite" [(h.fields o_total "lo")] h).2.fields o_total "lo")))) ∧
    (((evalBinOp .and (h.fields o_total "lo") (defaultCEnv "__builtin_isfinite" [(h.fields o_total "lo")] h).1)).truthy = false → (callCFuncRet c_Python_bltinmodule_c_cs_to_double_L2851_fn [(.ptr o_total)] h = ((defaultCEnv "__builtin_isfinite" [(h.fields o_total "lo")] h).2.fields o_total "hi")))

theorem c_Python_bltinmodule_c_cs_to_double_L2851_thm : c_Python_bltinmodule_c_cs_to_double_L2851_spec := by unfold c_Python_bltinmodule_c_cs_to_double_L2851_spec c_Python_bltinmodule_c_cs_to_double_L2851_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:3130-3140` (`builtin_isinstance_impl`). -/
def c_Python_bltinmodule_c_builtin_isinstance_impl_L3130_fn : CFunc :=
  { name := "builtin_isinstance_impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 3130
    lineEnd := 3140
    params := ["module", "obj", "class_or_tuple"]
    body := (.seq (.callAssign "retval" "PyObject_IsInstance" [(.var "obj"), (.var "class_or_tuple")]) (.seq (.ifElse (.binop .lt (.var "retval") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyBool_FromLong" [(.var "retval")])))) }

def c_Python_bltinmodule_c_builtin_isinstance_impl_L3130_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_obj : CVal) (a_class_or_tuple : CVal),
    (((evalBinOp .lt (defaultCEnv "PyObject_IsInstance" [a_obj, a_class_or_tuple] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_isinstance_impl_L3130_fn [a_module, a_obj, a_class_or_tuple] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyObject_IsInstance" [a_obj, a_class_or_tuple] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_isinstance_impl_L3130_fn [a_module, a_obj, a_class_or_tuple] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "PyObject_IsInstance" [a_obj, a_class_or_tuple] h).1] (defaultCEnv "PyObject_IsInstance" [a_obj, a_class_or_tuple] h).2).1))

theorem c_Python_bltinmodule_c_builtin_isinstance_impl_L3130_thm : c_Python_bltinmodule_c_builtin_isinstance_impl_L3130_spec := by unfold c_Python_bltinmodule_c_builtin_isinstance_impl_L3130_spec c_Python_bltinmodule_c_builtin_isinstance_impl_L3130_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:3158-3168` (`builtin_issubclass_impl`). -/
def c_Python_bltinmodule_c_builtin_issubclass_impl_L3158_fn : CFunc :=
  { name := "builtin_issubclass_impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 3158
    lineEnd := 3168
    params := ["module", "cls", "class_or_tuple"]
    body := (.seq (.callAssign "retval" "PyObject_IsSubclass" [(.var "cls"), (.var "class_or_tuple")]) (.seq (.ifElse (.binop .lt (.var "retval") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyBool_FromLong" [(.var "retval")])))) }

def c_Python_bltinmodule_c_builtin_issubclass_impl_L3158_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_cls : CVal) (a_class_or_tuple : CVal),
    (((evalBinOp .lt (defaultCEnv "PyObject_IsSubclass" [a_cls, a_class_or_tuple] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_issubclass_impl_L3158_fn [a_module, a_cls, a_class_or_tuple] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyObject_IsSubclass" [a_cls, a_class_or_tuple] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_issubclass_impl_L3158_fn [a_module, a_cls, a_class_or_tuple] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "PyObject_IsSubclass" [a_cls, a_class_or_tuple] h).1] (defaultCEnv "PyObject_IsSubclass" [a_cls, a_class_or_tuple] h).2).1))

theorem c_Python_bltinmodule_c_builtin_issubclass_impl_L3158_thm : c_Python_bltinmodule_c_builtin_issubclass_impl_L3158_spec := by unfold c_Python_bltinmodule_c_builtin_issubclass_impl_L3158_spec c_Python_bltinmodule_c_builtin_issubclass_impl_L3158_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:3358-3366` (`zip_reduce`). -/
def c_Python_bltinmodule_c_zip_reduce_L3358_fn : CFunc :=
  { name := "zip_reduce"
    pyFile := "Python/bltinmodule.c"
    lineStart := 3358
    lineEnd := 3366
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "lz" (.var "self")) (.seq (.ifElse (.field (.var "lz") "strict") (.ret (.call "PyTuple_Pack" [(.int 3), (.call "__cwp_Py_TYPE" [(.var "lz")]), (.field (.var "lz") "ittuple"), (.unop .addr (.bool true))])) .nop) (.ret (.call "_PyTuple_FromPair" [(.call "__cwp_Py_TYPE" [(.var "lz")]), (.field (.var "lz") "ittuple")])))) }

def c_Python_bltinmodule_c_zip_reduce_L3358_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (((h.fields o_self "strict")).truthy = true → (callCFuncRet c_Python_bltinmodule_c_zip_reduce_L3358_fn [(.ptr o_self), a__unused_ignored] h = (defaultCEnv "PyTuple_Pack" [(.int 3), (h.fields o_self "__type__"), (h.fields o_self "ittuple"), (evalUnOp .addr (.bool true))] h).1)) ∧
    (((h.fields o_self "strict")).truthy = false → (callCFuncRet c_Python_bltinmodule_c_zip_reduce_L3358_fn [(.ptr o_self), a__unused_ignored] h = (defaultCEnv "_PyTuple_FromPair" [(h.fields o_self "__type__"), (h.fields o_self "ittuple")] h).1))

theorem c_Python_bltinmodule_c_zip_reduce_L3358_thm : c_Python_bltinmodule_c_zip_reduce_L3358_spec := by unfold c_Python_bltinmodule_c_zip_reduce_L3358_spec c_Python_bltinmodule_c_zip_reduce_L3358_fn; c_wp

/-- Mirror of `Python/bltinmodule.c:3369-3378` (`zip_setstate`). -/
def c_Python_bltinmodule_c_zip_setstate_L3369_fn : CFunc :=
  { name := "zip_setstate"
    pyFile := "Python/bltinmodule.c"
    lineStart := 3369
    lineEnd := 3378
    params := ["self", "state"]
    body := (.seq (.callAssign "strict" "PyObject_IsTrue" [(.var "state")]) (.seq (.ifElse (.binop .lt (.var "strict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "lz" (.var "self")) (.seq (.assignField (.var "lz") "strict" (.var "strict")) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Python_bltinmodule_c_zip_setstate_L3369_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_state : CVal),
    (((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_state] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_zip_setstate_L3369_fn [(.ptr o_self), a_state] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_state] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_zip_setstate_L3369_fn [(.ptr o_self), a_state] h = (.opaque "Py_None" [])))

theorem c_Python_bltinmodule_c_zip_setstate_L3369_thm : c_Python_bltinmodule_c_zip_setstate_L3369_spec := by unfold c_Python_bltinmodule_c_zip_setstate_L3369_spec c_Python_bltinmodule_c_zip_setstate_L3369_fn; c_wp

/-- Mirror of `Python/tracemalloc.c:135-139` (`hashtable_hash_filename`). -/
def c_Python_tracemalloc_c_hashtable_hash_filename_L135_fn : CFunc :=
  { name := "hashtable_hash_filename"
    pyFile := "Python/tracemalloc.c"
    lineStart := 135
    lineEnd := 139
    params := ["key"]
    body := (.seq (.assignLocal "filename" (.var "key")) (.ret (.call "Py_HashBuffer" [(.var "filename"), (.call "strlen" [(.var "filename")])]))) }

def c_Python_tracemalloc_c_hashtable_hash_filename_L135_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal),
    callCFuncRet c_Python_tracemalloc_c_hashtable_hash_filename_L135_fn [a_key] h = (defaultCEnv "Py_HashBuffer" [a_key, (defaultCEnv "strlen" [a_key] h).1] (defaultCEnv "strlen" [a_key] h).2).1

theorem c_Python_tracemalloc_c_hashtable_hash_filename_L135_thm : c_Python_tracemalloc_c_hashtable_hash_filename_L135_spec := by unfold c_Python_tracemalloc_c_hashtable_hash_filename_L135_spec c_Python_tracemalloc_c_hashtable_hash_filename_L135_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:75-80` (`pyexpat_get_state`). -/
def c_Modules_pyexpat_c_pyexpat_get_state_L75_fn : CFunc :=
  { name := "pyexpat_get_state"
    pyFile := "Modules/pyexpat.c"
    lineStart := 75
    lineEnd := 80
    params := ["module"]
    body := (.seq (.callAssign "state" "PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.ret (.var "state")))) }

def c_Modules_pyexpat_c_pyexpat_get_state_L75_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_pyexpat_c_pyexpat_get_state_L75_fn [a_module] h = (defaultCEnv "PyModule_GetState" [a_module] h).1

theorem c_Modules_pyexpat_c_pyexpat_get_state_L75_thm : c_Modules_pyexpat_c_pyexpat_get_state_L75_spec := by unfold c_Modules_pyexpat_c_pyexpat_get_state_L75_spec c_Modules_pyexpat_c_pyexpat_get_state_L75_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:160-167` (`set_xml_error_attr_location`). -/
def c_Modules_pyexpat_c_set_xml_error_attr_location_L160_fn : CFunc :=
  { name := "set_xml_error_attr_location"
    pyFile := "Modules/pyexpat.c"
    lineStart := 160
    lineEnd := 167
    params := ["err", "name", "value"]
    body := (.seq (.callAssign "v" "PyLong_FromUnsignedLongLong" [(.var "value")]) (.seq (.assignLocal "ok" (.binop .and (.binop .ne (.var "v") (.int 0)) (.binop .ne (.call "PyObject_SetAttrString" [(.var "err"), (.var "name"), (.var "v")]) (.unop .neg (.int 1))))) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "v")])) (.ret (.var "ok"))))) }

def c_Modules_pyexpat_c_set_xml_error_attr_location_L160_spec : Prop :=
  ∀ (h : CHeap) (a_err : CVal) (a_name : CVal) (a_value : CVal),
    callCFuncRet c_Modules_pyexpat_c_set_xml_error_attr_location_L160_fn [a_err, a_name, a_value] h = (evalBinOp .and (evalBinOp .ne (defaultCEnv "PyLong_FromUnsignedLongLong" [a_value] h).1 (.int 0)) (evalBinOp .ne (defaultCEnv "PyObject_SetAttrString" [a_err, a_name, (defaultCEnv "PyLong_FromUnsignedLongLong" [a_value] h).1] (defaultCEnv "PyLong_FromUnsignedLongLong" [a_value] h).2).1 (evalUnOp .neg (.int 1))))

theorem c_Modules_pyexpat_c_set_xml_error_attr_location_L160_thm : c_Modules_pyexpat_c_set_xml_error_attr_location_L160_spec := by unfold c_Modules_pyexpat_c_set_xml_error_attr_location_L160_spec c_Modules_pyexpat_c_set_xml_error_attr_location_L160_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:247-256` (`conv_string_to_unicode`). -/
def c_Modules_pyexpat_c_conv_string_to_unicode_L247_fn : CFunc :=
  { name := "conv_string_to_unicode"
    pyFile := "Modules/pyexpat.c"
    lineStart := 247
    lineEnd := 256
    params := ["str"]
    body := (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.ret (.call "PyUnicode_DecodeUTF8" [(.var "str"), (.call "strlen" [(.var "str")]), (.str "strict")]))) }

def c_Modules_pyexpat_c_conv_string_to_unicode_L247_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal),
    (((evalBinOp .eq a_str (.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_conv_string_to_unicode_L247_fn [a_str] h = (.opaque "Py_None" []))) ∧
    (((evalBinOp .eq a_str (.int 0))).truthy = false → (callCFuncRet c_Modules_pyexpat_c_conv_string_to_unicode_L247_fn [a_str] h = (defaultCEnv "PyUnicode_DecodeUTF8" [a_str, (defaultCEnv "strlen" [a_str] h).1, (.str "strict")] (defaultCEnv "strlen" [a_str] h).2).1))

theorem c_Modules_pyexpat_c_conv_string_to_unicode_L247_thm : c_Modules_pyexpat_c_conv_string_to_unicode_L247_spec := by unfold c_Modules_pyexpat_c_conv_string_to_unicode_L247_spec c_Modules_pyexpat_c_conv_string_to_unicode_L247_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-bltinmodule-c-builtin-dir-L982"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_dir"]
    statement := "builtin_dir satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/bltinmodule.c:982-989"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_dir_L982_spec
    thm := some ``c_Python_bltinmodule_c_builtin_dir_L982_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-divmod-impl-L1016"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_divmod_impl"]
    statement := "builtin_divmod_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/bltinmodule.c:1016-1020"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_divmod_impl_L1016_spec
    thm := some ``c_Python_bltinmodule_c_builtin_divmod_impl_L1016_thm },
  { id := "c-wp-Python-tracemalloc-c-hashtable-compare-filename-L143"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["hashtable_compare_filename"]
    statement := "hashtable_compare_filename satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/tracemalloc.c:143-148"
    status := .proven
    prop := ``c_Python_tracemalloc_c_hashtable_compare_filename_L143_spec
    thm := some ``c_Python_tracemalloc_c_hashtable_compare_filename_L143_thm },
  { id := "c-wp-Python-tracemalloc-c-hashtable-hash-uint-L152"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["hashtable_hash_uint"]
    statement := "hashtable_hash_uint satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/tracemalloc.c:152-156"
    status := .proven
    prop := ``c_Python_tracemalloc_c_hashtable_hash_uint_L152_spec
    thm := some ``c_Python_tracemalloc_c_hashtable_hash_uint_L152_thm },
  { id := "c-wp-Python-tracemalloc-c-hashtable-new-L160"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["hashtable_new"]
    statement := "hashtable_new satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/tracemalloc.c:160-169"
    status := .proven
    prop := ``c_Python_tracemalloc_c_hashtable_new_L160_spec
    thm := some ``c_Python_tracemalloc_c_hashtable_new_L160_thm },
  { id := "c-wp-Python-tracemalloc-c-raw-malloc-L173"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["raw_malloc"]
    statement := "raw_malloc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/tracemalloc.c:173-176"
    status := .proven
    prop := ``c_Python_tracemalloc_c_raw_malloc_L173_spec
    thm := some ``c_Python_tracemalloc_c_raw_malloc_L173_thm },
  { id := "c-wp-Python-tracemalloc-c-raw-free-L179"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["raw_free"]
    statement := "raw_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/tracemalloc.c:179-182"
    status := .proven
    prop := ``c_Python_tracemalloc_c_raw_free_L179_spec
    thm := some ``c_Python_tracemalloc_c_raw_free_L179_thm },
  { id := "c-wp-Python-tracemalloc-c-hashtable-hash-traceback-L280"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["hashtable_hash_traceback"]
    statement := "hashtable_hash_traceback satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/tracemalloc.c:280-284"
    status := .proven
    prop := ``c_Python_tracemalloc_c_hashtable_hash_traceback_L280_spec
    thm := some ``c_Python_tracemalloc_c_hashtable_hash_traceback_L280_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-create-traces-table-L483"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_create_traces_table"]
    statement := "tracemalloc_create_traces_table satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/tracemalloc.c:483-488"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_create_traces_table_L483_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_create_traces_table_L483_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-destroy-domain-L492"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_destroy_domain"]
    statement := "tracemalloc_destroy_domain satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/tracemalloc.c:492-496"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_destroy_domain_L492_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_destroy_domain_L492_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-create-domains-table-L500"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_create_domains_table"]
    statement := "tracemalloc_create_domains_table satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/tracemalloc.c:500-506"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_create_domains_table_L500_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_create_domains_table_L500_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-get-traces-table-L510"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_get_traces_table"]
    statement := "tracemalloc_get_traces_table satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/tracemalloc.c:510-518"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_get_traces_table_L510_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_get_traces_table_L510_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-malloc-L755"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_malloc"]
    statement := "tracemalloc_malloc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/tracemalloc.c:755-758"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_malloc_L755_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_malloc_L755_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-calloc-L762"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_calloc"]
    statement := "tracemalloc_calloc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/tracemalloc.c:762-765"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_calloc_L762_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_calloc_L762_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-copy-trace-L1107"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_copy_trace"]
    statement := "tracemalloc_copy_trace satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/tracemalloc.c:1107-1124"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_copy_trace_L1107_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_copy_trace_L1107_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-copy-traces-L1128"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_copy_traces"]
    statement := "tracemalloc_copy_traces satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/tracemalloc.c:1128-1143"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_copy_traces_L1128_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_copy_traces_L1128_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-copy-domain-L1147"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_copy_domain"]
    statement := "tracemalloc_copy_domain satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/tracemalloc.c:1147-1164"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_copy_domain_L1147_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_copy_domain_L1147_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-copy-domains-L1168"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_copy_domains"]
    statement := "tracemalloc_copy_domains satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/tracemalloc.c:1168-1183"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_copy_domains_L1168_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_copy_domains_L1168_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-pyobject-decref-L1227"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_pyobject_decref"]
    statement := "tracemalloc_pyobject_decref satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/tracemalloc.c:1227-1231"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_pyobject_decref_L1227_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_pyobject_decref_L1227_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-get-tracemalloc-memory-cb-L1329"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_get_tracemalloc_memory_cb"]
    statement := "tracemalloc_get_tracemalloc_memory_cb satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/tracemalloc.c:1329-1337"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_get_tracemalloc_memory_cb_L1329_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_get_tracemalloc_memory_cb_L1329_thm },
  { id := "c-wp-Python-tracemalloc-c-PyTraceMalloc-Fini-L1389"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["_PyTraceMalloc_Fini"]
    statement := "_PyTraceMalloc_Fini satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/tracemalloc.c:1389-1393"
    status := .proven
    prop := ``c_Python_tracemalloc_c__PyTraceMalloc_Fini_L1389_spec
    thm := some ``c_Python_tracemalloc_c__PyTraceMalloc_Fini_L1389_thm },
  { id := "c-wp-Python-tracemalloc-c-PyTraceMalloc-GetObjectTraceback-L1572"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["_PyTraceMalloc_GetObjectTraceback"]
    statement := "_PyTraceMalloc_GetObjectTraceback satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/tracemalloc.c:1572-1579"
    status := .proven
    prop := ``c_Python_tracemalloc_c__PyTraceMalloc_GetObjectTraceback_L1572_spec
    thm := some ``c_Python_tracemalloc_c__PyTraceMalloc_GetObjectTraceback_L1572_thm },
  { id := "c-wp-Python-tracemalloc-c-PyTraceMalloc-GetTracebackLimit-L1581"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["_PyTraceMalloc_GetTracebackLimit"]
    statement := "_PyTraceMalloc_GetTracebackLimit satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/tracemalloc.c:1581-1584"
    status := .proven
    prop := ``c_Python_tracemalloc_c__PyTraceMalloc_GetTracebackLimit_L1581_spec
    thm := some ``c_Python_tracemalloc_c__PyTraceMalloc_GetTracebackLimit_L1581_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-pow-impl-L2291"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_pow_impl"]
    statement := "builtin_pow_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/bltinmodule.c:2291-2296"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_pow_impl_L2291_spec
    thm := some ``c_Python_bltinmodule_c_builtin_pow_impl_L2291_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-repr-L2674"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_repr"]
    statement := "builtin_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/bltinmodule.c:2674-2678"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_repr_L2674_spec
    thm := some ``c_Python_bltinmodule_c_builtin_repr_L2674_thm },
  { id := "c-wp-Python-bltinmodule-c-cs-from-double-L2832"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["cs_from_double"]
    statement := "cs_from_double satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/bltinmodule.c:2832-2835"
    status := .proven
    prop := ``c_Python_bltinmodule_c_cs_from_double_L2832_spec
    thm := some ``c_Python_bltinmodule_c_cs_from_double_L2832_thm },
  { id := "c-wp-Python-bltinmodule-c-cs-to-double-L2851"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["cs_to_double"]
    statement := "cs_to_double satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/bltinmodule.c:2851-2860"
    status := .proven
    prop := ``c_Python_bltinmodule_c_cs_to_double_L2851_spec
    thm := some ``c_Python_bltinmodule_c_cs_to_double_L2851_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-isinstance-impl-L3130"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_isinstance_impl"]
    statement := "builtin_isinstance_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/bltinmodule.c:3130-3140"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_isinstance_impl_L3130_spec
    thm := some ``c_Python_bltinmodule_c_builtin_isinstance_impl_L3130_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-issubclass-impl-L3158"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_issubclass_impl"]
    statement := "builtin_issubclass_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/bltinmodule.c:3158-3168"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_issubclass_impl_L3158_spec
    thm := some ``c_Python_bltinmodule_c_builtin_issubclass_impl_L3158_thm },
  { id := "c-wp-Python-bltinmodule-c-zip-reduce-L3358"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["zip_reduce"]
    statement := "zip_reduce satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/bltinmodule.c:3358-3366"
    status := .proven
    prop := ``c_Python_bltinmodule_c_zip_reduce_L3358_spec
    thm := some ``c_Python_bltinmodule_c_zip_reduce_L3358_thm },
  { id := "c-wp-Python-bltinmodule-c-zip-setstate-L3369"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["zip_setstate"]
    statement := "zip_setstate satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/bltinmodule.c:3369-3378"
    status := .proven
    prop := ``c_Python_bltinmodule_c_zip_setstate_L3369_spec
    thm := some ``c_Python_bltinmodule_c_zip_setstate_L3369_thm },
  { id := "c-wp-Python-tracemalloc-c-hashtable-hash-filename-L135"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["hashtable_hash_filename"]
    statement := "hashtable_hash_filename satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/tracemalloc.c:135-139"
    status := .proven
    prop := ``c_Python_tracemalloc_c_hashtable_hash_filename_L135_spec
    thm := some ``c_Python_tracemalloc_c_hashtable_hash_filename_L135_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-get-state-L75"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_get_state"]
    statement := "pyexpat_get_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:75-80"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_get_state_L75_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_get_state_L75_thm },
  { id := "c-wp-Modules-pyexpat-c-set-xml-error-attr-location-L160"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["set_xml_error_attr_location"]
    statement := "set_xml_error_attr_location satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:160-167"
    status := .proven
    prop := ``c_Modules_pyexpat_c_set_xml_error_attr_location_L160_spec
    thm := some ``c_Modules_pyexpat_c_set_xml_error_attr_location_L160_thm },
  { id := "c-wp-Modules-pyexpat-c-conv-string-to-unicode-L247"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["conv_string_to_unicode"]
    statement := "conv_string_to_unicode satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/pyexpat.c:247-256"
    status := .proven
    prop := ``c_Modules_pyexpat_c_conv_string_to_unicode_L247_spec
    thm := some ``c_Modules_pyexpat_c_conv_string_to_unicode_L247_thm }
]

end PyLean.CWP.CWave9c
