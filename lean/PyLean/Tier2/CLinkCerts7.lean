import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.Tier2.CLoopScale
import PyLean.CWP.CWave12f
import PyLean.CWP.CWave20c
import PyLean.CWP.CWave20d
import PyLean.CWP.CWave20e
import PyLean.CWP.CWave20f
import PyLean.CWP.CWave21a
import PyLean.CWP.CWave21b
import PyLean.CWP.CWave21d
import PyLean.CWP.CWave21e
import PyLean.CWP.CWave21f
import PyLean.CWP.CWave22a
import PyLean.CWP.CWave22b
import PyLean.CWP.CWave22c
import PyLean.CWP.CWave22d
import PyLean.CWP.CWave22e
import PyLean.CWP.CWave23a
import PyLean.CWP.CWave23b
import PyLean.CWP.CWave23c
import PyLean.CWP.CWave23d
import PyLean.CWP.CWave23e
import PyLean.CWP.CWave23f

/-!
PyLean.Tier2.CLinkCerts7 — Verified Cross-File `CWave` Caller-Callee `EnvLink` Pairs (Shard 7).
Certifies 120 pairs across 21 `CWave` modules via `linkPairValid`.
-/

namespace PyLean.Tier2.CLinkCerts7

open PyLean.Registry PyLean.CWP PyLean.Tier2.CLoopScale

