import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.Tier2.CLoopScale
import PyLean.CWP.CWave11e
import PyLean.CWP.CWave11f
import PyLean.CWP.CWave12a
import PyLean.CWP.CWave12b
import PyLean.CWP.CWave12c
import PyLean.CWP.CWave12d
import PyLean.CWP.CWave12e
import PyLean.CWP.CWave13b
import PyLean.CWP.CWave18b
import PyLean.CWP.CWave19c
import PyLean.CWP.CWave19d
import PyLean.CWP.CWave19g
import PyLean.CWP.CWave20b
import PyLean.CWP.CWave20c
import PyLean.CWP.CWave20d
import PyLean.CWP.CWave21c
import PyLean.CWP.CWave22b
import PyLean.CWP.CWave22d
import PyLean.CWP.CWave24e
import PyLean.CWP.CWave24h
import PyLean.CWP.CWave25b
import PyLean.CWP.CWave25e
import PyLean.CWP.CWave26b
import PyLean.CWP.CWave26c
import PyLean.CWP.CWave26d
import PyLean.CWP.CWave26e
import PyLean.CWP.CWave26f
import PyLean.CWP.CWave26g
import PyLean.CWP.CWave27f
import PyLean.CWP.CWave28b
import PyLean.CWP.CWave4b
import PyLean.CWP.CWave5b
import PyLean.CWP.CWave5d
import PyLean.CWP.CWave6d
import PyLean.CWP.CWave8b
import PyLean.CWP.CWave8d

/-!
PyLean.Tier2.CLinkCerts4 — Verified Cross-File `CWave` Caller-Callee `EnvLink` Pairs (Shard 4).
Certifies 90 pairs across 36 `CWave` modules via `linkPairValid`.
-/

namespace PyLean.Tier2.CLinkCerts4

open PyLean.Registry PyLean.CWP PyLean.Tier2.CLoopScale

