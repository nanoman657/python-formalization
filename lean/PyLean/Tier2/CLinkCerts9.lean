import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.Tier2.CLoopScale
import PyLean.CWP.CWave12f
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
import PyLean.CWP.CWave27f
import PyLean.CWP.CWave27g
import PyLean.CWP.CWave28a
import PyLean.CWP.CWave28b
import PyLean.CWP.CWave28c
import PyLean.CWP.CWave28d
import PyLean.CWP.CWave28e
import PyLean.CWP.CWave2a
import PyLean.CWP.CWave3a
import PyLean.CWP.CWave3b

/-!
PyLean.Tier2.CLinkCerts9 — Verified Cross-File `CWave` Caller-Callee `EnvLink` Pairs (Shard 9).
Certifies 120 pairs across 21 `CWave` modules via `linkPairValid`.
-/

namespace PyLean.Tier2.CLinkCerts9

open PyLean.Registry PyLean.CWP PyLean.Tier2.CLoopScale

private def pchunk_0 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave26c.c_Python_errors_c__PyErr_ChainExceptions_L680_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave26c.c_Python_errors_c__PyErr_ChainStackItem_L746_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave26c.c_Python_errors_c__PyErr_FormatNote_L1271_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave26c.c_Python_errors_c__PyErr_FormatNote_L1271_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_ChainExceptions1_L733_fn),
  (PyLean.CWP.CWave26c.c_Python_errors_c__PyErr_FormatVFromCause_L764_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave26c.c_Python_errors_c__PyErr_GetExcInfo_L590_fn, PyLean.CWP.CWave12f.c_Python_errors_c_get_exc_traceback_L577_fn),
  (PyLean.CWP.CWave26c.c_Python_errors_c__PyErr_GetExcInfo_L590_fn, PyLean.CWP.CWave12f.c_Python_errors_c_get_exc_type_L563_fn),
  (PyLean.CWP.CWave26c.c_Python_errors_c__PyErr_SetKeyError_L258_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_Clear_L549_fn),
  (PyLean.CWP.CWave26c.c_Python_errors_c__PyErr_StackItemToExcInfoTuple_L650_fn, PyLean.CWP.CWave12f.c_Python_errors_c_get_exc_traceback_L577_fn),
  (PyLean.CWP.CWave26c.c_Python_errors_c__PyErr_StackItemToExcInfoTuple_L650_fn, PyLean.CWP.CWave12f.c_Python_errors_c_get_exc_type_L563_fn),
  (PyLean.CWP.CWave26c.c_Python_errors_c__PyErr_WriteUnraisableDefaultHook_L1634_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave26d.c_Objects_descrobject_c_calculate_qualname_L593_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26d.c_Objects_typevarobject_c__Py_subscript_generic_L2363_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26d.c_Objects_typevarobject_c_caller_L391_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave26e.c_Modules__ctypes_cfield_c_PyCField_get_L280_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26e.c_Modules__ctypes_cfield_c_PyCField_set_lock_held_L247_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26e.c_Modules_zlibmodule_c_OutputBuffer_WindowGrow_L132_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26e.c_Modules_zlibmodule_c_set_inflate_zdict_L619_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26e.c_Modules_zlibmodule_c_set_inflate_zdict_ZlibDecompressor_L1410_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26e.c_Objects_moduleobject_c__PyModule_GetFilenameUTF8_L978_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26f.c_Modules__ctypes_cfield_c_Zd_set_sw_L796_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave26f.c_Modules__ctypes_cfield_c_Zf_set_sw_L859_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave26f.c_Modules__interpretersmodule_c__interpreters_create_impl_L869_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave26f.c_Modules__interpretersmodule_c__interpreters_create_impl_L869_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26f.c_Modules__interpretersmodule_c__interpreters_create_impl_L869_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_ChainExceptions1_L733_fn)
]
private theorem pchunk_0_ok : ∀ p ∈ pchunk_0, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_0, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_1 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave26f.c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26f.c_Modules__interpretersmodule_c_wrap_notshareable_L534_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave26f.c_Modules__io_bufferedio_c__buffered_raw_tell_L784_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave26f.c_Modules__io_bufferedio_c__bufferediobase_readinto_generic_L51_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26f.c_Modules__io_bufferedio_c__forward_call_L2337_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26f.c_Modules__io_bufferedio_c_buffered_closed_L521_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26f.c_Modules__io_bufferedio_c_bufferedrwpair_close_L2421_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave26f.c_Modules__io_bufferedio_c_bufferedrwpair_close_L2421_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_ChainExceptions1_L733_fn),
  (PyLean.CWP.CWave26f.c_Objects_genericaliasobject_c_set_orig_class_L646_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave26f.c_Objects_genericaliasobject_c_set_orig_class_L646_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave26f.c_Objects_longobject_c_PyLong_AsInt32_L6826_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26f.c_Objects_longobject_c_PyLong_AsInt64_L6831_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26f.c_Objects_longobject_c_PyLong_GetInfo_L6721_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave26g.c_Modules_faulthandler_c_faulthandler__fatal_error_c_thread_impl_L1224_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26g.c_Objects_genericaliasobject_c_ga_iternext_L959_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetNone_L285_fn),
  (PyLean.CWP.CWave26g.c_Objects_longobject_c_PyLong_AsDouble_L3567_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26g.c_Objects_longobject_c_PyLong_AsUInt32_L6856_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26g.c_Objects_longobject_c_PyLong_AsUInt64_L6861_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26g.c_Objects_longobject_c_PyLong_AsVoidPtr_L1525_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave26g.c_Python_pythonrun_c_PyErr_Display_L1201_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave26g.c_Python_pythonrun_c_flush_io_L1368_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave27a.c_Modules_timemodule_c_time_clockid_converter_L186_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave27a.c_Objects_object_c_PyObject_Dump_L722_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave27a.c_Objects_object_c_PyObject_GetOptionalAttrString_L1461_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave27a.c_Objects_object_c_PyObject_GetOptionalAttrString_L1461_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn)
]
private theorem pchunk_1_ok : ∀ p ∈ pchunk_1, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_1, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_2 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave27a.c_Objects_object_c_PyObject_SetAttrString_L1219_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_ChainExceptions1Tstate_L717_fn),
  (PyLean.CWP.CWave27a.c_Objects_object_c_PyObject_SetAttrString_L1219_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave27a.c_Objects_object_c_PyObject_SetAttrString_L1219_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave27a.c_Objects_object_c_PyRefTracer_SetTracer_L3412_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave27a.c_Objects_object_c__dir_object_L2235_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave27a.c_Objects_object_c__dir_object_L2235_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27a.c_Objects_odictobject_c__odict_clear_node_L762_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave27b.c_Modules__lzmamodule_c_parse_filter_spec_delta_L289_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27b.c_Modules__remote_debugging_binary_io_reader_c_reader_parse_footer_L132_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27b.c_Modules__sqlite_cursor_c_cursor_set_row_factory_L1421_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27b.c_Modules_cmathmodule_c_cmath_log_impl_L956_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave27b.c_Modules_timemodule_c_time_mktime_L1086_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27b.c_Modules_timemodule_c_time_sleep_L394_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27c.c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_write_sample_impl_L1781_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27c.c_Modules__remote_debugging_module_c_binary_writer_finalize_and_cache_L1860_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27c.c_Modules_main_c_pymain_sys_path_add_path0_L167_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave27c.c_Modules_main_c_pymain_sys_path_add_path0_L167_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27c.c_Objects_weakrefobject_c_weakref_repr_L216_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave27c.c_Python_context_c_context_run_L787_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave27c.c_Python_traceback_c_PyTraceBack_Here_L322_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave27c.c_Python_traceback_c_PyTraceBack_Here_L322_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_ChainExceptions1_L733_fn),
  (PyLean.CWP.CWave27d.c_Modules__abc_c__get_impl_L165_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27d.c_Modules_getpath_c_getpath_abspath_L64_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27d.c_Objects_call_c_PyEval_CallObjectWithKeywords_L425_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave27d.c_Python_pytime_c__PyTime_ObjectToTime_t_L484_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn)
]
private theorem pchunk_2_ok : ∀ p ∈ pchunk_2, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_2, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_3 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave27d.c_Python_pytime_c__PyTime_ObjectToTime_t_L484_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27e.c_Modules__io_fileio_c__io_FileIO_readinto_impl_L683_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave27e.c_Modules__io_fileio_c__io_FileIO_write_impl_L927_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave27e.c_Modules_mathmodule_c_loghelper_int_L1583_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave27e.c_Modules_mathmodule_c_loghelper_int_L1583_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave27e.c_Modules_mathmodule_c_loghelper_int_L1583_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave27e.c_Modules_mathmodule_c_loghelper_int_L1583_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27e.c_Objects_lazyimportobject_c__PyEval_LazyImportFrom_L133_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave27e.c_Objects_lazyimportobject_c_lazy_import_getattro_L184_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave27e.c_Python_modsupport_c_PyModule_AddObjectRef_L602_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave27e.c_Python_modsupport_c_PyModule_AddObjectRef_L602_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27f.c_Modules__localemodule_c_change_locale_L678_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27f.c_Python_legacy_tracing_c_call_profile_func_L31_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27g.c_Modules__localemodule_c__locale_bindtextdomain_impl_L905_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27g.c_Modules__remote_debugging_subprocess_c_pid_array_append_L56_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27g.c_Modules__zstd_compressor_c__zstd_ZstdCompressor_compress_impl_L619_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave27g.c_Modules__zstd_compressor_c__zstd_ZstdCompressor_set_pledged_input_size_impl_L736_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave28a.c_Modules__remote_debugging_code_objects_c_make_frame_info_L319_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_FormatFromCause_L791_fn),
  (PyLean.CWP.CWave28a.c_Modules__sqlite_blob_c_check_blob_L68_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave28a.c_Modules__zstd__zstdmodule_c__zstd_get_frame_info_impl_L505_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave28a.c_Modules__zstd_decompressor_c__get_DDict_L58_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave28a.c_Python_ast_preprocess_c__PyAST_Preprocess_L975_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave28b.c_Modules__io_iobase_c__io__IOBase_close_impl_L270_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave28b.c_Modules__io_iobase_c__io__IOBase_close_impl_L270_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_ChainExceptions1_L733_fn),
  (PyLean.CWP.CWave28b.c_Objects_complexobject_c_complex_from_number_impl_L1330_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn)
]
private theorem pchunk_3_ok : ∀ p ∈ pchunk_3, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_3, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_4 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave28c.c_Objects_enumobject_c_reversed_setstate_L499_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave28c.c_Objects_interpolationobject_c__conversion_converter_L9_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave28d.c_Modules__stat_c_stat_filemode_L453_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave28d.c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_from_file_impl_L434_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave28d.c_Objects_capsule_c_PyCapsule_New_L60_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave28d.c_Objects_capsule_c__PyCapsule_SetTraverse_L206_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave28d.c_Objects_stringlib_partition_h_stringlib_partition_L12_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave28d.c_Objects_stringlib_partition_h_stringlib_partition_L12_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave28e.c_Modules__remote_debugging_object_reading_c_read_py_ptr_L31_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_FormatFromCause_L791_fn),
  (PyLean.CWP.CWave28e.c_Objects_stringlib_partition_h_stringlib_rpartition_L69_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave28e.c_Objects_stringlib_partition_h_stringlib_rpartition_L69_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave2a.c_Modules_getpath_noop_c__Py_Get_Getpath_CodeObject_L16_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave2a.c_Objects_rangeobject_c_range_repr_L699_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave3a.c_Modules__io_stringio_c__io_StringIO_closed_get_impl_L1008_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave3a.c_Modules__io_stringio_c__io_StringIO_line_buffering_get_impl_L1022_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave3a.c_Modules__stat_c_stat_S_IFMT_L392_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave3a.c_Modules__stat_c_stat_S_IMODE_L379_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave3a.c_Objects_iterobject_c_iter_setstate_L128_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave3a.c_Parser_pegen_errors_c__Pypegen_stack_overflow_L427_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave3b.c_Modules__io_stringio_c__io_StringIO_readline_impl_L399_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn)
]
private theorem pchunk_4_ok : ∀ p ∈ pchunk_4, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_4, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