private def pchunk_0 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave20c.c_Modules__sqlite_connection_c_print_or_clear_traceback_L925_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave20c.c_Modules__sqlite_connection_c_set_sqlite_error_L940_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave20c.c_Modules__sqlite_connection_c_setlimit_impl_L2467_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave20d.c_Modules__interpqueuesmodule_c_handle_queue_error_L360_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave20d.c_Modules__interpqueuesmodule_c_resolve_module_errcode_L226_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave20d.c_Python_pystate_c_PyThreadState_GetFrame_L2158_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave20d.c_Python_sysmodule_c_PySys_GetAttrString_L102_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave20d.c_Python_sysmodule_c_sys_get_lazy_imports_impl_L2898_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave20d.c_Python_sysmodule_c_sys_set_object_L170_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave20d.c_Python_sysmodule_c_sys_setrecursionlimit_impl_L1355_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave20e.c_Python_Python_ast_c_obj2ast_int_L6074_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave20e.c_Python_instrumentation_c__PyMonitoring_FireStopIterationEvent_L2943_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave20e.c_Python_instrumentation_c_call_instrumentation_vector_protected_L1299_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave20e.c_Python_instrumentation_c_exception_event_teardown_L2847_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave20f.c_Python_symtable_c__PySymtable_Lookup_L505_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21a.c_Modules__asynciomodule_c__asyncio_get_running_loop_impl_L3685_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_bufferedio_c__io__Buffered__dealloc_warn_impl_L486_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_bufferedio_c__io__Buffered_closed_get_impl_L541_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_bufferedio_c__io__Buffered_fileno_impl_L710_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_bufferedio_c__io__Buffered_mode_get_impl_L695_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_bufferedio_c__io__Buffered_name_get_impl_L681_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_bufferedio_c__io__Buffered_readable_impl_L653_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_bufferedio_c__io__Buffered_seekable_impl_L640_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_bufferedio_c__io__Buffered_simple_flush_impl_L513_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_bufferedio_c__io__Buffered_writable_impl_L666_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn)
]
private theorem pchunk_0_ok : ∀ p ∈ pchunk_0, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_0, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_1 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave21a.c_Modules__io_bufferedio_c_bufferediobase_unsupported_L114_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_textio_c__io_TextIOWrapper_newlines_get_impl_L3374_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_textio_c__io_TextIOWrapper_truncate_impl_L3070_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_textio_c__unsupported_L49_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21b.c_Modules__io_bufferedio_c__io__Buffered_isatty_impl_L723_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21b.c_Modules__io_bufferedio_c_bufferedrwpair_closed_get_L2456_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21b.c_Objects_abstract_c_PyObject_CheckReadBuffer_L341_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave21b.c_Objects_frameobject_c_frame_clear_impl_L2006_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21b.c_Python_hamt_c_hamt_baseiter_tp_iternext_L2478_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetNone_L285_fn),
  (PyLean.CWP.CWave21d.c_Modules__ctypes_cfield_c_Zd_set_L772_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave21d.c_Modules__ctypes_cfield_c_Zf_set_L835_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave21d.c_Modules__ctypes_cfield_c_Zg_set_L898_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave21d.c_Python_errors_c_get_normalization_failure_note_L130_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_Clear_L549_fn),
  (PyLean.CWP.CWave21d.c_Python_marshal_c_r_byte_L935_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21e.c_Modules__sre_sre_c_scanner_begin_L2834_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave21e.c_Modules_pyexpat_c_invalid_expat_handler_rv_L531_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave21e.c_Modules_pyexpat_c_invalid_expat_handler_rv_L531_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave21e.c_Python_ceval_c__PyEval_SliceIndexNotNone_L2958_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave21e.c_Python_errors_c_PyErr_SyntaxLocationEx_L1935_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_Clear_L549_fn),
  (PyLean.CWP.CWave21e.c_Python_errors_c__PyErr_EmitSyntaxWarning_L1980_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave21e.c_Python_errors_c__PyErr_EmitSyntaxWarning_L1980_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave21e.c_Python_pythonrun_c_flush_io_stream_L1353_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave21e.c_Python_pythonrun_c_parse_exit_code_L601_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave21e.c_Python_pythonrun_c_parse_exit_code_L601_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave21f.c_Modules_timemodule_c_py_clock_L150_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn)
]
private theorem pchunk_1_ok : ∀ p ∈ pchunk_1, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_1, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_2 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave21f.c_Python_bltinmodule_c_builtin_locals_impl_L2024_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave21f.c_Python_gc_c_PyGC_Collect_L1794_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave22a.c_Modules__lzmamodule_c__lzma_LZMACompressor_compress_impl_L609_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22a.c_Modules__lzmamodule_c__lzma_LZMACompressor_flush_impl_L636_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22a.c_Modules__lzmamodule_c__lzma_LZMADecompressor_decompress_impl_L1132_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22a.c_Objects_call_c__Py_CheckFunctionResult_L25_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_FormatFromCauseTstate_L780_fn),
  (PyLean.CWP.CWave22a.c_Objects_weakrefobject_c_PyWeakref_GetRef_L979_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22a.c_Python_pytime_c_pytime_object_to_denominator_L453_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave22a.c_Python_pytime_c_pytime_object_to_denominator_L453_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22b.c_Modules_hmacmodule_c__hacl_convert_errno_L386_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22c.c_Modules__bz2module_c__bz2_BZ2Compressor_compress_impl_L262_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22c.c_Modules__bz2module_c__bz2_BZ2Compressor_flush_impl_L287_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22c.c_Modules__bz2module_c__bz2_BZ2Decompressor_decompress_impl_L607_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22c.c_Modules__zstd_compressor_c_zstd_contentsize_converter_L63_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave22c.c_Modules__zstd_compressor_c_zstd_contentsize_converter_L63_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave22c.c_Objects_fileobject_c_PyFile_SetOpenCodeHook_L481_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22c.c_Objects_fileobject_c_PyFile_WriteString_L137_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave22c.c_Objects_fileobject_c_PyFile_WriteString_L137_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22c.c_Objects_genobject_c__PyGen_FetchStopIterationValue_L811_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave22c.c_Objects_genobject_c__PyGen_FetchStopIterationValue_L811_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave22c.c_Objects_genobject_c__PyGen_FetchStopIterationValue_L811_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave22d.c_Modules__localemodule_c__locale_setlocale_impl_L136_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22d.c_Objects_capsule_c_PyCapsule_SetPointer_L149_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22d.c_Objects_picklebufobject_c_PyPickleBuffer_GetBuffer_L36_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22d.c_Objects_picklebufobject_c_picklebuf_getbuf_L123_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn)
]
private theorem pchunk_2_ok : ∀ p ∈ pchunk_2, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_2, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_3 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave22d.c_Python__warnings_c__PyErr_WarnUnawaitedAgenMethod_L1580_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave22d.c_Python_ast_unparse_c_append_fstring_element_L627_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22e.c_Modules__remote_debugging_asyncio_c__Py_RemoteDebug_GetAsyncioDebugAddress_L16_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave22e.c_Modules__remote_debugging_asyncio_c__Py_RemoteDebug_GetAsyncioDebugAddress_L16_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22e.c_Modules__remote_debugging_asyncio_c__Py_RemoteDebug_GetAsyncioDebugAddress_L16_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_ChainExceptions1_L733_fn),
  (PyLean.CWP.CWave22e.c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave22e.c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22e.c_Modules__weakref_c_is_dead_weakref_L34_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22e.c_Python_interpconfig_c_gil_flag_to_str_L13_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave22e.c_Python_remote_debugging_c__PySysRemoteDebug_SendExec_L281_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23a.c_Objects_typeobject_c__PyObject_SetDict_L4060_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23a.c_Objects_typeobject_c_import_copyreg_L7912_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave23a.c_Objects_typeobject_c_type_set_name_L1583_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23a.c_Objects_typeobject_c_vectorcall_maybe_L3177_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave23b.c_Objects_typeobject_c_getindex_L10089_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave23b.c_Objects_typeobject_c_remove_subclass_L9873_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave23b.c_Objects_typeobject_c_slot_tp_finalize_L11317_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave23b.c_Objects_typeobject_c_slot_tp_repr_L10988_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave23b.c_Objects_typeobject_c_wrap_buffer_L10446_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave23b.c_Objects_typeobject_c_wrap_buffer_L10446_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23b.c_Objects_typeobject_c_wrap_delitem_L10202_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave23b.c_Objects_typeobject_c_wrap_descr_get_L10394_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23b.c_Objects_typeobject_c_wrap_indexargfunc_L10073_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave23b.c_Objects_typeobject_c_wrap_objobjproc_L10170_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave23b.c_Objects_typeobject_c_wrap_sq_delitem_L10149_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn)
]
private theorem pchunk_3_ok : ∀ p ∈ pchunk_3, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_3, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_4 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave23b.c_Objects_typeobject_c_wrap_sq_item_L10111_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave23b.c_Objects_typeobject_c_wrap_sq_setitem_L10130_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave23c.c_Objects_typeobject_c_PyType_Freeze_L12611_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23c.c_Objects_typeobject_c_type_new_get_slots_L4927_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave23c.c_Objects_typeobject_c_type_new_set_doc_L4594_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave23d.c_Objects_unicodeobject_c_PyUnicode_ReadChar_L4232_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23e.c_Modules__ctypes__ctypes_c_Array_item_lock_held_L5019_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23e.c_Modules__ctypes__ctypes_c_CDataType_from_buffer_copy_impl_L949_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23e.c_Modules__ctypes__ctypes_c_PyCData_AtAddress_L3350_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23e.c_Modules__ctypes__ctypes_c_PyCData_FromBaseObj_L3304_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23e.c_Modules__ctypes__ctypes_c_PyCPointerType_SetProto_L1234_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23e.c_Modules__ctypes__ctypes_c__byref_L4294_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23e.c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_set_impl_L3709_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23e.c_Modules__ctypes__ctypes_c__ctypes_PyCData___reduce___impl_L3161_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23e.c_Modules__ctypes__ctypes_c__get_name_L3990_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23e.c_Modules__ctypes__ctypes_c_generic_pycdata_new_L3583_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23f.c_Modules__ctypes__ctypes_c_Array_ass_item_lock_held_L5188_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23f.c_Modules__ctypes__ctypes_c_Pointer_ass_item_lock_held_L5627_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23f.c_Modules__ctypes__ctypes_c_Pointer_get_contents_lock_held_L5683_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23f.c_Modules__ctypes__ctypes_c_Pointer_item_lock_held_L5577_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn)
]
private theorem pchunk_4_ok : ∀ p ∈ pchunk_4, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_4, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

