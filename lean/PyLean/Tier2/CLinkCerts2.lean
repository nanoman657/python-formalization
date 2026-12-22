import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.Tier2.CLoopScale
import PyLean.CWP.CWave10c
import PyLean.CWP.CWave10d
import PyLean.CWP.CWave10e
import PyLean.CWP.CWave11a
import PyLean.CWP.CWave11b
import PyLean.CWP.CWave11c
import PyLean.CWP.CWave11d
import PyLean.CWP.CWave13a
import PyLean.CWP.CWave14a
import PyLean.CWP.CWave14c
import PyLean.CWP.CWave14d
import PyLean.CWP.CWave16a
import PyLean.CWP.CWave18a
import PyLean.CWP.CWave18b
import PyLean.CWP.CWave19a
import PyLean.CWP.CWave1b
import PyLean.CWP.CWave20a
import PyLean.CWP.CWave20c
import PyLean.CWP.CWave20e
import PyLean.CWP.CWave20f
import PyLean.CWP.CWave21e
import PyLean.CWP.CWave22b
import PyLean.CWP.CWave23a
import PyLean.CWP.CWave24g
import PyLean.CWP.CWave25a
import PyLean.CWP.CWave25b
import PyLean.CWP.CWave25f
import PyLean.CWP.CWave26c
import PyLean.CWP.CWave26d
import PyLean.CWP.CWave27d
import PyLean.CWP.CWave28a
import PyLean.CWP.CWave28d
import PyLean.CWP.CWave4d
import PyLean.CWP.CWave5e
import PyLean.CWP.CWave6d
import PyLean.CWP.CWave9a

/-!
PyLean.Tier2.CLinkCerts2 — Verified Cross-File `CWave` Caller-Callee `EnvLink` Pairs (Shard 2).
Certifies 77 pairs across 36 `CWave` modules via `linkPairValid`.
-/

namespace PyLean.Tier2.CLinkCerts2

open PyLean.Registry PyLean.CWP PyLean.Tier2.CLoopScale

