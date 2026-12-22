import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.Tier2.CLoopScale
import PyLean.CWP.CWave12f
import PyLean.CWP.CWave3b
import PyLean.CWP.CWave4a
import PyLean.CWP.CWave4b
import PyLean.CWP.CWave4c
import PyLean.CWP.CWave4d
import PyLean.CWP.CWave4f
import PyLean.CWP.CWave5b
import PyLean.CWP.CWave5c
import PyLean.CWP.CWave5e
import PyLean.CWP.CWave5f
import PyLean.CWP.CWave6a
import PyLean.CWP.CWave6d
import PyLean.CWP.CWave6e
import PyLean.CWP.CWave6f
import PyLean.CWP.CWave7a
import PyLean.CWP.CWave7b
import PyLean.CWP.CWave7c
import PyLean.CWP.CWave7d
import PyLean.CWP.CWave7e

/-!
PyLean.Tier2.CLinkCerts10 — Verified Cross-File `CWave` Caller-Callee `EnvLink` Pairs (Shard 10).
Certifies 65 pairs across 20 `CWave` modules via `linkPairValid`.
-/

namespace PyLean.Tier2.CLinkCerts10

open PyLean.Registry PyLean.CWP PyLean.Tier2.CLoopScale

private def pchunk_0 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave3b.c_Objects_cellobject_c_cell_get_contents_L147_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave3b.c_Python_frame_c__PyFrame_MakeAndSetFrameObject_L21_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave4a.c_Python_interpconfig_c__PyInterpreterConfig_InitFromDict_L229_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave4a.c_Python_interpconfig_c__PyInterpreterConfig_UpdateFromDict_L242_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave4b.c_Modules__remote_debugging_frame_cache_c_frame_cache_anchor_matches_L204_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave4b.c_Python_intrinsics_c_import_star_L122_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave4b.c_Python_intrinsics_c_no_intrinsic1_L19_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave4b.c_Python_intrinsics_c_no_intrinsic2_L228_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave4c.c_Modules__io_iobase_c__io__IOBase_flush_impl_L172_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave4c.c_Modules__io_iobase_c_rawiobase_readinto_L1023_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetNone_L285_fn),
  (PyLean.CWP.CWave4c.c_Modules__io_iobase_c_rawiobase_write_L1030_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetNone_L285_fn),
  (PyLean.CWP.CWave4c.c_Objects_sliceobject_c_ellipsis_new_L29_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave4c.c_Objects_sliceobject_c_evaluate_slice_index_L379_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave4d.c_Modules__threadmodule_c_check_started_L523_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave4d.c_Modules__threadmodule_c_set_done_L597_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave4f.c_Objects_capsule_c_PyCapsule_GetPointer_L99_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave4f.c_Objects_capsule_c__is_legal_capsule_L25_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave5b.c_Modules__abc_c__in_weak_set_L181_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave5b.c_Modules__abc_c__in_weak_set_L181_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave5b.c_Objects_classobject_c_instancemethod_new_impl_L504_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave5c.c_Modules_gcmodule_c_gc_collect_impl_L83_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave5c.c_Modules_gcmodule_c_gc_get_objects_impl_L340_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave5c.c_Modules_sha3module_c_sha3_shake_check_digest_length_L480_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave5e.c_Modules__sqlite_blob_c_blob_subscript_L484_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave5e.c_Modules__sqlite_blob_c_inner_write_L221_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn)
]
private theorem pchunk_0_ok : ∀ p ∈ pchunk_0, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_0, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_1 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave5f.c_Modules__sqlite_blob_c_blob_ass_subscript_L607_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave5f.c_Python_modsupport_c__Py_convert_optional_to_non_negative_ssize_t_L38_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave5f.c_Python_modsupport_c__Py_convert_optional_to_ssize_t_L15_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave6a.c_Modules__io_fileio_c__io_FileIO_seekable_impl_L654_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave6a.c_Modules__io_fileio_c_err_closed_L589_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave6a.c_Modules__io_fileio_c_fileio_dealloc_warn_L103_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave6a.c_Modules__io_fileio_c_fileio_dealloc_warn_L103_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave6a.c_Modules__remote_debugging_binary_io_writer_c_string_compare_func_L305_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave6a.c_Modules__remote_debugging_binary_io_writer_c_string_hash_func_L293_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave6a.c_Modules__remote_debugging_binary_io_writer_c_writer_init_zstd_L176_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave6a.c_Python_traceback_c_ignore_source_errors_L648_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave6a.c_Python_traceback_c_ignore_source_errors_L648_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave6a.c_Python_traceback_c_ignore_source_errors_L648_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave6d.c_Modules__sqlite_cursor_c_check_cursor_L480_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave6d.c_Modules__sqlite_cursor_c_check_cursor_locked_L51_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave6d.c_Modules__sqlite_cursor_c_pysqlite_cursor_fetchone_impl_L1200_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave6d.c_Objects_genericaliasobject_c_ga_instancecheck_L775_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave6d.c_Objects_genericaliasobject_c_ga_subclasscheck_L783_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave6e.c_Modules__lzmamodule_c_parse_filter_spec_bcj_L313_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave6e.c_Modules_faulthandler_c_get_thread_state_L174_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave6f.c_Modules__lzmamodule_c_Compressor_init_raw_L714_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave6f.c_Objects_call_c_PyObject_CallObject_L460_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave7a.c_Objects_longobject_c_long_float_L5954_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave7a.c_Objects_weakrefobject_c_proxy_check_ref_L528_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave7b.c_Objects_weakrefobject_c_weakref_hash_lock_held_L190_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn)
]
private theorem pchunk_1_ok : ∀ p ∈ pchunk_1, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_1, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_2 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave7b.c_Python_marshal_c_r_ref_reserve_L1147_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave7c.c_Modules_timemodule_c_time_tzset_L1168_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave7c.c_Modules_zlibmodule_c_zlib_adler32_combine_impl_L1954_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave7c.c_Modules_zlibmodule_c_zlib_adler32_combine_impl_L1954_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave7c.c_Modules_zlibmodule_c_zlib_crc32_combine_impl_L2042_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave7c.c_Modules_zlibmodule_c_zlib_crc32_combine_impl_L2042_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave7d.c_Objects_odictobject_c__PyODict_SetItem_KnownHash_LockHeld_L1637_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave7d.c_Objects_odictobject_c__PyODict_SetItem_KnownHash_LockHeld_L1637_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_ChainExceptions1_L733_fn),
  (PyLean.CWP.CWave7e.c_Modules__interpretersmodule_c__handle_script_error_L1094_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave7e.c_Modules__interpretersmodule_c__interpreters_is_shareable_impl_L1339_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave7e.c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_info_impl_L2136_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave7e.c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_stats_impl_L2157_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave7e.c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_replay_impl_L2108_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave7e.c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_finalize_impl_L1885_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave7e.c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_get_stats_impl_L1976_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn)
]
private theorem pchunk_2_ok : ∀ p ∈ pchunk_2, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_2, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

def shardPairs : List (CFunc × CFunc) := pchunk_0 ++ (pchunk_1 ++ (pchunk_2))
def shard10_link_count : Nat := shardPairs.length
def shard10_link_spec : Prop := ∀ p ∈ shardPairs, linkPairValid p.1 p.2 = true
theorem shard10_link_thm : shard10_link_spec := by
  intro p h
  simp only [shardPairs, List.mem_append] at h
  rcases h with h0 | h1 | h2
  · exact pchunk_0_ok p h0
  · exact pchunk_1_ok p h1
  · exact pchunk_2_ok p h2

def entries : List Entry := [
  { id := "t2-clink-certs-shard-10"
    pyFile := "CWave12f"
    pyFns := ["linkPairValid_shard_10"]
    statement := "All 65 caller-callee pairs in CLinkCerts10 satisfy linkPairValid (and hence linkPairValid_resolves)"
    source := "lean/PyLean/Tier2/CLinkCerts10.lean"
    status := .proven
    prop := ``shard10_link_spec
    thm := some ``shard10_link_thm }
]

end PyLean.Tier2.CLinkCerts10