def shardPairs : List (CFunc × CFunc) := pchunk_0 ++ (pchunk_1 ++ (pchunk_2 ++ (pchunk_3 ++ (pchunk_4))))
def shard7_link_count : Nat := shardPairs.length
def shard7_link_spec : Prop := ∀ p ∈ shardPairs, linkPairValid p.1 p.2 = true
theorem shard7_link_thm : shard7_link_spec := by
  intro p h
  simp only [shardPairs, List.mem_append] at h
  rcases h with h0 | h1 | h2 | h3 | h4
  · exact pchunk_0_ok p h0
  · exact pchunk_1_ok p h1
  · exact pchunk_2_ok p h2
  · exact pchunk_3_ok p h3
  · exact pchunk_4_ok p h4

def entries : List Entry := [
  { id := "t2-clink-certs-shard-7"
    pyFile := "CWave12f"
    pyFns := ["linkPairValid_shard_7"]
    statement := "All 120 caller-callee pairs in CLinkCerts7 satisfy linkPairValid (and hence linkPairValid_resolves)"
    source := "lean/PyLean/Tier2/CLinkCerts7.lean"
    status := .proven
    prop := ``shard7_link_spec
    thm := some ``shard7_link_thm }
]

end PyLean.Tier2.CLinkCerts7
