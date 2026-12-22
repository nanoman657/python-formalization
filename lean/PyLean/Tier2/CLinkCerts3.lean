import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.Tier2.CLoopScale
import PyLean.CWP.CWave11c
import PyLean.CWP.CWave11d
import PyLean.CWP.CWave11e
import PyLean.CWP.CWave12b
import PyLean.CWP.CWave20d
import PyLean.CWP.CWave20e
import PyLean.CWP.CWave21b
import PyLean.CWP.CWave21e
import PyLean.CWP.CWave21f
import PyLean.CWP.CWave22d
import PyLean.CWP.CWave22e
import PyLean.CWP.CWave23c
import PyLean.CWP.CWave24b
import PyLean.CWP.CWave24c
import PyLean.CWP.CWave24d
import PyLean.CWP.CWave24h
import PyLean.CWP.CWave24i
import PyLean.CWP.CWave25a
import PyLean.CWP.CWave25b
import PyLean.CWP.CWave25e
import PyLean.CWP.CWave25f
import PyLean.CWP.CWave25g
import PyLean.CWP.CWave26a
import PyLean.CWP.CWave26b
import PyLean.CWP.CWave26d
import PyLean.CWP.CWave26f
import PyLean.CWP.CWave26g
import PyLean.CWP.CWave27c
import PyLean.CWP.CWave27f
import PyLean.CWP.CWave27g
import PyLean.CWP.CWave28a
import PyLean.CWP.CWave28b
import PyLean.CWP.CWave28c
import PyLean.CWP.CWave5a
import PyLean.CWP.CWave5c
import PyLean.CWP.CWave7e

/-!
PyLean.Tier2.CLinkCerts3 — Verified Cross-File `CWave` Caller-Callee `EnvLink` Pairs (Shard 3).
Certifies 76 pairs across 36 `CWave` modules via `linkPairValid`.
-/

namespace PyLean.Tier2.CLinkCerts3

open PyLean.Registry PyLean.CWP PyLean.Tier2.CLoopScale

