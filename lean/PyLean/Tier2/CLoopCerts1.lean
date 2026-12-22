import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.Tier2.CLoopScale
import PyLean.CWP.CWave23a
import PyLean.CWP.CWave23b
import PyLean.CWP.CWave23c
import PyLean.CWP.CWave23d
import PyLean.CWP.CWave23e
import PyLean.CWP.CWave23f
import PyLean.CWP.CWave23g
import PyLean.CWP.CWave23h
import PyLean.CWP.CWave24a
import PyLean.CWP.CWave24b
import PyLean.CWP.CWave24c
import PyLean.CWP.CWave24d

/-!
PyLean.Tier2.CLoopCerts1 — Certified `LoopParametric` `CWave` Loop Functions (Shard 1).
Covers 138 parameterized loop functions across CWave23a..CWave24d.
-/

namespace PyLean.Tier2.CLoopCerts1

open PyLean.Registry PyLean.CWP PyLean.Tier2.CLoopScale

private def lchunk_0 : List (Nat → CFunc) := [
  PyLean.CWP.CWave23a.c_Objects_typeobject_c_get_subclasses_unlocked_L794_fn,
  PyLean.CWP.CWave23a.c_Objects_typeobject_c_skip_signature_L888_fn,
  PyLean.CWP.CWave23a.c_Objects_typeobject_c_PyType_AddWatcher_L1090_fn,
  PyLean.CWP.CWave23a.c_Objects_typeobject_c_type_is_subtype_base_chain_L2932_fn,
  PyLean.CWP.CWave23a.c_Objects_typeobject_c_is_subtype_with_mro_L2944_fn,
  PyLean.CWP.CWave23a.c_Objects_typeobject_c_mro_check_L3587_fn,
  PyLean.CWP.CWave23a.c_Objects_typeobject_c_get_builtin_base_with_dict_L4005_fn,
  PyLean.CWP.CWave23a.c_Objects_typeobject_c_type_new_visit_slots_L4272_fn,
  PyLean.CWP.CWave23a.c_Objects_typeobject_c_type_new_slots_bases_L4379_fn,
  PyLean.CWP.CWave23b.c_Objects_typeobject_c_type_add_methods_L8732_fn,
  PyLean.CWP.CWave23b.c_Objects_typeobject_c_type_add_members_L8749_fn,
  PyLean.CWP.CWave23b.c_Objects_typeobject_c_type_add_getset_L8773_fn,
  PyLean.CWP.CWave23b.c_Objects_typeobject_c_type_ready_add_subclasses_L9454_fn,
  PyLean.CWP.CWave23b.c_Objects_typeobject_c_add_all_subclasses_L9826_fn,
  PyLean.CWP.CWave23b.c_Objects_typeobject_c_remove_all_subclasses_L9896_fn,
  PyLean.CWP.CWave23b.c_Objects_typeobject_c_has_slotdef_L11933_fn,
  PyLean.CWP.CWave23b.c_Objects_typeobject_c_update_slots_callback_L12172_fn,
  PyLean.CWP.CWave23b.c_Objects_typeobject_c_fixup_slot_dispatchers_L12232_fn,
  PyLean.CWP.CWave23b.c_Objects_typeobject_c_update_all_slots_L12249_fn,
  PyLean.CWP.CWave23b.c_Objects_typeobject_c_update_all_slots_L12277_fn
]
private theorem lchunk_0_ok : ∀ fn ∈ lchunk_0, LoopParametric fn := by
  intro fn h
  simp only [lchunk_0, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_1 : List (Nat → CFunc) := [
  PyLean.CWP.CWave23b.c_Objects_typeobject_c__PyType_GetSlotWrapperNames_L12361_fn,
  PyLean.CWP.CWave23c.c_Objects_typeobject_c_type_new_set_names_L12381_fn,
  PyLean.CWP.CWave23c.c_Objects_typeobject_c_recurse_down_subclasses_L12468_fn,
  PyLean.CWP.CWave23c.c_Objects_typeobject_c_get_base_by_token_recursive_L6036_fn,
  PyLean.CWP.CWave23c.c_Objects_typeobject_c_set_flags_recursive_L6531_fn,
  PyLean.CWP.CWave23c.c_Python_codegen_c_codegen_decorators_L1023_fn,
  PyLean.CWP.CWave23c.c_Python_codegen_c_codegen_apply_decorators_L1036_fn,
  PyLean.CWP.CWave23c.c_Python_codegen_c_codegen_kwonlydefaults_L1050_fn,
  PyLean.CWP.CWave23c.c_Python_codegen_c_codegen_argannotations_L1123_fn,
  PyLean.CWP.CWave23c.c_Python_codegen_c_codegen_type_params_L1292_fn,
  PyLean.CWP.CWave23c.c_Python_codegen_c_assignment_helper_L3531_fn,
  PyLean.CWP.CWave23c.c_Python_codegen_c_codegen_validate_keywords_L4149_fn,
  PyLean.CWP.CWave23c.c_Python_codegen_c_codegen_call_simple_kw_helper_L4358_fn,
  PyLean.CWP.CWave23c.c_Python_codegen_c_restore_inlined_comprehension_locals_L4913_fn,
  PyLean.CWP.CWave23d.c_Python_codegen_c_codegen_pattern_helper_rotate_L5952_fn,
  PyLean.CWP.CWave23d.c_Python_codegen_c_codegen_pattern_unpack_helper_L5983_fn,
  PyLean.CWP.CWave23d.c_Python_codegen_c_pattern_helper_sequence_unpack_L6012_fn,
  PyLean.CWP.CWave23d.c_Python_codegen_c_is_const_tuple_L1846_fn,
  PyLean.CWP.CWave23d.c_Python_codegen_c_unpack_helper_L3503_fn,
  PyLean.CWP.CWave23d.c_Python_codegen_c_validate_kwd_attrs_L6118_fn
]
private theorem lchunk_1_ok : ∀ fn ∈ lchunk_1, LoopParametric fn := by
  intro fn h
  simp only [lchunk_1, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_2 : List (Nat → CFunc) := [
  PyLean.CWP.CWave23d.c_Objects_unicodeobject_c_unicode_fast_translate_L9337_fn,
  PyLean.CWP.CWave23d.c_Objects_unicodeobject_c__PyUnicode_EqualToASCIIString_L11245_fn,
  PyLean.CWP.CWave23d.c_Objects_unicodeobject_c_unicode_istitle_impl_L11886_fn,
  PyLean.CWP.CWave23d.c_Objects_unicodeobject_c_unicode_isspace_impl_L11942_fn,
  PyLean.CWP.CWave23d.c_Objects_unicodeobject_c_unicode_isalpha_impl_L11980_fn,
  PyLean.CWP.CWave23d.c_Objects_unicodeobject_c_unicode_isalnum_impl_L12018_fn,
  PyLean.CWP.CWave23d.c_Objects_unicodeobject_c_unicode_maketrans_from_dict_L13135_fn,
  PyLean.CWP.CWave23d.c_Objects_unicodeobject_c__PyUnicode_InternedSize_Immortal_L231_fn,
  PyLean.CWP.CWave23d.c_Objects_unicodeobject_c_backslashreplace_L763_fn,
  PyLean.CWP.CWave23e.c_Objects_unicodeobject_c__PyUnicode_FromUCS2_L2195_fn,
  PyLean.CWP.CWave23e.c_Objects_unicodeobject_c_unicode_copy_as_widechar_L3243_fn,
  PyLean.CWP.CWave23e.c_Modules__ctypes__ctypes_c_unique_key_L2938_fn,
  PyLean.CWP.CWave23e.c_Modules__ctypes__ctypes_c__build_callargs_L4368_fn,
  PyLean.CWP.CWave23e.c_Modules__ctypes__ctypes_c_Array_init_L4998_fn,
  PyLean.CWP.CWave23f.c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_get_impl_L1534_fn,
  PyLean.CWP.CWave23f.c_Modules__ctypes__ctypes_c_WCharArray_get_value_lock_held_L1598_fn,
  PyLean.CWP.CWave23f.c_Modules__ctypes__ctypes_c_add_getset_L1681_fn,
  PyLean.CWP.CWave23f.c_Modules__ctypes__ctypes_c_copy_pointer_to_list_lock_held_L5810_fn,
  PyLean.CWP.CWave23f.c_Modules__pickle_c_PyMemoTable_Clear_L814_fn,
  PyLean.CWP.CWave23f.c_Modules__pickle_c__Unpickler_ResizeMemoList_L1642_fn
]
private theorem lchunk_2_ok : ∀ fn ∈ lchunk_2, LoopParametric fn := by
  intro fn h
  simp only [lchunk_2, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_3 : List (Nat → CFunc) := [
  PyLean.CWP.CWave23f.c_Modules__pickle_c__Unpickler_MemoCleanup_L1752_fn,
  PyLean.CWP.CWave23f.c_Modules__pickle_c_mangle_dotted_path_L2014_fn,
  PyLean.CWP.CWave23f.c_Modules__pickle_c_check_dotted_path_L2037_fn,
  PyLean.CWP.CWave23f.c_Modules__pickle_c_getattribute_L2054_fn,
  PyLean.CWP.CWave23f.c_Modules__pickle_c_raw_unicode_escape_L2847_fn,
  PyLean.CWP.CWave23f.c_Modules__pickle_c_store_tuple_elements_L3007_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_basicblock_append_instructions_L231_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_basicblock_insert_instruction_L272_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_basicblock_has_eval_break_L360_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_get_max_label_L636_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_translate_jump_labels_to_targets_L649_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_mark_except_handlers_L682_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_make_cfg_traversal_stack_L754_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_remove_redundant_nops_L1122_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_remove_redundant_jumps_L1179_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_basicblock_has_no_lineno_L1213_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_cfg_builder_check_L406_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c__PyCfgBuilder_Free_L454_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c__PyCfgBuilder_CheckSize_L473_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_next_nonempty_block_L502_fn
]
private theorem lchunk_3_ok : ∀ fn ∈ lchunk_3, LoopParametric fn := by
  intro fn h
  simp only [lchunk_3, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_4 : List (Nat → CFunc) := [
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_no_redundant_jumps_L524_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_normalize_jumps_L604_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_check_cfg_L618_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_next_swappable_instruction_L2192_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_remove_redundant_nops_and_jumps_L2644_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_insert_superinstructions_L2703_fn,
  PyLean.CWP.CWave23g.c_Python_flowgraph_c_kill_local_L2822_fn,
  PyLean.CWP.CWave23h.c_Python_flowgraph_c_fast_scan_many_locals_L3248_fn,
  PyLean.CWP.CWave23h.c_Python_flowgraph_c_mark_warm_L3446_fn,
  PyLean.CWP.CWave23h.c_Python_flowgraph_c_convert_pseudo_conditional_jumps_L3608_fn,
  PyLean.CWP.CWave23h.c_Python_flowgraph_c_convert_pseudo_ops_L3643_fn,
  PyLean.CWP.CWave23h.c_Python_flowgraph_c_duplicate_exits_without_lineno_L3686_fn,
  PyLean.CWP.CWave23h.c_Python_flowgraph_c_build_cellfixedoffsets_L3841_fn,
  PyLean.CWP.CWave23h.c_Python_flowgraph_c_fix_cell_offsets_L3948_fn,
  PyLean.CWP.CWave23h.c_Python_flowgraph_c__PyCfg_ToInstructionSequence_L4092_fn,
  PyLean.CWP.CWave23h.c_Python_flowgraph_c_inline_small_or_no_lineno_blocks_L1265_fn,
  PyLean.CWP.CWave23h.c_Python_flowgraph_c_get_const_loading_instrs_L1394_fn,
  PyLean.CWP.CWave23h.c_Python_flowgraph_c_nop_out_L1419_fn,
  PyLean.CWP.CWave23h.c_Python_flowgraph_c_const_folding_check_complexity_L1774_fn,
  PyLean.CWP.CWave24a.c_Python_import_c_is_builtin_L2478_fn
]
private theorem lchunk_4_ok : ∀ fn ∈ lchunk_4, LoopParametric fn := by
  intro fn h
  simp only [lchunk_4, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_5 : List (Nat → CFunc) := [
  PyLean.CWP.CWave24a.c_Python_import_c_lookup_inittab_entry_L2494_fn,
  PyLean.CWP.CWave24a.c_Python_import_c_init_builtin_modules_table_L2704_fn,
  PyLean.CWP.CWave24a.c_Python_import_c_update_code_filenames_L2939_fn,
  PyLean.CWP.CWave24a.c_Python_import_c_resolve_module_alias_L2982_fn,
  PyLean.CWP.CWave24a.c_Modules__interpchannelsmodule_c__channelend_find_L888_fn,
  PyLean.CWP.CWave24a.c_Modules__interpchannelsmodule_c__channelends_release_all_L1057_fn,
  PyLean.CWP.CWave24b.c_Modules__interpchannelsmodule_c__channelref_find_L1344_fn,
  PyLean.CWP.CWave24b.c_Modules__interpchannelsmodule_c__channels_clear_interpreter_L1664_fn,
  PyLean.CWP.CWave24b.c_Modules__interpchannelsmodule_c__waiting_finish_releasing_L519_fn,
  PyLean.CWP.CWave24b.c_Modules__interpchannelsmodule_c__channelitem_free_all_L619_fn,
  PyLean.CWP.CWave24b.c_Modules__interpchannelsmodule_c__channelend_free_all_L878_fn,
  PyLean.CWP.CWave24c.c_Modules__decimal__decimal_c_flags_as_exception_L419_fn,
  PyLean.CWP.CWave24c.c_Modules__decimal__decimal_c_exception_as_flag_L432_fn,
  PyLean.CWP.CWave24c.c_Modules__decimal__decimal_c_list_as_flags_L504_fn,
  PyLean.CWP.CWave24c.c_Modules__decimal__decimal_c_getround_L642_fn,
  PyLean.CWP.CWave24c.c_Modules__decimal__decimal_c_signaldict_repr_L763_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_notify_code_watchers_L41_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_PyCode_AddWatcher_L66_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_should_intern_string_L117_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_intern_strings_L182_fn
]
private theorem lchunk_5_ok : ∀ fn ∈ lchunk_5, LoopParametric fn := by
  intro fn h
  simp only [lchunk_5, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_6 : List (Nat → CFunc) := [
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_validate_and_copy_tuple_L310_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_get_localsplus_names_L424_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_scan_varint_L598_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_code_extra_grow_gil_L1551_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_code_returns_only_none_L2127_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_clear_executors_L2180_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_deopt_code_L2202_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_clear_containers_L3224_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_copy_code_L3361_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_get_pow2_greater_L3371_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_get_code_with_unused_tlbc_L3499_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_free_unused_bytecode_L3522_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_remove_column_info_L646_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c__PyCode_CheckLineNumber_L1079_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_previous_code_delta_L1115_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_read_varint_L1136_fn,
  PyLean.CWP.CWave24d.c_Objects_codeobject_c_lineiter_next_L1329_fn,
  PyLean.CWP.CWave24d.c_Modules__elementtree_c_dealloc_extra_L290_fn
]
private theorem lchunk_6_ok : ∀ fn ∈ lchunk_6, LoopParametric fn := by
  intro fn h
  simp only [lchunk_6, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

def shardLoops : List (Nat → CFunc) := lchunk_0 ++ (lchunk_1 ++ (lchunk_2 ++ (lchunk_3 ++ (lchunk_4 ++ (lchunk_5 ++ (lchunk_6))))))
def shard1_loop_count : Nat := shardLoops.length
def shard1_loop_spec : Prop := ∀ fn ∈ shardLoops, LoopParametric fn
theorem shard1_loop_thm : shard1_loop_spec := by
  intro fn h
  simp only [shardLoops, List.mem_append] at h
  rcases h with h0 | h1 | h2 | h3 | h4 | h5 | h6
  · exact lchunk_0_ok fn h0
  · exact lchunk_1_ok fn h1
  · exact lchunk_2_ok fn h2
  · exact lchunk_3_ok fn h3
  · exact lchunk_4_ok fn h4
  · exact lchunk_5_ok fn h5
  · exact lchunk_6_ok fn h6

def entries : List Entry := [
  { id := "t2-cloop-certs-shard-1"
    pyFile := "CWave23a"
    pyFns := ["LoopParametric_shard_1"]
    statement := "All 138 parameterized CWave loop functions in CWave23a..CWave24d are LoopParametric (ready for runCFunc_substFuel_refines)"
    source := "lean/PyLean/Tier2/CLoopCerts1.lean"
    status := .proven
    prop := ``shard1_loop_spec
    thm := some ``shard1_loop_thm }
]

end PyLean.Tier2.CLoopCerts1
