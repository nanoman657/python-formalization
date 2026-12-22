import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.Tier2.CLoopScale
import PyLean.CWP.CWave24e
import PyLean.CWP.CWave24f
import PyLean.CWP.CWave24g
import PyLean.CWP.CWave24h
import PyLean.CWP.CWave24i
import PyLean.CWP.CWave25a
import PyLean.CWP.CWave25b
import PyLean.CWP.CWave25c
import PyLean.CWP.CWave25d
import PyLean.CWP.CWave25e
import PyLean.CWP.CWave25f
import PyLean.CWP.CWave25g

/-!
PyLean.Tier2.CLoopCerts2 — Certified `LoopParametric` `CWave` Loop Functions (Shard 2).
Covers 103 parameterized loop functions across CWave24e..CWave25g.
-/

namespace PyLean.Tier2.CLoopCerts2

open PyLean.Registry PyLean.CWP PyLean.Tier2.CLoopScale

private def lchunk_0 : List (Nat → CFunc) := [
  PyLean.CWP.CWave24e.c_Modules__elementtree_c_expat_parse_large_L3947_fn,
  PyLean.CWP.CWave24e.c_Python_crossinterp_c__fill_sharedns_L2439_fn,
  PyLean.CWP.CWave24e.c_Python_crossinterp_c__apply_sharedns_L2502_fn,
  PyLean.CWP.CWave24e.c_Python_instrumentation_c_call_instrumentation_vector_L1175_fn,
  PyLean.CWP.CWave24e.c_Python_instrumentation_c_initialize_line_tools_L1678_fn,
  PyLean.CWP.CWave24f.c_Python_instrumentation_c_instrument_all_executing_code_objects_L1985_fn,
  PyLean.CWP.CWave24f.c_Python_instrumentation_c_monitors_equals_L204_fn,
  PyLean.CWP.CWave24f.c_Python_instrumentation_c_monitors_are_empty_L253_fn,
  PyLean.CWP.CWave24f.c_Python_instrumentation_c_multiple_tools_L264_fn,
  PyLean.CWP.CWave24f.c_Python_instrumentation_c_get_line_delta_L352_fn,
  PyLean.CWP.CWave24f.c_Python_instrumentation_c_set_version_raw_L1041_fn,
  PyLean.CWP.CWave24f.c_Python_Python_ast_c_add_attributes_L5970_fn,
  PyLean.CWP.CWave24f.c_Python_Python_ast_c_ast2obj_list_L5991_fn,
  PyLean.CWP.CWave24f.c_Python_instrumentation_c_PyMonitoring_EnterScope_L2694_fn,
  PyLean.CWP.CWave24f.c_Python_instrumentation_c_branchesiter_next_L3150_fn,
  PyLean.CWP.CWave24f.c_Python_Python_ast_c_ast_type_replace_update_payload_L5573_fn,
  PyLean.CWP.CWave24f.c_Python_Python_ast_c_make_type_L5943_fn,
  PyLean.CWP.CWave24f.c_Python_symtable_c_has_kwonlydefaults_L1840_fn,
  PyLean.CWP.CWave24f.c_Python_symtable_c_symtable_visit_params_L2863_fn,
  PyLean.CWP.CWave24f.c_Python_symtable_c_symtable_visit_argannotations_L2931_fn
]
private theorem lchunk_0_ok : ∀ fn ∈ lchunk_0, LoopParametric fn := by
  intro fn h
  simp only [lchunk_0, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_1 : List (Nat → CFunc) := [
  PyLean.CWP.CWave24f.c_Modules__sqlite_connection_c_get_isolation_level_L49_fn,
  PyLean.CWP.CWave24g.c_Python_symtable_c_error_at_directive_L579_fn,
  PyLean.CWP.CWave24g.c_Python_symtable_c_is_free_in_any_child_L788_fn,
  PyLean.CWP.CWave24g.c_Python_symtable_c_check_keywords_L1638_fn,
  PyLean.CWP.CWave24g.c_Objects_dictobject_c__PyDict_HasOnlyStringKeys_L1798_fn,
  PyLean.CWP.CWave24g.c_Objects_dictobject_c__PyDict_FromItems_L2342_fn,
  PyLean.CWP.CWave24h.c_Objects_dictobject_c_make_dict_from_instance_attributes_L7298_fn,
  PyLean.CWP.CWave24h.c_Python_gc_c_gc_list_size_L296_fn,
  PyLean.CWP.CWave24h.c_Python_gc_c_gc_list_clear_collecting_L308_fn,
  PyLean.CWP.CWave24h.c_Python_gc_c_append_objects_L320_fn,
  PyLean.CWP.CWave24h.c_Python_gc_c_update_refs_L397_fn,
  PyLean.CWP.CWave24h.c_Python_gc_c__PyGC_VisitFrameStack_L473_fn,
  PyLean.CWP.CWave24h.c_Objects_dictobject_c_frozendict_hash_L8403_fn,
  PyLean.CWP.CWave24h.c_Python_gc_c_subtract_refs_L490_fn,
  PyLean.CWP.CWave24h.c_Python_gc_c_untrack_tuples_L665_fn,
  PyLean.CWP.CWave24h.c_Python_gc_c_move_legacy_finalizers_L691_fn,
  PyLean.CWP.CWave24h.c_Python_gc_c_clear_unreachable_mask_L716_fn,
  PyLean.CWP.CWave24h.c_Python_gc_c_move_legacy_finalizer_reachable_L755_fn,
  PyLean.CWP.CWave24h.c_Python_gc_c_handle_legacy_finalizers_L1019_fn,
  PyLean.CWP.CWave24h.c_Python_gc_c_visit_generation_L2150_fn
]
private theorem lchunk_1_ok : ∀ fn ∈ lchunk_1, LoopParametric fn := by
  intro fn h
  simp only [lchunk_1, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_2 : List (Nat → CFunc) := [
  PyLean.CWP.CWave24i.c_Python_gc_c_finalize_garbage_L1046_fn,
  PyLean.CWP.CWave24i.c_Python_gc_c_delete_garbage_L1083_fn,
  PyLean.CWP.CWave24i.c_Python_gc_c_show_stats_each_generations_L1124_fn,
  PyLean.CWP.CWave24i.c_Python_gc_c_gc_select_generation_L1316_fn,
  PyLean.CWP.CWave24i.c_Python_gc_c_referrersvisit_L1659_fn,
  PyLean.CWP.CWave24i.c_Python_gc_c_gc_referrers_for_L1672_fn,
  PyLean.CWP.CWave25a.c_Objects_setobject_c_set_update_impl_L1328_fn,
  PyLean.CWP.CWave25a.c_Objects_setobject_c__PyFrozenSet_MaybeUntrack_L1412_fn,
  PyLean.CWP.CWave25a.c_Objects_setobject_c_set_union_impl_L1647_fn,
  PyLean.CWP.CWave25a.c_Objects_setobject_c_set_intersection_multi_impl_L1802_fn,
  PyLean.CWP.CWave25a.c_Objects_setobject_c_set_difference_update_impl_L2040_fn,
  PyLean.CWP.CWave25a.c_Objects_setobject_c_set_difference_multi_impl_L2159_fn,
  PyLean.CWP.CWave25a.c_Objects_setobject_c_set_symmetric_difference_update_dict_L2227_fn,
  PyLean.CWP.CWave25b.c_Python_pystate_c_interp_look_up_id_L1392_fn,
  PyLean.CWP.CWave25b.c_Python_pystate_c_zapthreads_L1995_fn,
  PyLean.CWP.CWave25b.c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_fn,
  PyLean.CWP.CWave25b.c_Python_pystate_c_park_detached_threads_L2487_fn,
  PyLean.CWP.CWave25b.c_Python_pystate_c_PyThreadState_SetAsyncExc_L2646_fn,
  PyLean.CWP.CWave25b.c_Python_pystate_c_try_acquire_interp_guard_L3443_fn,
  PyLean.CWP.CWave25b.c_Modules__asynciomodule_c_add_tasks_llist_L3992_fn
]
private theorem lchunk_2_ok : ∀ fn ∈ lchunk_2, LoopParametric fn := by
  intro fn h
  simp only [lchunk_2, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_3 : List (Nat → CFunc) := [
  PyLean.CWP.CWave25b.c_Modules__asynciomodule_c_add_tasks_interp_L4016_fn,
  PyLean.CWP.CWave25c.c_Python_ast_unparse_c_append_ast_comprehensions_L424_fn,
  PyLean.CWP.CWave25c.c_Python_ceval_c_Py_SetRecursionLimit_L19_fn,
  PyLean.CWP.CWave25c.c_Python_ceval_c__Py_BuildString_StackRefSteal_L930_fn,
  PyLean.CWP.CWave25c.c_Python_ceval_c__Py_BuildMap_StackRefSteal_L955_fn,
  PyLean.CWP.CWave25c.c_Python_ceval_c__PyObjectArray_FromStackRefArray_L1066_fn,
  PyLean.CWP.CWave25c.c_Python_ast_unparse_c_build_ftstring_body_L650_fn,
  PyLean.CWP.CWave25d.c_Python_sysmodule_c_list_stdlib_module_names_L3015_fn,
  PyLean.CWP.CWave25d.c_Python_sysmodule_c_make_sys_argv_L4505_fn,
  PyLean.CWP.CWave25d.c_Python_optimizer_c_get_executor_lock_held_L206_fn,
  PyLean.CWP.CWave25d.c_Python_optimizer_c_find_line_number_L2092_fn,
  PyLean.CWP.CWave25d.c_Python_hamt_c_hamt_node_bitmap_new_L491_fn,
  PyLean.CWP.CWave25d.c_Python_hamt_c_hamt_node_bitmap_clone_L535_fn,
  PyLean.CWP.CWave25d.c_Python_hamt_c_hamt_node_bitmap_clone_without_L556_fn,
  PyLean.CWP.CWave25d.c_Python_hamt_c_hamt_node_collision_new_L1216_fn,
  PyLean.CWP.CWave25d.c_Python_optimizer_c_executor_clear_exits_L266_fn,
  PyLean.CWP.CWave25d.c_Python_optimizer_c_count_exits_L1324_fn,
  PyLean.CWP.CWave25d.c_Python_optimizer_c_get_cached_entries_for_side_exit_L1341_fn,
  PyLean.CWP.CWave25d.c_Python_optimizer_c_effective_trace_length_L1623_fn,
  PyLean.CWP.CWave25d.c_Python_optimizer_c_stack_allocate_L1642_fn
]
private theorem lchunk_3_ok : ∀ fn ∈ lchunk_3, LoopParametric fn := by
  intro fn h
  simp only [lchunk_3, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_4 : List (Nat → CFunc) := [
  PyLean.CWP.CWave25d.c_Python_optimizer_c_escape_angles_L2049_fn,
  PyLean.CWP.CWave25d.c_Python_hamt_c_hamt_node_collision_find_index_L1245_fn,
  PyLean.CWP.CWave25e.c_Python_tracemalloc_c_hashtable_compare_traceback_L288_fn,
  PyLean.CWP.CWave25e.c_Python_tracemalloc_c_traceback_hash_L364_fn,
  PyLean.CWP.CWave25e.c_Objects_frameobject_c_add_overwritten_fast_local_L220_fn,
  PyLean.CWP.CWave25e.c_Objects_frameobject_c_framelocalsproxy_length_L674_fn,
  PyLean.CWP.CWave25e.c_Objects_frameobject_c_frame_init_get_vars_L2173_fn,
  PyLean.CWP.CWave25e.c_Objects_frameobject_c__PyFrame_HasHiddenLocals_L2250_fn,
  PyLean.CWP.CWave25e.c_Modules__interpqueuesmodule_c__queuerefs_clear_L807_fn,
  PyLean.CWP.CWave25e.c_Modules__interpqueuesmodule_c__queues_list_all_L1041_fn,
  PyLean.CWP.CWave25e.c_Modules__interpqueuesmodule_c__queues_clear_interpreter_L1065_fn,
  PyLean.CWP.CWave25f.c_Modules__interpqueuesmodule_c__interpqueues_list_all_impl_L1581_fn,
  PyLean.CWP.CWave25f.c_Modules__interpqueuesmodule_c__queueitem_free_all_L470_fn,
  PyLean.CWP.CWave25f.c_Modules__interpqueuesmodule_c__queuerefs_find_L789_fn,
  PyLean.CWP.CWave25f.c_Objects_abstract_c_PyBuffer_GetPointer_L544_fn,
  PyLean.CWP.CWave25f.c_Python_fileutils_c__Py_mbstowcs_L172_fn,
  PyLean.CWP.CWave25f.c_Python_fileutils_c__Py_find_basename_L2504_fn,
  PyLean.CWP.CWave25g.c_Python_bltinmodule_c_map_reduce_L1662_fn,
  PyLean.CWP.CWave25g.c_Python_fileutils_c__Py_closerange_L3065_fn,
  PyLean.CWP.CWave25g.c_Modules__sre_sre_c__sre_template_impl_L1725_fn
]
private theorem lchunk_4_ok : ∀ fn ∈ lchunk_4, LoopParametric fn := by
  intro fn h
  simp only [lchunk_4, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_5 : List (Nat → CFunc) := [
  PyLean.CWP.CWave25g.c_Modules_pyexpat_c_conv_content_model_L661_fn,
  PyLean.CWP.CWave25g.c_Modules_pyexpat_c_init_handler_descrs_L2072_fn,
  PyLean.CWP.CWave25g.c_Modules_pyexpat_c_clear_handlers_L2599_fn
]
private theorem lchunk_5_ok : ∀ fn ∈ lchunk_5, LoopParametric fn := by
  intro fn h
  simp only [lchunk_5, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

def shardLoops : List (Nat → CFunc) := lchunk_0 ++ (lchunk_1 ++ (lchunk_2 ++ (lchunk_3 ++ (lchunk_4 ++ (lchunk_5)))))
def shard2_loop_count : Nat := shardLoops.length
def shard2_loop_spec : Prop := ∀ fn ∈ shardLoops, LoopParametric fn
theorem shard2_loop_thm : shard2_loop_spec := by
  intro fn h
  simp only [shardLoops, List.mem_append] at h
  rcases h with h0 | h1 | h2 | h3 | h4 | h5
  · exact lchunk_0_ok fn h0
  · exact lchunk_1_ok fn h1
  · exact lchunk_2_ok fn h2
  · exact lchunk_3_ok fn h3
  · exact lchunk_4_ok fn h4
  · exact lchunk_5_ok fn h5

def entries : List Entry := [
  { id := "t2-cloop-certs-shard-2"
    pyFile := "CWave24e"
    pyFns := ["LoopParametric_shard_2"]
    statement := "All 103 parameterized CWave loop functions in CWave24e..CWave25g are LoopParametric (ready for runCFunc_substFuel_refines)"
    source := "lean/PyLean/Tier2/CLoopCerts2.lean"
    status := .proven
    prop := ``shard2_loop_spec
    thm := some ``shard2_loop_thm }
]

end PyLean.Tier2.CLoopCerts2