private def pchunk_0 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave20d.c_Modules__interpqueuesmodule_c_handle_queue_error_L360_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_get_module_state_L168_fn),
  (PyLean.CWP.CWave20e.c_Modules__interpqueuesmodule_c__interpqueues_destroy_impl_L1562_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_queue_destroy_L1113_fn),
  (PyLean.CWP.CWave20e.c_Modules__interpqueuesmodule_c__interpqueues_get_maxsize_impl_L1742_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_queue_get_maxsize_L1234_fn),
  (PyLean.CWP.CWave20e.c_Modules__interpqueuesmodule_c__queue_is_full_L708_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c__queue_lock_L614_fn),
  (PyLean.CWP.CWave20e.c_Modules__interpqueuesmodule_c__queue_is_full_L708_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c__queue_unlock_L626_fn),
  (PyLean.CWP.CWave20e.c_Modules__interpqueuesmodule_c__queues_remove_L959_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c__queues_remove_ref_L939_fn),
  (PyLean.CWP.CWave20e.c_Modules__interpqueuesmodule_c_get_external_queue_type_L1296_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_ensure_highlevel_module_loaded_L142_fn),
  (PyLean.CWP.CWave20e.c_Modules__interpqueuesmodule_c_get_external_queue_type_L1296_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_get_module_state_L168_fn),
  (PyLean.CWP.CWave21e.c_Python_ceval_c__PyEval_GetBuiltin_L2651_fn, PyLean.CWP.CWave11c.c_Python_ceval_c_PyEval_GetBuiltins_L2643_fn),
  (PyLean.CWP.CWave21f.c_Python_bltinmodule_c_builtin_locals_impl_L2024_fn, PyLean.CWP.CWave11c.c_Python_ceval_c__PyEval_GetFrame_L2612_fn),
  (PyLean.CWP.CWave23c.c_Objects_typeobject_c_type_new_set_module_L4535_fn, PyLean.CWP.CWave11c.c_Python_ceval_c_PyEval_GetGlobals_L2755_fn),
  (PyLean.CWP.CWave24b.c_Modules__interpchannelsmodule_c__get_current_channelend_type_L2759_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_ensure_highlevel_module_loaded_L142_fn),
  (PyLean.CWP.CWave24b.c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_get_module_state_L168_fn),
  (PyLean.CWP.CWave25e.c_Modules__interpqueuesmodule_c__queueobj_from_xid_L1355_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c__get_current_module_L79_fn),
  (PyLean.CWP.CWave25e.c_Modules__interpqueuesmodule_c_queue_create_L1090_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c__queue_clear_L557_fn),
  (PyLean.CWP.CWave25f.c_Modules__interpqueuesmodule_c__interpqueues_get_queue_defaults_impl_L1761_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_queue_get_defaults_L1220_fn),
  (PyLean.CWP.CWave25f.c_Modules__interpqueuesmodule_c_add_QueueError_L300_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_get_module_state_L168_fn),
  (PyLean.CWP.CWave25f.c_Python_bltinmodule_c_builtin_vars_L2778_fn, PyLean.CWP.CWave11c.c_Python_ceval_c__PyEval_GetFrame_L2612_fn),
  (PyLean.CWP.CWave25g.c_Python_bltinmodule_c_builtin_globals_impl_L1356_fn, PyLean.CWP.CWave11c.c_Python_ceval_c_PyEval_GetGlobals_L2755_fn),
  (PyLean.CWP.CWave25g.c_Python_bltinmodule_c_builtin_globals_impl_L1356_fn, PyLean.CWP.CWave11c.c_Python_ceval_c__PyEval_GetFrame_L2612_fn),
  (PyLean.CWP.CWave26f.c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c__get_current_interp_L71_fn),
  (PyLean.CWP.CWave27f.c_Python_legacy_tracing_c_call_profile_func_L31_fn, PyLean.CWP.CWave11c.c_Python_ceval_c_PyEval_GetFrame_L2619_fn),
  (PyLean.CWP.CWave28b.c_Objects_genobject_c_PyCoro_New_L1573_fn, PyLean.CWP.CWave11c.c_Python_ceval_c__PyEval_GetFrame_L2612_fn),
  (PyLean.CWP.CWave5a.c_Modules__bz2module_c_find_module_state_by_def_L37_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c_get_module_state_L168_fn),
  (PyLean.CWP.CWave7e.c_Modules__interpretersmodule_c__interpreters_get_current_impl_L1003_fn, PyLean.CWP.CWave11c.c_Modules__interpqueuesmodule_c__get_current_interp_L71_fn)
]
private theorem pchunk_0_ok : ∀ p ∈ pchunk_0, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_0, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_1 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave12b.c_Objects_typevarobject_c_typealias_module_L1974_fn, PyLean.CWP.CWave11d.c_Objects_funcobject_c_PyFunction_GetModule_L402_fn),
  (PyLean.CWP.CWave20e.c_Modules__interpqueuesmodule_c__interpqueues_get_count_impl_L1804_fn, PyLean.CWP.CWave11d.c_Modules__interpqueuesmodule_c_queue_get_count_L1260_fn),
  (PyLean.CWP.CWave20e.c_Modules__interpqueuesmodule_c__interpqueues_is_full_impl_L1782_fn, PyLean.CWP.CWave11d.c_Modules__interpqueuesmodule_c_queue_is_full_L1247_fn),
  (PyLean.CWP.CWave25e.c_Modules__interpqueuesmodule_c__queueobj_shared_L1384_fn, PyLean.CWP.CWave11d.c_Modules__interpqueuesmodule_c__queueid_xid_new_L1322_fn),
  (PyLean.CWP.CWave26b.c_Objects_funcobject_c_functools_wraps_L1391_fn, PyLean.CWP.CWave11d.c_Objects_funcobject_c_functools_copy_attr_L1378_fn),
  (PyLean.CWP.CWave26d.c_Objects_typevarobject_c_caller_L391_fn, PyLean.CWP.CWave11d.c_Objects_funcobject_c_PyFunction_GetModule_L402_fn),
  (PyLean.CWP.CWave21b.c_Python_hamt_c_hamt_alloc_L2394_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave21b.c_Python_hamt_c_hamt_baseiter_new_L2516_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave21e.c_Modules_unicodedata_c_new_previous_version_L138_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave21f.c_Python_gc_c__Py_RunGC_L2002_fn, PyLean.CWP.CWave11e.c_Python_gc_c_get_gc_state_L105_fn),
  (PyLean.CWP.CWave22d.c_Objects_templateobject_c__PyTemplate_Build_L407_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave22e.c_Modules__functoolsmodule_c__functools_cmp_to_key_impl_L1050_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave22e.c_Modules_gcmodule_c_gc_get_count_impl_L215_fn, PyLean.CWP.CWave11e.c_Python_gc_c_get_gc_state_L105_fn),
  (PyLean.CWP.CWave22e.c_Modules_gcmodule_c_gc_get_threshold_impl_L191_fn, PyLean.CWP.CWave11e.c_Python_gc_c_get_gc_state_L105_fn),
  (PyLean.CWP.CWave24c.c_Modules__decimal__decimal_c_PyDecType_New_L2209_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave24d.c_Modules__elementtree_c_create_new_element_L329_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave24h.c_Python_gc_c_PyObject_GC_Del_L2103_fn, PyLean.CWP.CWave11e.c_Python_gc_c_gc_list_remove_L241_fn),
  (PyLean.CWP.CWave24h.c_Python_gc_c_PyObject_GC_Del_L2103_fn, PyLean.CWP.CWave11e.c_Python_gc_c_get_gc_state_L105_fn),
  (PyLean.CWP.CWave24h.c_Python_gc_c_gc_list_merge_L276_fn, PyLean.CWP.CWave11e.c_Python_gc_c_gc_list_init_L210_fn),
  (PyLean.CWP.CWave24h.c_Python_gc_c_gc_list_merge_L276_fn, PyLean.CWP.CWave11e.c_Python_gc_c_gc_list_is_empty_L219_fn),
  (PyLean.CWP.CWave24h.c_Python_gc_c_visit_reachable_L505_fn, PyLean.CWP.CWave11e.c_Python_gc_c_gc_get_refs_L71_fn),
  (PyLean.CWP.CWave24h.c_Python_gc_c_visit_reachable_L505_fn, PyLean.CWP.CWave11e.c_Python_gc_c_gc_is_collecting_L59_fn),
  (PyLean.CWP.CWave24h.c_Python_gc_c_visit_reachable_L505_fn, PyLean.CWP.CWave11e.c_Python_gc_c_gc_list_append_L226_fn),
  (PyLean.CWP.CWave24h.c_Python_gc_c_visit_reachable_L505_fn, PyLean.CWP.CWave11e.c_Python_gc_c_gc_set_refs_L77_fn),
  (PyLean.CWP.CWave24i.c_Python_gc_c_deduce_unreachable_L1169_fn, PyLean.CWP.CWave11e.c_Python_gc_c_gc_list_init_L210_fn)
]
private theorem pchunk_1_ok : ∀ p ∈ pchunk_1, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_1, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_2 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave25a.c_Objects_setobject_c_PySet_Add_L3098_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_IsTracked_L2132_fn),
  (PyLean.CWP.CWave25b.c_Modules__asynciomodule_c_TaskStepMethWrapper_new_L2163_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave25g.c_Modules__sre_sre_c_pattern_scanner_L2957_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave26a.c_Modules_unicodedata_c_GBI_iternext_L2079_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave26g.c_Modules_sha2module_c_newSHA224object_L116_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave26g.c_Modules_sha2module_c_newSHA256object_L129_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave26g.c_Modules_sha2module_c_newSHA384object_L142_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave26g.c_Modules_sha2module_c_newSHA512object_L156_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave27c.c_Python_context_c_token_new_L1369_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave27c.c_Python_traceback_c_tb_create_raw_L80_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave27g.c_Modules_sha3module_c_newSHA3object_L98_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave28a.c_Modules_blake2module_c_new_Blake2Object_L388_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave28a.c_Python_instruction_sequence_c_inst_seq_create_L211_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave28b.c_Objects_templateobject_c_template_iter_L222_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave28c.c_Modules__functoolsmodule_c_keyobject_call_L986_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave28c.c_Modules_md5module_c_newMD5object_L73_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave28c.c_Modules_sha1module_c_newSHA1object_L71_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave28c.c_Objects_interpolationobject_c_interpolation_new_impl_L63_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave5c.c_Modules_gcmodule_c_gc_collect_impl_L83_fn, PyLean.CWP.CWave11e.c_Python_gc_c__PyGC_Collect_L1812_fn),
  (PyLean.CWP.CWave5c.c_Modules_gcmodule_c_gc_disable_impl_L48_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyGC_Disable_L1777_fn),
  (PyLean.CWP.CWave5c.c_Modules_gcmodule_c_gc_enable_impl_L34_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyGC_Enable_L1768_fn),
  (PyLean.CWP.CWave5c.c_Modules_gcmodule_c_gc_get_debug_impl_L130_fn, PyLean.CWP.CWave11e.c_Python_gc_c_get_gc_state_L105_fn),
  (PyLean.CWP.CWave5c.c_Modules_gcmodule_c_gc_is_finalized_impl_L442_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_IsFinalized_L2141_fn),
  (PyLean.CWP.CWave5c.c_Modules_gcmodule_c_gc_is_tracked_impl_L426_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_IsTracked_L2132_fn),
  (PyLean.CWP.CWave5c.c_Modules_gcmodule_c_gc_isenabled_impl_L62_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyGC_IsEnabled_L1786_fn)
]
private theorem pchunk_2_ok : ∀ p ∈ pchunk_2, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_2, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_3 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave5c.c_Modules_gcmodule_c_gc_set_debug_impl_L115_fn, PyLean.CWP.CWave11e.c_Python_gc_c_get_gc_state_L105_fn)
]
private theorem pchunk_3_ok : ∀ p ∈ pchunk_3, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_3, List.mem_cons, List.not_mem_nil, or_false] at h
  subst h; rfl

def shardPairs : List (CFunc × CFunc) := pchunk_0 ++ (pchunk_1 ++ (pchunk_2 ++ (pchunk_3)))
def shard3_link_count : Nat := shardPairs.length
def shard3_link_spec : Prop := ∀ p ∈ shardPairs, linkPairValid p.1 p.2 = true
theorem shard3_link_thm : shard3_link_spec := by
  intro p h
  simp only [shardPairs, List.mem_append] at h
  rcases h with h0 | h1 | h2 | h3
  · exact pchunk_0_ok p h0
  · exact pchunk_1_ok p h1
  · exact pchunk_2_ok p h2
  · exact pchunk_3_ok p h3

def entries : List Entry := [
  { id := "t2-clink-certs-shard-3"
    pyFile := "CWave11c"
    pyFns := ["linkPairValid_shard_3"]
    statement := "All 76 caller-callee pairs in CLinkCerts3 satisfy linkPairValid (and hence linkPairValid_resolves)"
    source := "lean/PyLean/Tier2/CLinkCerts3.lean"
    status := .proven
    prop := ``shard3_link_spec
    thm := some ``shard3_link_thm }
]

end PyLean.Tier2.CLinkCerts3
