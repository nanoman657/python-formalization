import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.Tier2.CLoopScale
import PyLean.CWP.CWave26a
import PyLean.CWP.CWave26b
import PyLean.CWP.CWave26c
import PyLean.CWP.CWave26d
import PyLean.CWP.CWave26e
import PyLean.CWP.CWave26f
import PyLean.CWP.CWave26g
import PyLean.CWP.CWave27a
import PyLean.CWP.CWave27b
import PyLean.CWP.CWave27c
import PyLean.CWP.CWave27d
import PyLean.CWP.CWave27e

/-!
PyLean.Tier2.CLoopCerts3 — Certified `LoopParametric` `CWave` Loop Functions (Shard 3).
Covers 98 parameterized loop functions across CWave26a..CWave27e.
-/

namespace PyLean.Tier2.CLoopCerts3

open PyLean.Registry PyLean.CWP PyLean.Tier2.CLoopScale

private def lchunk_0 : List (Nat → CFunc) := [
  PyLean.CWP.CWave26a.c_Modules_hmacmodule_c__hacl_hmac_state_update_L470_fn,
  PyLean.CWP.CWave26a.c_Modules_unicodedata_c_canonical_ordering_sort_insertion_L563_fn,
  PyLean.CWP.CWave26a.c_Modules_unicodedata_c_find_nfc_index_L785_fn,
  PyLean.CWP.CWave26a.c_Modules_unicodedata_c_find_prefix_id_L1173_fn,
  PyLean.CWP.CWave26a.c_Modules_unicodedata_c__dawg_decode_varint_unsigned_L1196_fn,
  PyLean.CWP.CWave26a.c_Modules_unicodedata_c__dawg_match_edge_L1213_fn,
  PyLean.CWP.CWave26a.c_Modules_unicodedata_c__lookup_dawg_packed_L1334_fn,
  PyLean.CWP.CWave26a.c_Modules_unicodedata_c_parse_hex_code_L1547_fn,
  PyLean.CWP.CWave26a.c_Modules_unicodedata_c_unicodedata_block_impl_L2167_fn,
  PyLean.CWP.CWave26a.c_Python_optimizer_symbols_c__Py_uop_sym_new_tuple_L902_fn,
  PyLean.CWP.CWave26b.c_Objects_funcobject_c_notify_func_watchers_L30_fn,
  PyLean.CWP.CWave26b.c_Objects_funcobject_c_PyFunction_AddWatcher_L82_fn,
  PyLean.CWP.CWave26b.c_Python_ceval_gil_c_copy_eval_breaker_bits_L55_fn,
  PyLean.CWP.CWave26b.c_Python_ceval_gil_c__make_pending_calls_L844_fn,
  PyLean.CWP.CWave26c.c_Python_ceval_gil_c__Py_set_eval_breaker_bit_all_L980_fn,
  PyLean.CWP.CWave26c.c_Python_ceval_gil_c__Py_unset_eval_breaker_bit_all_L989_fn,
  PyLean.CWP.CWave26c.c_Python_compile_c__PyCompile_InExceptionHandler_L820_fn,
  PyLean.CWP.CWave26c.c_Python_compile_c_consts_dict_keys_inorder_L1404_fn,
  PyLean.CWP.CWave26c.c_Python_errors_c__PyErr_GetTopmostException_L116_fn,
  PyLean.CWP.CWave26d.c_Objects_typevarobject_c_contains_typevartuple_L427_fn
]
private theorem lchunk_0_ok : ∀ fn ∈ lchunk_0, LoopParametric fn := by
  intro fn h
  simp only [lchunk_0, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_1 : List (Nat → CFunc) := [
  PyLean.CWP.CWave26d.c_Objects_typevarobject_c_unpack_typevartuples_L441_fn,
  PyLean.CWP.CWave26d.c_Objects_typevarobject_c_typealias_check_type_params_L2019_fn,
  PyLean.CWP.CWave26d.c_Python_getargs_c_cleanreturn_L236_fn,
  PyLean.CWP.CWave26d.c_Python_getargs_c_find_keyword_str_L1657_fn,
  PyLean.CWP.CWave26d.c_Python_getargs_c_new_kwtuple_L2128_fn,
  PyLean.CWP.CWave26d.c_Python_getargs_c_find_keyword_L2254_fn,
  PyLean.CWP.CWave26e.c_Python_getargs_c_unpack_stack_L2880_fn,
  PyLean.CWP.CWave26e.c_Modules_zlibmodule_c_zlib_adler32_impl_L1908_fn,
  PyLean.CWP.CWave26e.c_Modules_zlibmodule_c_zlib_crc32_impl_L1988_fn,
  PyLean.CWP.CWave26e.c_Python_getargs_c__PyArg_Fini_L2996_fn,
  PyLean.CWP.CWave26e.c_Objects_moduleobject_c__add_methods_to_object_L295_fn,
  PyLean.CWP.CWave26e.c_Objects_moduleobject_c_PyModule_ExecDef_L771_fn,
  PyLean.CWP.CWave26f.c_Modules__ctypes_cfield_c_U_get_L1142_fn,
  PyLean.CWP.CWave26f.c_Modules__ctypes_cfield_c_s_get_L1201_fn,
  PyLean.CWP.CWave26f.c_Objects_genericaliasobject_c_tuple_index_L150_fn,
  PyLean.CWP.CWave26f.c_Objects_genericaliasobject_c_tuple_extend_L171_fn,
  PyLean.CWP.CWave26g.c_Modules_sha2module_c_update_256_L202_fn,
  PyLean.CWP.CWave26g.c_Modules_sha2module_c_update_512_L221_fn,
  PyLean.CWP.CWave27a.c_Parser_action_helpers_c__PyPegen_seq_insert_in_front_L33_fn,
  PyLean.CWP.CWave27a.c_Parser_action_helpers_c__PyPegen_seq_append_to_end_L54_fn
]
private theorem lchunk_1_ok : ∀ fn ∈ lchunk_1, LoopParametric fn := by
  intro fn h
  simp only [lchunk_1, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_2 : List (Nat → CFunc) := [
  PyLean.CWP.CWave27a.c_Parser_action_helpers_c__get_flattened_seq_size_L74_fn,
  PyLean.CWP.CWave27a.c_Parser_action_helpers_c__PyPegen_seq_flatten_L86_fn,
  PyLean.CWP.CWave27a.c_Parser_action_helpers_c__PyPegen_seq_count_dots_L143_fn,
  PyLean.CWP.CWave27a.c_Objects_object_c_Py_ReprLeave_L3142_fn,
  PyLean.CWP.CWave27a.c_Objects_odictobject_c__odict_resize_L561_fn,
  PyLean.CWP.CWave27a.c_Parser_action_helpers_c__PyPegen_map_names_to_ids_L180_fn,
  PyLean.CWP.CWave27a.c_Parser_action_helpers_c__PyPegen_get_cmpops_L211_fn,
  PyLean.CWP.CWave27a.c_Parser_action_helpers_c__PyPegen_get_exprs_L228_fn,
  PyLean.CWP.CWave27a.c_Parser_action_helpers_c__PyPegen_get_keys_L365_fn,
  PyLean.CWP.CWave27a.c_Parser_action_helpers_c__PyPegen_get_values_L381_fn,
  PyLean.CWP.CWave27a.c_Parser_action_helpers_c__PyPegen_get_pattern_keys_L410_fn,
  PyLean.CWP.CWave27a.c_Parser_action_helpers_c__PyPegen_get_patterns_L426_fn,
  PyLean.CWP.CWave27a.c_Parser_action_helpers_c__seq_number_of_starred_exprs_L794_fn,
  PyLean.CWP.CWave27a.c_Parser_action_helpers_c__PyPegen_seq_extract_starred_exprs_L808_fn,
  PyLean.CWP.CWave27b.c_Modules_timemodule_c_time_strftime1_L784_fn,
  PyLean.CWP.CWave27b.c_Python_pystats_c_mem_is_zero_L676_fn,
  PyLean.CWP.CWave27b.c_Python_assemble_c_assemble_emit_location_L324_fn,
  PyLean.CWP.CWave27b.c_Python_assemble_c_dict_keys_inorder_L459_fn,
  PyLean.CWP.CWave27b.c_Python_assemble_c_resolve_unconditional_jumps_L750_fn,
  PyLean.CWP.CWave27b.c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_line_L27_fn
]
private theorem lchunk_2_ok : ∀ fn ∈ lchunk_2, LoopParametric fn := by
  intro fn h
  simp only [lchunk_2, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_3 : List (Nat → CFunc) := [
  PyLean.CWP.CWave27b.c_Parser_pegen_c_parsenumber_L659_fn,
  PyLean.CWP.CWave27b.c_Parser_pegen_c_bad_single_statement_L747_fn,
  PyLean.CWP.CWave27b.c_Modules__lzmamodule_c_parse_filter_chain_spec_L393_fn,
  PyLean.CWP.CWave27b.c_Modules__remote_debugging_binary_io_reader_c_decode_stack_full_L792_fn,
  PyLean.CWP.CWave27b.c_Modules__sqlite_cursor_c__pysqlite_build_column_name_L315_fn,
  PyLean.CWP.CWave27c.c_Modules__remote_debugging_binary_io_writer_c_writer_write_bytes_L262_fn,
  PyLean.CWP.CWave27c.c_Objects_weakrefobject_c__PyWeakref_GetWeakrefCount_L42_fn,
  PyLean.CWP.CWave27c.c_Objects_weakrefobject_c__PyStaticType_ClearWeakRefs_L1134_fn,
  PyLean.CWP.CWave27c.c_Objects_weakrefobject_c__PyWeakref_ClearWeakRefsNoCallbacks_L1146_fn,
  PyLean.CWP.CWave27c.c_Python_context_c_PyContext_AddWatcher_L186_fn,
  PyLean.CWP.CWave27c.c_Python_traceback_c__Py_WriteIndent_L469_fn,
  PyLean.CWP.CWave27c.c_Python_perf_trampoline_c_free_code_arenas_L398_fn,
  PyLean.CWP.CWave27c.c_Python_traceback_c_traceback_tb_next_set_impl_L184_fn,
  PyLean.CWP.CWave27d.c_Objects_call_c__PyStack_UnpackDict_Free_L1084_fn,
  PyLean.CWP.CWave27d.c_Objects_exceptions_c__PyBuiltins_AddExceptions_L4592_fn,
  PyLean.CWP.CWave27d.c_Objects_stringlib_fastsearch_h_stringlib_find_char_L49_fn,
  PyLean.CWP.CWave27d.c_Objects_stringlib_fastsearch_h_stringlib_rfind_char_L115_fn,
  PyLean.CWP.CWave27d.c_Objects_stringlib_fastsearch_h_stringlib__lex_search_L196_fn,
  PyLean.CWP.CWave27d.c_Python_pytime_c__PyTime_GCD_L62_fn,
  PyLean.CWP.CWave27e.c_Modules_mathmodule_c_vector_norm_L1897_fn
]
private theorem lchunk_3_ok : ∀ fn ∈ lchunk_3, LoopParametric fn := by
  intro fn h
  simp only [lchunk_3, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

private def lchunk_4 : List (Nat → CFunc) := [
  PyLean.CWP.CWave27e.c_Python_jit_unwind_c_elfctx_append_sleb128_L161_fn,
  PyLean.CWP.CWave27e.c_Python_jit_unwind_c_elfctx_append_uleb128_L182_fn,
  PyLean.CWP.CWave27e.c_Python_jit_unwind_c_elf_init_ehframe_perf_L318_fn,
  PyLean.CWP.CWave27e.c_Python_modsupport_c_countformat_L54_fn,
  PyLean.CWP.CWave27e.c_Python_modsupport_c_check_end_L106_fn,
  PyLean.CWP.CWave27e.c_Python_modsupport_c_do_mklist_L195_fn,
  PyLean.CWP.CWave27e.c_Python_modsupport_c_do_mkstack_L225_fn,
  PyLean.CWP.CWave27e.c_Python_modsupport_c_do_mktuple_L257_fn,
  PyLean.CWP.CWave27e.c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct2_L104_fn,
  PyLean.CWP.CWave27e.c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3A_L127_fn,
  PyLean.CWP.CWave27e.c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_L173_fn,
  PyLean.CWP.CWave27e.c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3B_set_defaults_L179_fn,
  PyLean.CWP.CWave27e.c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_L197_fn,
  PyLean.CWP.CWave27e.c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3C_set_defaults_L203_fn,
  PyLean.CWP.CWave27e.c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_L221_fn,
  PyLean.CWP.CWave27e.c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3D_set_defaults_L227_fn,
  PyLean.CWP.CWave27e.c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_L242_fn,
  PyLean.CWP.CWave27e.c_Modules__ctypes__ctypes_test_c__testfunc_array_in_struct3E_set_defaults_L248_fn
]
private theorem lchunk_4_ok : ∀ fn ∈ lchunk_4, LoopParametric fn := by
  intro fn h
  simp only [lchunk_4, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

def shardLoops : List (Nat → CFunc) := lchunk_0 ++ (lchunk_1 ++ (lchunk_2 ++ (lchunk_3 ++ (lchunk_4))))
def shard3_loop_count : Nat := shardLoops.length
def shard3_loop_spec : Prop := ∀ fn ∈ shardLoops, LoopParametric fn
theorem shard3_loop_thm : shard3_loop_spec := by
  intro fn h
  simp only [shardLoops, List.mem_append] at h
  rcases h with h0 | h1 | h2 | h3 | h4
  · exact lchunk_0_ok fn h0
  · exact lchunk_1_ok fn h1
  · exact lchunk_2_ok fn h2
  · exact lchunk_3_ok fn h3
  · exact lchunk_4_ok fn h4

def entries : List Entry := [
  { id := "t2-cloop-certs-shard-3"
    pyFile := "CWave26a"
    pyFns := ["LoopParametric_shard_3"]
    statement := "All 98 parameterized CWave loop functions in CWave26a..CWave27e are LoopParametric (ready for runCFunc_substFuel_refines)"
    source := "lean/PyLean/Tier2/CLoopCerts3.lean"
    status := .proven
    prop := ``shard3_loop_spec
    thm := some ``shard3_loop_thm }
]

end PyLean.Tier2.CLoopCerts3
