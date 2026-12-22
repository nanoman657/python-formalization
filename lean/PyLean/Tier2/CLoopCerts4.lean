import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.Tier2.CLoopScale
import PyLean.CWP.CWave27f
import PyLean.CWP.CWave27g
import PyLean.CWP.CWave27h
import PyLean.CWP.CWave28a
import PyLean.CWP.CWave28b
import PyLean.CWP.CWave28c
import PyLean.CWP.CWave28d
import PyLean.CWP.CWave28e

/-!
PyLean.Tier2.CLoopCerts4 — Certified `LoopParametric` `CWave` Loop Functions (Shard 4).
Covers 80 parameterized loop functions across CWave27f..CWave28e.
-/

namespace PyLean.Tier2.CLoopCerts4

open PyLean.Registry PyLean.CWP PyLean.Tier2.CLoopScale

private def lchunk_0 : List (Nat → CFunc) := [
  PyLean.CWP.CWave27f.c_Modules__ctypes__ctypes_test_c_integrate_L684_fn,
  PyLean.CWP.CWave27f.c_Modules__threadmodule_c_clear_shutdown_handles_L202_fn,
  PyLean.CWP.CWave27f.c_Objects_unionobject_c_union_hash_L46_fn,
  PyLean.CWP.CWave27f.c_Objects_unionobject_c_unionbuilder_add_tuple_L232_fn,
  PyLean.CWP.CWave27f.c_Python_jit_unwind_c_elfctx_append_string_L138_fn,
  PyLean.CWP.CWave27f.c_Python_hashtable_c__Py_hashtable_get_entry_generic_L140_fn,
  PyLean.CWP.CWave27f.c_Python_hashtable_c__Py_hashtable_get_entry_ptr_L162_fn,
  PyLean.CWP.CWave27f.c_Python_hashtable_c__Py_hashtable_steal_L182_fn,
  PyLean.CWP.CWave27f.c_Python_hashtable_c__Py_hashtable_foreach_L268_fn,
  PyLean.CWP.CWave27f.c_Python_hashtable_c_hashtable_rehash_L287_fn,
  PyLean.CWP.CWave27f.c_Python_hashtable_c__Py_hashtable_clear_L392_fn,
  PyLean.CWP.CWave27f.c_Objects_stringlib_unicode_format_h__FieldNameIterator_attr_L214_fn,
  PyLean.CWP.CWave27f.c_Objects_stringlib_unicode_format_h__FieldNameIterator_item_L241_fn,
  PyLean.CWP.CWave27f.c_Python_hashtable_c_round_size_L108_fn,
  PyLean.CWP.CWave27f.c_Python_jit_c_address_in_executor_array_L66_fn,
  PyLean.CWP.CWave27f.c_Python_jit_c_address_in_executor_list_L83_fn,
  PyLean.CWP.CWave27f.c_Python_jit_c_get_symbol_slot_L273_fn,
  PyLean.CWP.CWave27f.c_Modules__localemodule_c_is_all_ascii_L195_fn,
  PyLean.CWP.CWave27g.c_Modules__localemodule_c_decode_strings_L717_fn,
  PyLean.CWP.CWave27g.c_Modules__localemodule_c__locale_nl_langinfo_impl_L755_fn
]
private theorem lchunk_0_ok : ∀ fn ∈ lchunk_0, LoopParametric fn := by
  intro fn h
  simp only [lchunk_0, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_1 : List (Nat → CFunc) := [
  PyLean.CWP.CWave27g.c_Modules__remote_debugging_threads_c_detach_threads_L771_fn,
  PyLean.CWP.CWave27g.c_Modules_sha3module_c_sha3_update_L112_fn,
  PyLean.CWP.CWave27g.c_Objects_stringlib_transmogrify_h_countchar_L258_fn,
  PyLean.CWP.CWave27g.c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_single_character_L350_fn,
  PyLean.CWP.CWave27g.c_Objects_stringlib_transmogrify_h_stringlib_replace_delete_substring_L394_fn,
  PyLean.CWP.CWave27g.c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_in_place_L446_fn,
  PyLean.CWP.CWave27g.c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_in_place_L493_fn,
  PyLean.CWP.CWave27g.c_Objects_stringlib_transmogrify_h_stringlib_replace_single_character_L545_fn,
  PyLean.CWP.CWave27g.c_Objects_stringlib_transmogrify_h_stringlib_replace_substring_L609_fn,
  PyLean.CWP.CWave27g.c_Parser_lexer_lexer_c_lookahead_L240_fn,
  PyLean.CWP.CWave27g.c_Parser_lexer_lexer_c_tok_decimal_tail_L371_fn,
  PyLean.CWP.CWave27g.c_Parser_tokenizer_helpers_c__PyTokenizer_ensure_utf8_L577_fn,
  PyLean.CWP.CWave27g.c_Modules__remote_debugging_frame_cache_c_frame_cache_find_L42_fn,
  PyLean.CWP.CWave27g.c_Modules__remote_debugging_frame_cache_c_frame_cache_find_by_tstate_L58_fn,
  PyLean.CWP.CWave27g.c_Modules__remote_debugging_frame_cache_c_frame_cache_alloc_slot_L75_fn,
  PyLean.CWP.CWave27g.c_Modules__remote_debugging_frame_cache_c_find_cached_frame_addr_L188_fn,
  PyLean.CWP.CWave27h.c_Modules__remote_debugging_subprocess_c_pid_array_contains_L83_fn,
  PyLean.CWP.CWave27h.c_Modules__remote_debugging_subprocess_c_enumerate_child_pids_L468_fn,
  PyLean.CWP.CWave28a.c_Modules__zstd_decompressor_c__zstd_set_d_parameters_L84_fn,
  PyLean.CWP.CWave28a.c_Python_ast_preprocess_c_has_starred_L158_fn
]
private theorem lchunk_1_ok : ∀ fn ∈ lchunk_1, LoopParametric fn := by
  intro fn h
  simp only [lchunk_1, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_2 : List (Nat → CFunc) := [
  PyLean.CWP.CWave28a.c_Python_ast_preprocess_c_stmt_seq_remove_item_L428_fn,
  PyLean.CWP.CWave28a.c_Modules__sqlite_blob_c_pysqlite_close_all_blobs_L104_fn,
  PyLean.CWP.CWave28a.c_Modules__sqlite_blob_c_subscript_slice_L442_fn,
  PyLean.CWP.CWave28a.c_Modules__remote_debugging_frames_c_find_frame_in_chunks_L142_fn,
  PyLean.CWP.CWave28a.c_Modules__remote_debugging_frames_c_clear_last_profiled_frames_L452_fn,
  PyLean.CWP.CWave28a.c_Modules__sqlite_module_c_pysqlite_connect_L58_fn,
  PyLean.CWP.CWave28a.c_Modules__sqlite_module_c_add_error_constants_L384_fn,
  PyLean.CWP.CWave28a.c_Modules__sqlite_module_c_pysqlite_error_name_L397_fn,
  PyLean.CWP.CWave28a.c_Modules__sqlite_module_c_add_keyword_tuple_L409_fn,
  PyLean.CWP.CWave28a.c_Python_instruction_sequence_c__PyInstructionSequence_ApplyLabelMap_L87_fn,
  PyLean.CWP.CWave28a.c_Python_instruction_sequence_c__PyInstructionSequence_InsertInstruction_L134_fn,
  PyLean.CWP.CWave28b.c_Objects_templateobject_c_template_strings_concat_L253_fn,
  PyLean.CWP.CWave28b.c_Objects_templateobject_c_template_values_get_L317_fn,
  PyLean.CWP.CWave28b.c_Python_qsbr_c__Py_qsbr_after_fork_L275_fn,
  PyLean.CWP.CWave28b.c_Objects_fileobject_c__Py_UniversalNewlineFgetsWithSize_L231_fn,
  PyLean.CWP.CWave28b.c_Python_qsbr_c_initialize_new_array_L62_fn,
  PyLean.CWP.CWave28c.c_Modules__queuemodule_c_RingBuf_Fini_L73_fn,
  PyLean.CWP.CWave28c.c_Modules_atexitmodule_c__PyAtExit_Fini_L81_fn,
  PyLean.CWP.CWave28c.c_Modules_atexitmodule_c_atexit_unregister_locked_L261_fn,
  PyLean.CWP.CWave28c.c_Modules_md5module_c_update_L168_fn
]
private theorem lchunk_2_ok : ∀ fn ∈ lchunk_2, LoopParametric fn := by
  intro fn h
  simp only [lchunk_2, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_3 : List (Nat → CFunc) := [
  PyLean.CWP.CWave28c.c_Modules_sha1module_c_update_L167_fn,
  PyLean.CWP.CWave28c.c_Python_perf_jit_trampoline_c_perf_map_jit_write_fully_L370_fn,
  PyLean.CWP.CWave28c.c_Modules_gcmodule_c_append_referrents_L274_fn,
  PyLean.CWP.CWave28c.c_Parser_string_parser_c_decode_utf8_L122_fn,
  PyLean.CWP.CWave28d.c_Python_frame_c__PyFrame_ClearLocals_L93_fn,
  PyLean.CWP.CWave28d.c_Modules_rotatingtree_c_RotatingTree_Enum_L111_fn,
  PyLean.CWP.CWave28d.c_Python_lock_c_PyEvent_Wait_L302_fn,
  PyLean.CWP.CWave28d.c_Python_lock_c_PyEvent_WaitTimed_L309_fn,
  PyLean.CWP.CWave28d.c_Modules__ctypes_malloc_closure_c_more_core_L44_fn,
  PyLean.CWP.CWave28d.c_Modules__json_c__encoder_iterate_dict_lock_held_L1772_fn,
  PyLean.CWP.CWave28d.c_Modules__json_c__encoder_iterate_fast_seq_lock_held_L1890_fn,
  PyLean.CWP.CWave28d.c_Modules_rotatingtree_c_RotatingTree_Add_L35_fn,
  PyLean.CWP.CWave28d.c_Objects_listobject_c_merge_force_collapse_L2751_fn,
  PyLean.CWP.CWave28d.c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L20_fn,
  PyLean.CWP.CWave28d.c_Objects_stringlib_find_max_char_h_stringlib_find_max_char_L59_fn,
  PyLean.CWP.CWave28e.c_Python_pystrhex_c__Py_hexlify_simd_L65_fn,
  PyLean.CWP.CWave28e.c_Modules__sqlite_statement_c_lstrip_sql_L148_fn,
  PyLean.CWP.CWave28e.c_Python_parking_lot_c_dequeue_L260_fn,
  PyLean.CWP.CWave28e.c_Python_pystrcmp_c_PyOS_mystrnicmp_L7_fn,
  PyLean.CWP.CWave28e.c_Python_pystrcmp_c_PyOS_mystricmp_L22_fn
]
private theorem lchunk_3_ok : ∀ fn ∈ lchunk_3, LoopParametric fn := by
  intro fn h
  simp only [lchunk_3, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

def shardLoops : List (Nat → CFunc) := lchunk_0 ++ (lchunk_1 ++ (lchunk_2 ++ (lchunk_3)))
def shard4_loop_count : Nat := shardLoops.length
def shard4_loop_spec : Prop := ∀ fn ∈ shardLoops, LoopParametric fn
theorem shard4_loop_thm : shard4_loop_spec := by
  intro fn h
  simp only [shardLoops, List.mem_append] at h
  rcases h with h0 | h1 | h2 | h3
  · exact lchunk_0_ok fn h0
  · exact lchunk_1_ok fn h1
  · exact lchunk_2_ok fn h2
  · exact lchunk_3_ok fn h3

def entries : List Entry := [
  { id := "t2-cloop-certs-shard-4"
    pyFile := "CWave27f"
    pyFns := ["LoopParametric_shard_4"]
    statement := "All 80 parameterized CWave loop functions in CWave27f..CWave28e are LoopParametric (ready for runCFunc_substFuel_refines)"
    source := "lean/PyLean/Tier2/CLoopCerts4.lean"
    status := .proven
    prop := ``shard4_loop_spec
    thm := some ``shard4_loop_thm }
]

end PyLean.Tier2.CLoopCerts4