private def pchunk_0 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave5d.c_Modules_gcmodule_c_gc_get_freeze_count_impl_L493_fn, PyLean.CWP.CWave11e.c_Python_gc_c__PyGC_GetFreezeCount_L1760_fn),
  (PyLean.CWP.CWave6d.c_Objects_genericaliasobject_c_ga_iter_L1052_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave8b.c_Objects_moduleobject_c_track_module_L228_fn, PyLean.CWP.CWave11e.c_Python_gc_c_PyObject_GC_Track_L1935_fn),
  (PyLean.CWP.CWave11e.c_Python_gc_c_PyUnstable_Object_GC_NewWithExtraData_L2070_fn, PyLean.CWP.CWave11f.c_Python_gc_c_gc_alloc_L2012_fn),
  (PyLean.CWP.CWave19c.c_Python_optimizer_c_allocate_executor_L1455_fn, PyLean.CWP.CWave11f.c_Python_gc_c__PyObject_GC_NewVar_L2051_fn),
  (PyLean.CWP.CWave24h.c_Python_gc_c__PyObject_GC_New_L2032_fn, PyLean.CWP.CWave11f.c_Python_gc_c_gc_alloc_L2012_fn),
  (PyLean.CWP.CWave25e.c_Objects_frameobject_c__PyFrame_New_NoTrack_L2112_fn, PyLean.CWP.CWave11f.c_Python_gc_c__PyObject_GC_NewVar_L2051_fn),
  (PyLean.CWP.CWave26e.c_Modules_zlibmodule_c_compobject_dealloc_impl_L705_fn, PyLean.CWP.CWave11f.c_Python_gc_c_PyObject_GC_UnTrack_L1954_fn),
  (PyLean.CWP.CWave28b.c_Objects_genobject_c_gen_new_with_qualname_L1165_fn, PyLean.CWP.CWave11f.c_Python_gc_c__PyObject_GC_NewVar_L2051_fn),
  (PyLean.CWP.CWave12b.c_Objects_typevarobject_c_typevartuple_typing_prepare_subst_impl_L1666_fn, PyLean.CWP.CWave12a.c_Objects_typevarobject_c_call_typing_func_object_L336_fn),
  (PyLean.CWP.CWave12b.c_Objects_typevarobject_c_unpack_iter_L1535_fn, PyLean.CWP.CWave12a.c_Objects_typevarobject_c_unpack_L409_fn),
  (PyLean.CWP.CWave22b.c_Objects_unionobject_c__Py_union_from_tuple_L485_fn, PyLean.CWP.CWave12a.c_Objects_typevarobject_c_make_union_L379_fn),
  (PyLean.CWP.CWave22b.c_Objects_unionobject_c_union_nb_or_L398_fn, PyLean.CWP.CWave12a.c_Objects_typevarobject_c_make_union_L379_fn),
  (PyLean.CWP.CWave26d.c_Objects_typevarobject_c__Py_subscript_generic_L2363_fn, PyLean.CWP.CWave12a.c_Objects_typevarobject_c_call_typing_func_object_L336_fn),
  (PyLean.CWP.CWave26d.c_Objects_typevarobject_c_get_type_param_default_L1866_fn, PyLean.CWP.CWave12a.c_Objects_typevarobject_c_paramspec_default_L1254_fn),
  (PyLean.CWP.CWave26d.c_Objects_typevarobject_c_get_type_param_default_L1866_fn, PyLean.CWP.CWave12a.c_Objects_typevarobject_c_typevar_default_L562_fn),
  (PyLean.CWP.CWave27f.c_Objects_unionobject_c__Py_union_type_or_L258_fn, PyLean.CWP.CWave12a.c_Objects_typevarobject_c_make_union_L379_fn),
  (PyLean.CWP.CWave27f.c_Objects_unionobject_c_unionbuilder_add_single_L208_fn, PyLean.CWP.CWave12a.c_Objects_typevarobject_c_type_check_L354_fn),
  (PyLean.CWP.CWave12c.c_Python_pystate_c_PyGILState_GetThisThreadState_L2974_fn, PyLean.CWP.CWave12b.c_Python_pystate_c_gilstate_get_L128_fn),
  (PyLean.CWP.CWave12c.c_Python_pystate_c_PyThreadState_GetDict_L2139_fn, PyLean.CWP.CWave12b.c_Python_pystate_c_current_fast_get_L84_fn),
  (PyLean.CWP.CWave12c.c_Python_pystate_c_PyThreadState_GetUnchecked_L2688_fn, PyLean.CWP.CWave12b.c_Python_pystate_c_current_fast_get_L84_fn),
  (PyLean.CWP.CWave12c.c_Python_pystate_c_PyThreadState_Get_L2695_fn, PyLean.CWP.CWave12b.c_Python_pystate_c_current_fast_get_L84_fn),
  (PyLean.CWP.CWave12c.c_Python_pystate_c__PyThreadState_NewBound_L1711_fn, PyLean.CWP.CWave12b.c_Python_pystate_c_gilstate_get_L128_fn),
  (PyLean.CWP.CWave12c.c_Python_pystate_c__PyThreadState_Swap_L2703_fn, PyLean.CWP.CWave12b.c_Python_pystate_c_current_fast_get_L84_fn),
  (PyLean.CWP.CWave12c.c_Python_pystate_c__Py_GetConfig_L3175_fn, PyLean.CWP.CWave12b.c_Python_pystate_c_current_fast_get_L84_fn)
]
private theorem pchunk_0_ok : ∀ p ∈ pchunk_0, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_0, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_1 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave18b.c_Python_pystate_c__PyThreadState_Bind_L2723_fn, PyLean.CWP.CWave12b.c_Python_pystate_c_gilstate_get_L128_fn),
  (PyLean.CWP.CWave20d.c_Python_pystate_c_PyGILState_Check_L2980_fn, PyLean.CWP.CWave12b.c_Python_pystate_c_current_fast_get_L84_fn),
  (PyLean.CWP.CWave20d.c_Python_pystate_c_PyGILState_Check_L2980_fn, PyLean.CWP.CWave12b.c_Python_pystate_c_gilstate_get_L128_fn),
  (PyLean.CWP.CWave20d.c_Python_pystate_c__PyGILState_SetTstate_L2944_fn, PyLean.CWP.CWave12b.c_Python_pystate_c_gilstate_get_L128_fn),
  (PyLean.CWP.CWave20d.c_Python_pystate_c_unbind_gilstate_tstate_L255_fn, PyLean.CWP.CWave12b.c_Python_pystate_c_gilstate_get_L128_fn),
  (PyLean.CWP.CWave25b.c_Python_pystate_c_PyThreadState_EnsureFromView_L3638_fn, PyLean.CWP.CWave12b.c_Python_pystate_c_current_fast_get_L84_fn),
  (PyLean.CWP.CWave25b.c_Python_pystate_c_bind_gilstate_tstate_L236_fn, PyLean.CWP.CWave12b.c_Python_pystate_c_gilstate_get_L128_fn),
  (PyLean.CWP.CWave25b.c_Python_pystate_c_bind_tstate_L163_fn, PyLean.CWP.CWave12b.c_Python_pystate_c_gilstate_get_L128_fn),
  (PyLean.CWP.CWave25b.c_Python_pystate_c_detach_thread_L2352_fn, PyLean.CWP.CWave12b.c_Python_pystate_c_current_fast_get_L84_fn),
  (PyLean.CWP.CWave26d.c_Objects_typevarobject_c_get_type_param_default_L1866_fn, PyLean.CWP.CWave12b.c_Objects_typevarobject_c_typevartuple_default_L1738_fn),
  (PyLean.CWP.CWave4b.c_Python_intrinsics_c_make_typevar_L198_fn, PyLean.CWP.CWave12b.c_Objects_typevarobject_c__Py_make_typevar_L1845_fn),
  (PyLean.CWP.CWave4b.c_Python_intrinsics_c_make_typevar_with_bound_L242_fn, PyLean.CWP.CWave12b.c_Objects_typevarobject_c__Py_make_typevar_L1845_fn),
  (PyLean.CWP.CWave4b.c_Python_intrinsics_c_make_typevar_with_constraints_L250_fn, PyLean.CWP.CWave12b.c_Objects_typevarobject_c__Py_make_typevar_L1845_fn),
  (PyLean.CWP.CWave13b.c_Python_sysmodule_c_sys__get_cpu_count_config_impl_L2638_fn, PyLean.CWP.CWave12c.c_Python_pystate_c__Py_GetConfig_L3175_fn),
  (PyLean.CWP.CWave13b.c_Python_sysmodule_c_sys_is_remote_debug_enabled_impl_L2460_fn, PyLean.CWP.CWave12c.c_Python_pystate_c__Py_GetConfig_L3175_fn),
  (PyLean.CWP.CWave18b.c_Python_pystate_c__PyThreadState_Bind_L2723_fn, PyLean.CWP.CWave12c.c_Python_pystate_c__PyThreadState_CheckConsistency_L3277_fn),
  (PyLean.CWP.CWave19d.c_Objects_codeobject_c_get_tlbc_lock_held_L3413_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_PyThreadState_Get_L2695_fn),
  (PyLean.CWP.CWave19g.c_Python_import_c_switch_back_from_main_interpreter_L1713_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_PyThreadState_Get_L2695_fn),
  (PyLean.CWP.CWave19g.c_Python_import_c_switch_back_from_main_interpreter_L1713_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_PyThreadState_Swap_L2716_fn),
  (PyLean.CWP.CWave19g.c_Python_import_c_switch_to_main_interpreter_L1693_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_PyThreadState_Swap_L2716_fn),
  (PyLean.CWP.CWave19g.c_Python_import_c_switch_to_main_interpreter_L1693_fn, PyLean.CWP.CWave12c.c_Python_pystate_c__PyThreadState_NewBound_L1711_fn),
  (PyLean.CWP.CWave20b.c_Python_crossinterp_c__enter_session_L2580_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_PyThreadState_Get_L2695_fn),
  (PyLean.CWP.CWave20b.c_Python_crossinterp_c__enter_session_L2580_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_PyThreadState_Swap_L2716_fn),
  (PyLean.CWP.CWave20b.c_Python_crossinterp_c__enter_session_L2580_fn, PyLean.CWP.CWave12c.c_Python_pystate_c__PyThreadState_NewBound_L1711_fn),
  (PyLean.CWP.CWave20d.c_Python_pystate_c_free_threadstate_L1503_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_reset_threadstate_L1473_fn)
]
private theorem pchunk_1_ok : ∀ p ∈ pchunk_1, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_1, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_2 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave21c.c_Python_ceval_gil_c__PyEval_MakePendingCalls_L1034_fn, PyLean.CWP.CWave12c.c_Python_pystate_c__Py_IsMainThread_L3389_fn),
  (PyLean.CWP.CWave21c.c_Python_ceval_gil_c_handle_signals_L828_fn, PyLean.CWP.CWave12c.c_Python_pystate_c__PyThreadState_CheckConsistency_L3277_fn),
  (PyLean.CWP.CWave22d.c_Objects_bytearrayobject_c_bytearray_str_L1211_fn, PyLean.CWP.CWave12c.c_Python_pystate_c__Py_GetConfig_L3175_fn),
  (PyLean.CWP.CWave24e.c_Python_crossinterp_c__exit_session_L2613_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_PyThreadState_Get_L2695_fn),
  (PyLean.CWP.CWave24e.c_Python_crossinterp_c__exit_session_L2613_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_PyThreadState_Swap_L2716_fn),
  (PyLean.CWP.CWave25b.c_Python_pystate_c_PyThreadState_EnsureFromView_L3638_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_PyInterpreterGuard_Close_L3501_fn),
  (PyLean.CWP.CWave25b.c_Python_pystate_c_alloc_threadstate_L1482_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_reset_threadstate_L1473_fn),
  (PyLean.CWP.CWave25e.c_Modules__interpqueuesmodule_c_queue_put_L1127_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_PyThreadState_Get_L2695_fn),
  (PyLean.CWP.CWave26b.c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_fn, PyLean.CWP.CWave12c.c_Python_pystate_c__Py_IsMainThread_L3389_fn),
  (PyLean.CWP.CWave26c.c_Python_ceval_gil_c_Py_MakePendingCalls_L1059_fn, PyLean.CWP.CWave12c.c_Python_pystate_c__PyThreadState_CheckConsistency_L3277_fn),
  (PyLean.CWP.CWave26c.c_Python_ceval_gil_c_Py_MakePendingCalls_L1059_fn, PyLean.CWP.CWave12c.c_Python_pystate_c__Py_IsMainThread_L3389_fn),
  (PyLean.CWP.CWave26c.c_Python_ceval_gil_c_make_pending_calls_L920_fn, PyLean.CWP.CWave12c.c_Python_pystate_c__Py_IsMainThread_L3389_fn),
  (PyLean.CWP.CWave26c.c_Python_compile_c__PyCompile_AstPreprocess_L1544_fn, PyLean.CWP.CWave12c.c_Python_pystate_c__Py_GetConfig_L3175_fn),
  (PyLean.CWP.CWave26e.c_Objects_moduleobject_c_module_get_resolved_dict_item_L1317_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_PyThreadState_Get_L2695_fn),
  (PyLean.CWP.CWave26f.c_Objects_longobject_c_long_vectorcall_L6533_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_PyThreadState_Get_L2695_fn),
  (PyLean.CWP.CWave26g.c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_PyGILState_GetThisThreadState_L2974_fn),
  (PyLean.CWP.CWave27f.c_Modules__threadmodule_c_create_sentinel_wr_L1469_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_PyThreadState_Get_L2695_fn),
  (PyLean.CWP.CWave5b.c_Objects_lazyimportobject_c_lazy_import_resolve_L714_fn, PyLean.CWP.CWave12c.c_Python_pystate_c_PyThreadState_Get_L2695_fn),
  (PyLean.CWP.CWave8d.c_Python_ceval_gil_c_PyEval_ReleaseThread_L613_fn, PyLean.CWP.CWave12c.c_Python_pystate_c__PyThreadState_CheckConsistency_L3277_fn),
  (PyLean.CWP.CWave8d.c_Python_ceval_gil_c_PyEval_ReleaseThread_L613_fn, PyLean.CWP.CWave12c.c_Python_pystate_c__PyThreadState_Detach_L2370_fn),
  (PyLean.CWP.CWave8d.c_Python_ceval_gil_c_PyEval_SaveThread_L643_fn, PyLean.CWP.CWave12c.c_Python_pystate_c__PyThreadState_Detach_L2370_fn),
  (PyLean.CWP.CWave12c.c_Modules__asynciomodule_c__asyncio_Future__source_traceback_get_impl_L1561_fn, PyLean.CWP.CWave12d.c_Modules__asynciomodule_c_future_is_alive_L402_fn),
  (PyLean.CWP.CWave12e.c_Modules__elementtree_c__elementtree_Element___setstate___impl_L1175_fn, PyLean.CWP.CWave12d.c_Modules__elementtree_c_get_elementtree_state_by_cls_L122_fn),
  (PyLean.CWP.CWave12e.c_Modules__elementtree_c__elementtree_Element_iterfind_impl_L1433_fn, PyLean.CWP.CWave12d.c_Modules__elementtree_c_get_elementtree_state_by_cls_L122_fn),
  (PyLean.CWP.CWave12e.c_Modules__elementtree_c__elementtree_Element_itertext_impl_L1511_fn, PyLean.CWP.CWave12d.c_Modules__elementtree_c_get_elementtree_state_by_cls_L122_fn)
]
private theorem pchunk_2_ok : ∀ p ∈ pchunk_2, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_2, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_3 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave12e.c_Modules__elementtree_c__elementtree_Element_makeelement_impl_L1645_fn, PyLean.CWP.CWave12d.c_Modules__elementtree_c_get_elementtree_state_by_cls_L122_fn),
  (PyLean.CWP.CWave12e.c_Modules__elementtree_c_element_tail_setter_L2118_fn, PyLean.CWP.CWave12d.c_Modules__elementtree_c__set_joined_ptr_L64_fn),
  (PyLean.CWP.CWave12e.c_Modules__elementtree_c_element_text_setter_L2109_fn, PyLean.CWP.CWave12d.c_Modules__elementtree_c__set_joined_ptr_L64_fn),
  (PyLean.CWP.CWave20c.c_Modules__elementtree_c__clear_joined_ptr_L75_fn, PyLean.CWP.CWave12d.c_Modules__elementtree_c__set_joined_ptr_L64_fn),
  (PyLean.CWP.CWave24e.c_Modules__elementtree_c__elementtree_Element_clear_impl_L743_fn, PyLean.CWP.CWave12d.c_Modules__elementtree_c__set_joined_ptr_L64_fn),
  (PyLean.CWP.CWave24e.c_Modules__elementtree_c_xmlparser_new_L3681_fn, PyLean.CWP.CWave12d.c_Modules__elementtree_c_get_elementtree_state_L114_fn),
  (PyLean.CWP.CWave25b.c_Modules__asynciomodule_c_FutureObj_repr_L1634_fn, PyLean.CWP.CWave12d.c_Modules__asynciomodule_c_future_ensure_alive_L409_fn),
  (PyLean.CWP.CWave25b.c_Modules__asynciomodule_c__asyncio_Future__exception_get_impl_L1543_fn, PyLean.CWP.CWave12d.c_Modules__asynciomodule_c_future_ensure_alive_L409_fn),
  (PyLean.CWP.CWave25b.c_Modules__asynciomodule_c__asyncio_Future__log_traceback_get_impl_L1412_fn, PyLean.CWP.CWave12d.c_Modules__asynciomodule_c_future_ensure_alive_L409_fn),
  (PyLean.CWP.CWave25b.c_Modules__asynciomodule_c__asyncio_Future_cancel_impl_L1262_fn, PyLean.CWP.CWave12d.c_Modules__asynciomodule_c_future_ensure_alive_L409_fn),
  (PyLean.CWP.CWave25b.c_Modules__asynciomodule_c__asyncio_Future_get_loop_impl_L1323_fn, PyLean.CWP.CWave12d.c_Modules__asynciomodule_c_future_ensure_alive_L409_fn),
  (PyLean.CWP.CWave25b.c_Modules__asynciomodule_c__asyncio_Future_set_exception_impl_L1078_fn, PyLean.CWP.CWave12d.c_Modules__asynciomodule_c_future_ensure_alive_L409_fn),
  (PyLean.CWP.CWave25b.c_Modules__asynciomodule_c__asyncio__unregister_eager_task_impl_L3804_fn, PyLean.CWP.CWave12d.c_Modules__asynciomodule_c_unregister_task_L2214_fn),
  (PyLean.CWP.CWave25b.c_Modules__asynciomodule_c__asyncio__unregister_task_impl_L3776_fn, PyLean.CWP.CWave12d.c_Modules__asynciomodule_c_unregister_task_L2214_fn),
  (PyLean.CWP.CWave12d.c_Modules__asynciomodule_c_future_set_cancelled_error_L742_fn, PyLean.CWP.CWave12e.c_Python_errors_c_PyErr_SetObject_L244_fn)
]
private theorem pchunk_3_ok : ∀ p ∈ pchunk_3, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_3, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

def shardPairs : List (CFunc × CFunc) := pchunk_0 ++ (pchunk_1 ++ (pchunk_2 ++ (pchunk_3)))
def shard4_link_count : Nat := shardPairs.length
def shard4_link_spec : Prop := ∀ p ∈ shardPairs, linkPairValid p.1 p.2 = true
theorem shard4_link_thm : shard4_link_spec := by
  intro p h
  simp only [shardPairs, List.mem_append] at h
  rcases h with h0 | h1 | h2 | h3
  · exact pchunk_0_ok p h0
  · exact pchunk_1_ok p h1
  · exact pchunk_2_ok p h2
  · exact pchunk_3_ok p h3

def entries : List Entry := [
  { id := "t2-clink-certs-shard-4"
    pyFile := "CWave11e"
    pyFns := ["linkPairValid_shard_4"]
    statement := "All 90 caller-callee pairs in CLinkCerts4 satisfy linkPairValid (and hence linkPairValid_resolves)"
    source := "lean/PyLean/Tier2/CLinkCerts4.lean"
    status := .proven
    prop := ``shard4_link_spec
    thm := some ``shard4_link_thm }
]

end PyLean.Tier2.CLinkCerts4