def shardPairs : List (CFunc × CFunc) := pchunk_0 ++ (pchunk_1 ++ (pchunk_2 ++ (pchunk_3 ++ (pchunk_4))))
def shard9_link_count : Nat := shardPairs.length
def shard9_link_spec : Prop := ∀ p ∈ shardPairs, linkPairValid p.1 p.2 = true
theorem shard9_link_thm : shard9_link_spec := by
  intro p h
  simp only [shardPairs, List.mem_append] at h
  rcases h with h0 | h1 | h2 | h3 | h4
  · exact pchunk_0_ok p h0
  · exact pchunk_1_ok p h1
  · exact pchunk_2_ok p h2
  · exact pchunk_3_ok p h3
  · exact pchunk_4_ok p h4

def entries : List Entry := [
  { id := "t2-clink-certs-shard-9"
    pyFile := "CWave12f"
    pyFns := ["linkPairValid_shard_9"]
    statement := "All 120 caller-callee pairs in CLinkCerts9 satisfy linkPairValid (and hence linkPairValid_resolves)"
    source := "lean/PyLean/Tier2/CLinkCerts9.lean"
    status := .proven
    prop := ``shard9_link_spec
    thm := some ``shard9_link_thm }
]

end PyLean.Tier2.CLinkCerts9