private def pchunk_0 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave10c.c_Python_fileutils_c__Py_wstat_L1354_fn, PyLean.CWP.CWave10d.c_Python_fileutils_c__Py_EncodeLocaleRaw_L896_fn),
  (PyLean.CWP.CWave18b.c_Python_specialize_c_specialize_L363_fn, PyLean.CWP.CWave10d.c_Python_specialize_c_set_counter_L347_fn),
  (PyLean.CWP.CWave20c.c_Python_specialize_c_function_check_args_L1485_fn, PyLean.CWP.CWave10d.c_Python_specialize_c_function_kind_L1472_fn),
  (PyLean.CWP.CWave22b.c_Modules_getpath_c_decode_to_dict_L664_fn, PyLean.CWP.CWave10d.c_Python_fileutils_c_Py_DecodeLocale_L685_fn),
  (PyLean.CWP.CWave25a.c_Python_specialize_c_get_init_for_simple_managed_python_class_L1626_fn, PyLean.CWP.CWave10d.c_Python_specialize_c_function_kind_L1472_fn),
  (PyLean.CWP.CWave25a.c_Python_specialize_c_specialize_py_call_kw_L1797_fn, PyLean.CWP.CWave10d.c_Python_specialize_c_function_kind_L1472_fn),
  (PyLean.CWP.CWave25a.c_Python_specialize_c_unspecialize_L377_fn, PyLean.CWP.CWave10d.c_Python_specialize_c_load_counter_L354_fn),
  (PyLean.CWP.CWave25a.c_Python_specialize_c_unspecialize_L377_fn, PyLean.CWP.CWave10d.c_Python_specialize_c_set_counter_L347_fn),
  (PyLean.CWP.CWave25b.c_Python_specialize_c__Py_Specialize_Resume_L2985_fn, PyLean.CWP.CWave10d.c_Python_specialize_c_set_counter_L347_fn),
  (PyLean.CWP.CWave25f.c_Python_fileutils_c__Py_wrealpath_L2143_fn, PyLean.CWP.CWave10d.c_Python_fileutils_c_Py_DecodeLocale_L685_fn),
  (PyLean.CWP.CWave25f.c_Python_fileutils_c__Py_wrealpath_L2143_fn, PyLean.CWP.CWave10d.c_Python_fileutils_c__Py_EncodeLocaleRaw_L896_fn),
  (PyLean.CWP.CWave27d.c_Modules_getpath_c_getpath_abspath_L64_fn, PyLean.CWP.CWave10d.c_Python_fileutils_c__Py_normpath_L2641_fn),
  (PyLean.CWP.CWave27d.c_Modules_getpath_c_getpath_isabs_L121_fn, PyLean.CWP.CWave10d.c_Python_fileutils_c__Py_isabs_L2181_fn),
  (PyLean.CWP.CWave4d.c_Parser_tokenizer_file_tokenizer_c_fdopen_borrow_L416_fn, PyLean.CWP.CWave10d.c_Python_fileutils_c__Py_dup_L2686_fn),
  (PyLean.CWP.CWave18a.c_Python_compile_c__PyCompile_MaybeMangle_L1286_fn, PyLean.CWP.CWave10e.c_Python_symtable_c__Py_MaybeMangle_L3291_fn),
  (PyLean.CWP.CWave24g.c_Python_symtable_c_symtable_new_L390_fn, PyLean.CWP.CWave10e.c_Python_symtable_c__PySymtable_Free_L496_fn),
  (PyLean.CWP.CWave26c.c_Python_compile_c__PyCompile_GetRefType_L911_fn, PyLean.CWP.CWave10e.c_Python_symtable_c__PyST_GetScope_L559_fn),
  (PyLean.CWP.CWave19a.c_Objects_typeobject_c_type_add_common_descriptor_L4684_fn, PyLean.CWP.CWave11a.c_Objects_descrobject_c_PyDescr_NewGetSet_L1003_fn),
  (PyLean.CWP.CWave20c.c_Modules__sqlite_connection_c_decref_callback_context_L1141_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_free_callback_context_L1122_fn),
  (PyLean.CWP.CWave20c.c_Modules__sqlite_connection_c_get_autocommit_L2610_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn),
  (PyLean.CWP.CWave20c.c_Modules__sqlite_connection_c_get_autocommit_L2610_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn),
  (PyLean.CWP.CWave20c.c_Modules__sqlite_connection_c_setlimit_impl_L2467_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn),
  (PyLean.CWP.CWave20c.c_Modules__sqlite_connection_c_setlimit_impl_L2467_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn),
  (PyLean.CWP.CWave20e.c_Objects_descrobject_c_getset_get_L184_fn, PyLean.CWP.CWave11a.c_Objects_descrobject_c_descr_name_L34_fn),
  (PyLean.CWP.CWave20f.c_Objects_descrobject_c_getset_set_L243_fn, PyLean.CWP.CWave11a.c_Objects_descrobject_c_descr_name_L34_fn)
]
private theorem pchunk_0_ok : ∀ p ∈ pchunk_0, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_0, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_1 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave23a.c_Objects_typeobject_c_get_dict_descriptor_L4017_fn, PyLean.CWP.CWave11a.c_Objects_descrobject_c_PyDescr_IsData_L1029_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_authorizer_callback_L1445_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_incref_callback_context_L1132_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_func_callback_L957_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_incref_callback_context_L1132_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_getconfig_impl_L2589_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_getconfig_impl_L2589_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_progress_callback_L1484_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_incref_callback_context_L1132_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_pysqlite_connection_call_L1852_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_pysqlite_connection_call_L1852_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_connection_close_L446_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_pysqlite_connection_set_progress_handler_impl_L1629_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_pysqlite_connection_set_progress_handler_impl_L1629_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_pysqlite_connection_set_trace_callback_impl_L1666_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_pysqlite_connection_set_trace_callback_impl_L1666_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_serialize_impl_L2277_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_serialize_impl_L2277_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_setconfig_impl_L2555_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_setconfig_impl_L2555_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_value_callback_L1299_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_incref_callback_context_L1132_fn),
  (PyLean.CWP.CWave26c.c_Objects_descrobject_c_descr_setcheck_L217_fn, PyLean.CWP.CWave11a.c_Objects_descrobject_c_descr_name_L34_fn),
  (PyLean.CWP.CWave26d.c_Objects_descrobject_c_classmethoddescr_call_L491_fn, PyLean.CWP.CWave11a.c_Objects_descrobject_c_descr_name_L34_fn),
  (PyLean.CWP.CWave26d.c_Objects_descrobject_c_wrapperdescr_call_L536_fn, PyLean.CWP.CWave11a.c_Objects_descrobject_c_descr_name_L34_fn),
  (PyLean.CWP.CWave28a.c_Modules__sqlite_blob_c_check_blob_L68_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn),
  (PyLean.CWP.CWave28a.c_Modules__sqlite_blob_c_check_blob_L68_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn)
]
private theorem pchunk_1_ok : ∀ p ∈ pchunk_1, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_1, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_2 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave5e.c_Modules__sqlite_blob_c_blob_close_impl_L91_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn),
  (PyLean.CWP.CWave5e.c_Modules__sqlite_blob_c_blob_close_impl_L91_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn),
  (PyLean.CWP.CWave6d.c_Modules__sqlite_cursor_c_check_cursor_L480_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn),
  (PyLean.CWP.CWave6d.c_Modules__sqlite_cursor_c_check_cursor_L480_fn, PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn),
  (PyLean.CWP.CWave13a.c_Python_sysmodule_c_sys_call_tracing_impl_L2181_fn, PyLean.CWP.CWave11b.c_Python_ceval_c__PyEval_CallTracing_L2496_fn),
  (PyLean.CWP.CWave13a.c_Python_sysmodule_c_sys_get_coroutine_origin_tracking_depth_impl_L1411_fn, PyLean.CWP.CWave11b.c_Python_ceval_c__PyEval_GetCoroutineOriginTrackingDepth_L2565_fn),
  (PyLean.CWP.CWave13a.c_Python_sysmodule_c_sys_getrecursionlimit_impl_L1615_fn, PyLean.CWP.CWave11b.c_Python_ceval_c_Py_GetRecursionLimit_L12_fn),
  (PyLean.CWP.CWave13a.c_Python_sysmodule_c_sys_set_coroutine_origin_tracking_depth_impl_L1395_fn, PyLean.CWP.CWave11b.c_Python_ceval_c__PyEval_SetCoroutineOriginTrackingDepth_L2552_fn),
  (PyLean.CWP.CWave16a.c_Objects_typeobject_c_type_dict_L2079_fn, PyLean.CWP.CWave11b.c_Objects_descrobject_c_PyDictProxy_New_L1304_fn),
  (PyLean.CWP.CWave1b.c_Objects_dictobject_c_dictview_mapping_L6457_fn, PyLean.CWP.CWave11b.c_Objects_descrobject_c_PyDictProxy_New_L1304_fn),
  (PyLean.CWP.CWave21e.c_Python_ceval_c__Py_ReachedRecursionLimitWithMargin_L34_fn, PyLean.CWP.CWave11b.c_Python_ceval_c__Py_InitializeRecursionLimits_L248_fn),
  (PyLean.CWP.CWave28d.c_Objects_listobject_c__PyList_BinarySlice_L741_fn, PyLean.CWP.CWave11b.c_Python_ceval_c__PyEval_SliceIndex_L2949_fn),
  (PyLean.CWP.CWave9a.c_Modules__sre_sre_c_pattern_groupindex_L1604_fn, PyLean.CWP.CWave11b.c_Objects_descrobject_c_PyDictProxy_New_L1304_fn),
  (PyLean.CWP.CWave11d.c_Modules__interpqueuesmodule_c_module_clear_L1919_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_clear_module_state_L192_fn),
  (PyLean.CWP.CWave11d.c_Modules__interpqueuesmodule_c_module_clear_L1919_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_get_module_state_L168_fn),
  (PyLean.CWP.CWave11d.c_Modules__interpqueuesmodule_c_module_free_L1928_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_clear_module_state_L192_fn),
  (PyLean.CWP.CWave11d.c_Modules__interpqueuesmodule_c_module_free_L1928_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_get_module_state_L168_fn),
  (PyLean.CWP.CWave11d.c_Modules__interpqueuesmodule_c_module_traverse_L1912_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_get_module_state_L168_fn),
  (PyLean.CWP.CWave11d.c_Modules__interpqueuesmodule_c_queue_get_count_L1260_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c__queue_get_count_L726_fn),
  (PyLean.CWP.CWave14a.c_Modules__decimal__decimal_c_PyDec_GetCurrentContext_L1881_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_get_module_state_L168_fn),
  (PyLean.CWP.CWave14c.c_Modules__interpchannelsmodule_c__get_current_module_state_L269_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c__get_current_module_L79_fn),
  (PyLean.CWP.CWave14c.c_Modules__interpchannelsmodule_c__get_current_module_state_L269_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_get_module_state_L168_fn),
  (PyLean.CWP.CWave14c.c_Modules__interpchannelsmodule_c_get_module_from_owned_type_L165_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c__get_current_module_L79_fn),
  (PyLean.CWP.CWave14c.c_Modules__interpchannelsmodule_c_get_module_from_type_L176_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c__get_current_module_L79_fn),
  (PyLean.CWP.CWave14d.c_Modules__interpchannelsmodule_c_channel_release_L1979_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c__get_current_interp_L71_fn)
]
private theorem pchunk_2_ok : ∀ p ∈ pchunk_2, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_2, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_3 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave20a.c_Modules__interpchannelsmodule_c_channelsmod__channel_id_L3485_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_get_module_state_L168_fn),
  (PyLean.CWP.CWave20a.c_Modules__interpchannelsmodule_c_clear_interpreter_L2912_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c__get_current_interp_L71_fn)
]
private theorem pchunk_3_ok : ∀ p ∈ pchunk_3, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_3, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl <;> rfl

def shardPairs : List (CFunc × CFunc) := pchunk_0 ++ (pchunk_1 ++ (pchunk_2 ++ (pchunk_3)))
def shard2_link_count : Nat := shardPairs.length
def shard2_link_spec : Prop := ∀ p ∈ shardPairs, linkPairValid p.1 p.2 = true
theorem shard2_link_thm : shard2_link_spec := by
  intro p h
  simp only [shardPairs, List.mem_append] at h
  rcases h with h0 | h1 | h2 | h3
  · exact pchunk_0_ok p h0
  · exact pchunk_1_ok p h1
  · exact pchunk_2_ok p h2
  · exact pchunk_3_ok p h3

def entries : List Entry := [
  { id := "t2-clink-certs-shard-2"
    pyFile := "CWave10c"
    pyFns := ["linkPairValid_shard_2"]
    statement := "All 77 caller-callee pairs in CLinkCerts2 satisfy linkPairValid (and hence linkPairValid_resolves)"
    source := "lean/PyLean/Tier2/CLinkCerts2.lean"
    status := .proven
    prop := ``shard2_link_spec
    thm := some ``shard2_link_thm }
]

end PyLean.Tier2.CLinkCerts2
