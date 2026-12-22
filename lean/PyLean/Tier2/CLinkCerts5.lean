import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.Tier2.CLoopScale
import PyLean.CWP.CWave10a
import PyLean.CWP.CWave10b
import PyLean.CWP.CWave10c
import PyLean.CWP.CWave10d
import PyLean.CWP.CWave11a
import PyLean.CWP.CWave11b
import PyLean.CWP.CWave11c
import PyLean.CWP.CWave12a
import PyLean.CWP.CWave12e
import PyLean.CWP.CWave12f
import PyLean.CWP.CWave13b
import PyLean.CWP.CWave19f
import PyLean.CWP.CWave1a
import PyLean.CWP.CWave20a
import PyLean.CWP.CWave20c
import PyLean.CWP.CWave20d
import PyLean.CWP.CWave20e
import PyLean.CWP.CWave21b
import PyLean.CWP.CWave21c
import PyLean.CWP.CWave21e
import PyLean.CWP.CWave21f
import PyLean.CWP.CWave22d
import PyLean.CWP.CWave23a
import PyLean.CWP.CWave23b
import PyLean.CWP.CWave24d
import PyLean.CWP.CWave24e
import PyLean.CWP.CWave24g
import PyLean.CWP.CWave25d
import PyLean.CWP.CWave26c
import PyLean.CWP.CWave26f
import PyLean.CWP.CWave26g
import PyLean.CWP.CWave27a
import PyLean.CWP.CWave27c
import PyLean.CWP.CWave3b
import PyLean.CWP.CWave6a
import PyLean.CWP.CWave8a

/-!
PyLean.Tier2.CLinkCerts5 — Verified Cross-File `CWave` Caller-Callee `EnvLink` Pairs (Shard 5).
Certifies 69 pairs across 36 `CWave` modules via `linkPairValid`.
-/

namespace PyLean.Tier2.CLinkCerts5

open PyLean.Registry PyLean.CWP PyLean.Tier2.CLoopScale

private def pchunk_0 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetNone_L285_fn, PyLean.CWP.CWave12e.c_Python_errors_c__PyErr_SetNone_L278_fn),
  (PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_ChainExceptions1Tstate_L717_fn, PyLean.CWP.CWave12e.c_Python_errors_c__PyErr_SetRaisedException_L25_fn),
  (PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetLocaleString_L311_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetObject_L244_fn),
  (PyLean.CWP.CWave13b.c_Python_sysmodule_c_sys_exit_impl_L916_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetObject_L244_fn),
  (PyLean.CWP.CWave19f.c_Python_import_c_get_importtime_name_L299_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetRaisedException_L109_fn),
  (PyLean.CWP.CWave1a.c_Objects_dictobject_c_dict_unhashable_type_L2442_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetRaisedException_L109_fn),
  (PyLean.CWP.CWave20a.c_Python_crossinterp_c__release_xid_data_L1204_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetRaisedException_L109_fn),
  (PyLean.CWP.CWave20c.c_Modules__elementtree_c_element_get_tail_L595_fn, PyLean.CWP.CWave12e.c_Modules__elementtree_c_list_join_L196_fn),
  (PyLean.CWP.CWave20c.c_Modules__elementtree_c_element_get_text_L574_fn, PyLean.CWP.CWave12e.c_Modules__elementtree_c_list_join_L196_fn),
  (PyLean.CWP.CWave20d.c_Modules__interpqueuesmodule_c_handle_queue_error_L360_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetObject_L244_fn),
  (PyLean.CWP.CWave20e.c_Python_instrumentation_c__PyMonitoring_FireStopIterationEvent_L2943_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetObject_L244_fn),
  (PyLean.CWP.CWave20e.c_Python_instrumentation_c_call_instrumentation_vector_protected_L1299_fn, PyLean.CWP.CWave12e.c_Python_errors_c__PyErr_SetRaisedException_L25_fn),
  (PyLean.CWP.CWave20e.c_Python_instrumentation_c_exception_event_teardown_L2847_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetRaisedException_L109_fn),
  (PyLean.CWP.CWave21b.c_Python_hamt_c_hamt_tp_subscript_L2703_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetObject_L244_fn),
  (PyLean.CWP.CWave21c.c_Python_ceval_gil_c__PyEval_RaiseAsyncExc_L1439_fn, PyLean.CWP.CWave12e.c_Python_errors_c__PyErr_SetNone_L278_fn),
  (PyLean.CWP.CWave21e.c_Modules_pyexpat_c_invalid_expat_handler_rv_L531_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetRaisedException_L109_fn),
  (PyLean.CWP.CWave21e.c_Python_ceval_c__PyEval_GetBuiltin_L2651_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetObject_L244_fn),
  (PyLean.CWP.CWave21e.c_Python_context_c__contextvars_ContextVar_get_impl_L1100_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetObject_L244_fn),
  (PyLean.CWP.CWave21f.c_Python_gc_c_PyGC_Collect_L1794_fn, PyLean.CWP.CWave12e.c_Python_errors_c__PyErr_SetRaisedException_L25_fn),
  (PyLean.CWP.CWave22d.c_Python__warnings_c__PyErr_WarnUnawaitedAgenMethod_L1580_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetRaisedException_L109_fn),
  (PyLean.CWP.CWave23a.c_Objects_typeobject_c_type_abstractmethods_L1733_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetObject_L244_fn),
  (PyLean.CWP.CWave23a.c_Objects_typeobject_c_type_set_abstractmethods_L1752_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetObject_L244_fn),
  (PyLean.CWP.CWave23b.c_Objects_typeobject_c_slot_tp_finalize_L11317_fn, PyLean.CWP.CWave12e.c_Python_errors_c__PyErr_SetRaisedException_L25_fn),
  (PyLean.CWP.CWave24d.c_Modules__elementtree_c_create_new_element_L329_fn, PyLean.CWP.CWave12e.c_Modules__elementtree_c_is_empty_dict_L213_fn),
  (PyLean.CWP.CWave24e.c_Modules__elementtree_c__elementtree_Element_clear_impl_L743_fn, PyLean.CWP.CWave12e.c_Modules__elementtree_c_clear_extra_L310_fn)
]
private theorem pchunk_0_ok : ∀ p ∈ pchunk_0, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_0, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_1 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave24e.c_Modules__elementtree_c__elementtree_XMLParser_close_impl_L3970_fn, PyLean.CWP.CWave12e.c_Modules__elementtree_c__check_xmlparser_L3906_fn),
  (PyLean.CWP.CWave24e.c_Modules__elementtree_c__elementtree_XMLParser_feed_impl_L4041_fn, PyLean.CWP.CWave12e.c_Modules__elementtree_c__check_xmlparser_L3906_fn),
  (PyLean.CWP.CWave24e.c_Modules__elementtree_c__elementtree_XMLParser_flush_impl_L4004_fn, PyLean.CWP.CWave12e.c_Modules__elementtree_c__check_xmlparser_L3906_fn),
  (PyLean.CWP.CWave24e.c_Python_crossinterp_c_apply_isolated_main_L208_fn, PyLean.CWP.CWave12e.c_Python_errors_c__PyErr_SetRaisedException_L25_fn),
  (PyLean.CWP.CWave24e.c_Python_crossinterp_c_restore_main_L228_fn, PyLean.CWP.CWave12e.c_Python_errors_c__PyErr_SetRaisedException_L25_fn),
  (PyLean.CWP.CWave24e.c_Python_crossinterp_c_sync_module_capture_exc_L93_fn, PyLean.CWP.CWave12e.c_Python_errors_c__PyErr_SetRaisedException_L25_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_pysqlite_connection_exit_impl_L2413_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetRaisedException_L109_fn),
  (PyLean.CWP.CWave25d.c_Python_sysmodule_c_PySys_GetObject_L149_fn, PyLean.CWP.CWave12e.c_Python_errors_c__PyErr_SetRaisedException_L25_fn),
  (PyLean.CWP.CWave25d.c_Python_sysmodule_c_sys_format_L4687_fn, PyLean.CWP.CWave12e.c_Python_errors_c__PyErr_SetRaisedException_L25_fn),
  (PyLean.CWP.CWave26c.c_Python_errors_c__PyErr_ChainExceptions_L680_fn, PyLean.CWP.CWave12e.c_Python_errors_c__PyErr_SetRaisedException_L25_fn),
  (PyLean.CWP.CWave26c.c_Python_errors_c__PyErr_FormatNote_L1271_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetRaisedException_L109_fn),
  (PyLean.CWP.CWave26c.c_Python_errors_c__PyErr_FormatVFromCause_L764_fn, PyLean.CWP.CWave12e.c_Python_errors_c__PyErr_SetRaisedException_L25_fn),
  (PyLean.CWP.CWave26c.c_Python_errors_c__PyErr_RaiseSyntaxError_L1956_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetObject_L244_fn),
  (PyLean.CWP.CWave26f.c_Modules__interpretersmodule_c_wrap_notshareable_L534_fn, PyLean.CWP.CWave12e.c_Python_errors_c__PyErr_SetRaisedException_L25_fn),
  (PyLean.CWP.CWave26f.c_Modules__io_bufferedio_c__forward_call_L2337_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetObject_L244_fn),
  (PyLean.CWP.CWave26g.c_Python_pythonrun_c_flush_io_L1368_fn, PyLean.CWP.CWave12e.c_Python_errors_c__PyErr_SetRaisedException_L25_fn),
  (PyLean.CWP.CWave27a.c_Objects_object_c_PyObject_Dump_L722_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetRaisedException_L109_fn),
  (PyLean.CWP.CWave27c.c_Python_context_c_context_tp_subscript_L643_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetObject_L244_fn),
  (PyLean.CWP.CWave27c.c_Python_traceback_c_PyTraceBack_Here_L322_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetRaisedException_L109_fn),
  (PyLean.CWP.CWave3b.c_Python_frame_c__PyFrame_MakeAndSetFrameObject_L21_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetRaisedException_L109_fn),
  (PyLean.CWP.CWave6a.c_Modules__io_fileio_c_fileio_dealloc_warn_L103_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetRaisedException_L109_fn),
  (PyLean.CWP.CWave8a.c_Modules__io_bufferedio_c__buffered_check_blocking_error_L770_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetRaisedException_L109_fn),
  (PyLean.CWP.CWave8a.c_Modules__io_bufferedio_c__set_BlockingIOError_L756_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetObject_L244_fn),
  (PyLean.CWP.CWave10a.c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_get_impl_L3408_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave10a.c_Modules__io_textio_c__io_TextIOWrapper_errors_get_impl_L3394_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn)
]
private theorem pchunk_1_ok : ∀ p ∈ pchunk_1, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_1, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_2 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave10a.c_Modules__io_textio_c__io_TextIOWrapper_readline_impl_L2456_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave10a.c_Modules__io_textio_c_convert_optional_bool_L1341_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave10a.c_Objects_abstract_c_PyNumber_ToBase_L1662_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave10b.c_Modules__io_textio_c_buffer_access_safe_L740_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave10c.c_Python_optimizer_c__PyDumpExecutors_L2269_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave10d.c_Python_specialize_c_seq_int_multiply_L2147_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_sqlite3_int64_converter_L126_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave11a.c_Modules__sqlite_connection_c_sqlite3_int64_converter_L126_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave11a.c_Objects_descrobject_c_PyDescr_NewMember_L985_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave11b.c_Objects_descrobject_c_property_get__name___L1939_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave11b.c_Python_ceval_c__PyEval_SetCoroutineOriginTrackingDepth_L2552_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave11c.c_Python_ceval_c_PyEval_GetFrame_L2619_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave12a.c_Objects_typevarobject_c_nodefault_new_L95_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12a.c_Objects_typevarobject_c_paramspec_new_impl_L1331_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12a.c_Objects_typevarobject_c_paramspecargs_mro_entries_L1044_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12a.c_Objects_typevarobject_c_paramspeckwargs_mro_entries_L1124_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12a.c_Objects_typevarobject_c_typevar_mro_entries_L859_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn)
]
private theorem pchunk_2_ok : ∀ p ∈ pchunk_2, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_2, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

def shardPairs : List (CFunc × CFunc) := pchunk_0 ++ (pchunk_1 ++ (pchunk_2))
def shard5_link_count : Nat := shardPairs.length
def shard5_link_spec : Prop := ∀ p ∈ shardPairs, linkPairValid p.1 p.2 = true
theorem shard5_link_thm : shard5_link_spec := by
  intro p h
  simp only [shardPairs, List.mem_append] at h
  rcases h with h0 | h1 | h2
  · exact pchunk_0_ok p h0
  · exact pchunk_1_ok p h1
  · exact pchunk_2_ok p h2

def entries : List Entry := [
  { id := "t2-clink-certs-shard-5"
    pyFile := "CWave10a"
    pyFns := ["linkPairValid_shard_5"]
    statement := "All 69 caller-callee pairs in CLinkCerts5 satisfy linkPairValid (and hence linkPairValid_resolves)"
    source := "lean/PyLean/Tier2/CLinkCerts5.lean"
    status := .proven
    prop := ``shard5_link_spec
    thm := some ``shard5_link_thm }
]

end PyLean.Tier2.CLinkCerts5
