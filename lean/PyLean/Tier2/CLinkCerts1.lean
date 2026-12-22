import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.Tier2.CLoopScale
import PyLean.CWP.CWave10a
import PyLean.CWP.CWave10b
import PyLean.CWP.CWave10c
import PyLean.CWP.CWave15a
import PyLean.CWP.CWave16a
import PyLean.CWP.CWave16e
import PyLean.CWP.CWave20c
import PyLean.CWP.CWave20d
import PyLean.CWP.CWave21a
import PyLean.CWP.CWave21b
import PyLean.CWP.CWave21d
import PyLean.CWP.CWave21e
import PyLean.CWP.CWave22a
import PyLean.CWP.CWave23a
import PyLean.CWP.CWave23h
import PyLean.CWP.CWave24b
import PyLean.CWP.CWave24f
import PyLean.CWP.CWave24h
import PyLean.CWP.CWave25a
import PyLean.CWP.CWave25d
import PyLean.CWP.CWave25f
import PyLean.CWP.CWave26d
import PyLean.CWP.CWave26g
import PyLean.CWP.CWave27a
import PyLean.CWP.CWave27c
import PyLean.CWP.CWave27d
import PyLean.CWP.CWave27e
import PyLean.CWP.CWave5c
import PyLean.CWP.CWave5e
import PyLean.CWP.CWave5f
import PyLean.CWP.CWave6f
import PyLean.CWP.CWave7b
import PyLean.CWP.CWave8b
import PyLean.CWP.CWave8c
import PyLean.CWP.CWave9b
import PyLean.CWP.CWave9c

/-!
PyLean.Tier2.CLinkCerts1 — Verified Cross-File `CWave` Caller-Callee `EnvLink` Pairs (Shard 1).
Certifies 103 pairs across 36 `CWave` modules via `linkPairValid`.
-/

namespace PyLean.Tier2.CLinkCerts1

open PyLean.Registry PyLean.CWP PyLean.Tier2.CLoopScale

private def pchunk_0 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave10b.c_Objects_abstract_c_PyMapping_GetItemString_L2308_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave10b.c_Objects_abstract_c_PyMapping_GetOptionalItemString_L2325_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave10b.c_Objects_abstract_c_PyMapping_HasKeyString_L2380_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave10b.c_Objects_abstract_c_PyMapping_HasKey_L2405_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave10b.c_Objects_abstract_c_PyMapping_SetItemString_L2343_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave21d.c_Python_compile_c__PyCompile_StaticAttributesAsTuple_L993_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PySequence_List_L2081_fn),
  (PyLean.CWP.CWave22a.c_Python_pytime_c_pytime_object_to_denominator_L453_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PyIndex_Check_L1398_fn),
  (PyLean.CWP.CWave23a.c_Objects_typeobject_c_type_mro_impl_L3575_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PySequence_List_L2081_fn),
  (PyLean.CWP.CWave23h.c_Python_flowgraph_c_const_folding_safe_power_L1840_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PyNumber_Power_L1200_fn),
  (PyLean.CWP.CWave24b.c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PyIndex_Check_L1398_fn),
  (PyLean.CWP.CWave24h.c_Objects_dictobject_c_dictiter_reduce_L6361_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PySequence_List_L2081_fn),
  (PyLean.CWP.CWave24h.c_Objects_dictobject_c_dictview_repr_L6566_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PySequence_List_L2081_fn),
  (PyLean.CWP.CWave25a.c_Objects_setobject_c_setiter_reduce_L1070_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PySequence_List_L2081_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PyMapping_Items_L2472_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PyMapping_Keys_L2460_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PyMapping_Values_L2484_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PyObject_AsWriteBuffer_L410_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PyObject_GetAIter_L2837_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_type_error_L24_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PySequence_Concat_L1721_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PySequence_Concat_L1721_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_type_error_L24_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PySequence_DelSlice_L1982_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PySequence_DelSlice_L1982_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_type_error_L24_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PySequence_Fast_L2104_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PySequence_List_L2081_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PySequence_Fast_L2104_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PySequence_GetSlice_L1871_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn)
]
private theorem pchunk_0_ok : ∀ p ∈ pchunk_0, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_0, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_1 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PySequence_GetSlice_L1871_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_type_error_L24_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PySequence_Repeat_L1747_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PySequence_Repeat_L1747_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_type_error_L24_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PySequence_SetSlice_L1959_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PySequence_SetSlice_L1959_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_type_error_L24_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PySequence_Size_L1690_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PySequence_Size_L1690_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_type_error_L24_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_method_output_as_list_L2433_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PySequence_List_L2081_fn),
  (PyLean.CWP.CWave25f.c_Python_bltinmodule_c_builtin_sorted_L2745_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PySequence_List_L2081_fn),
  (PyLean.CWP.CWave26g.c_Python_pythonrun_c__PyObject_SupportedAsScript_L1606_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PyObject_CheckBuffer_L324_fn),
  (PyLean.CWP.CWave27a.c_Objects_object_c__dir_object_L2235_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PySequence_List_L2081_fn),
  (PyLean.CWP.CWave27a.c_Objects_odictobject_c_odictiter_reduce_L1881_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PySequence_List_L2081_fn),
  (PyLean.CWP.CWave27d.c_Objects_call_c_PyObject_CallMethodObjArgs_L938_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave27d.c_Python_pytime_c__PyTime_ObjectToTime_t_L484_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PyIndex_Check_L1398_fn),
  (PyLean.CWP.CWave5e.c_Modules__sqlite_blob_c_blob_subscript_L484_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PyIndex_Check_L1398_fn),
  (PyLean.CWP.CWave5f.c_Modules__sqlite_blob_c_blob_ass_subscript_L607_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PyIndex_Check_L1398_fn),
  (PyLean.CWP.CWave6f.c_Objects_call_c_PyEval_CallMethod_L655_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave6f.c_Objects_call_c_PyObject_CallMethod_L630_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave6f.c_Objects_call_c__PyObject_CallMethodId_L703_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave6f.c_Objects_call_c__PyObject_CallMethod_L679_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave6f.c_Objects_call_c__PyObject_CallMethod_SizeT_L744_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_null_error_L31_fn),
  (PyLean.CWP.CWave9b.c_Python_bltinmodule_c_builtin_bin_L507_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PyNumber_ToBase_L1662_fn),
  (PyLean.CWP.CWave9b.c_Python_bltinmodule_c_builtin_hex_L1889_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PyNumber_ToBase_L1662_fn),
  (PyLean.CWP.CWave9b.c_Python_bltinmodule_c_builtin_oct_L2210_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PyNumber_ToBase_L1662_fn),
  (PyLean.CWP.CWave9c.c_Python_bltinmodule_c_builtin_pow_impl_L2291_fn, PyLean.CWP.CWave10a.c_Objects_abstract_c_PyNumber_Power_L1200_fn)
]
private theorem pchunk_1_ok : ∀ p ∈ pchunk_1, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_1, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_2 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave10a.c_Modules__io_textio_c__io_TextIOWrapper_buffer_get_impl_L3446_fn, PyLean.CWP.CWave10b.c_Modules__io_textio_c_buffer_access_safe_L740_fn),
  (PyLean.CWP.CWave10a.c_Modules__io_textio_c__io_TextIOWrapper_detach_impl_L1634_fn, PyLean.CWP.CWave10b.c_Modules__io_textio_c_buffer_access_safe_L740_fn),
  (PyLean.CWP.CWave10c.c_Python_hamt_c_hamt_find_L2291_fn, PyLean.CWP.CWave10b.c_Python_hamt_c_hamt_hash_L395_fn),
  (PyLean.CWP.CWave15a.c_Python_import_c__PyImport_SetModuleString_L249_fn, PyLean.CWP.CWave10b.c_Objects_abstract_c_PyMapping_SetItemString_L2343_fn),
  (PyLean.CWP.CWave16a.c_Objects_typeobject_c_type___instancecheck___impl_L2393_fn, PyLean.CWP.CWave10b.c_Objects_abstract_c__PyObject_RealIsInstance_L2800_fn),
  (PyLean.CWP.CWave16a.c_Objects_typeobject_c_type___subclasscheck___impl_L2409_fn, PyLean.CWP.CWave10b.c_Objects_abstract_c__PyObject_RealIsSubclass_L2806_fn),
  (PyLean.CWP.CWave16e.c_Python_Python_ast_c_PyAST_Check_L18518_fn, PyLean.CWP.CWave10b.c_Objects_abstract_c_PyObject_IsInstance_L2704_fn),
  (PyLean.CWP.CWave20c.c_Python_specialize_c_unpack_sequence_fail_kind_L2591_fn, PyLean.CWP.CWave10b.c_Objects_abstract_c_PyIter_Check_L2856_fn),
  (PyLean.CWP.CWave20d.c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_fn, PyLean.CWP.CWave10b.c_Objects_abstract_c_PyObject_IsSubclass_L2792_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_textio_c__io_TextIOWrapper_closed_get_impl_L3351_fn, PyLean.CWP.CWave10b.c_Modules__io_textio_c_buffer_getattr_L761_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_textio_c__io_TextIOWrapper_fileno_impl_L3158_fn, PyLean.CWP.CWave10b.c_Modules__io_textio_c_buffer_callmethod_noargs_L774_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_textio_c__io_TextIOWrapper_isatty_impl_L3206_fn, PyLean.CWP.CWave10b.c_Modules__io_textio_c_buffer_callmethod_noargs_L774_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_textio_c__io_TextIOWrapper_name_get_impl_L3338_fn, PyLean.CWP.CWave10b.c_Modules__io_textio_c_buffer_getattr_L761_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_textio_c__io_TextIOWrapper_readable_impl_L3182_fn, PyLean.CWP.CWave10b.c_Modules__io_textio_c_buffer_callmethod_noargs_L774_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_textio_c__io_TextIOWrapper_seekable_impl_L3170_fn, PyLean.CWP.CWave10b.c_Modules__io_textio_c_buffer_callmethod_noargs_L774_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_textio_c__io_TextIOWrapper_truncate_impl_L3070_fn, PyLean.CWP.CWave10b.c_Modules__io_textio_c_buffer_callmethod_onearg_L787_fn),
  (PyLean.CWP.CWave21a.c_Modules__io_textio_c__io_TextIOWrapper_writable_impl_L3194_fn, PyLean.CWP.CWave10b.c_Modules__io_textio_c_buffer_callmethod_noargs_L774_fn),
  (PyLean.CWP.CWave21b.c_Python_hamt_c_hamt_node_array_find_L1845_fn, PyLean.CWP.CWave10b.c_Python_hamt_c_hamt_mask_L430_fn),
  (PyLean.CWP.CWave24b.c_Modules__interpchannelsmodule_c__channelid_shared_L2635_fn, PyLean.CWP.CWave10b.c_Objects_abstract_c_PyObject_IsInstance_L2704_fn),
  (PyLean.CWP.CWave24f.c_Python_Python_ast_c_obj2ast_boolop_L15753_fn, PyLean.CWP.CWave10b.c_Objects_abstract_c_PyObject_IsInstance_L2704_fn),
  (PyLean.CWP.CWave25d.c_Python_hamt_c__PyHamt_Assoc_L2213_fn, PyLean.CWP.CWave10b.c_Python_hamt_c_hamt_hash_L395_fn),
  (PyLean.CWP.CWave25d.c_Python_hamt_c__PyHamt_Without_L2250_fn, PyLean.CWP.CWave10b.c_Python_hamt_c_hamt_hash_L395_fn),
  (PyLean.CWP.CWave25d.c_Python_hamt_c_hamt_node_bitmap_find_L1044_fn, PyLean.CWP.CWave10b.c_Python_hamt_c_hamt_bitindex_L442_fn),
  (PyLean.CWP.CWave25d.c_Python_hamt_c_hamt_node_bitmap_find_L1044_fn, PyLean.CWP.CWave10b.c_Python_hamt_c_hamt_bitpos_L436_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PyObject_GetAIter_L2837_fn, PyLean.CWP.CWave10b.c_Objects_abstract_c_PyAIter_Check_L2864_fn)
]
private theorem pchunk_2_ok : ∀ p ∈ pchunk_2, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_2, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_3 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave26d.c_Objects_descrobject_c_mappingproxy_check_mapping_L1264_fn, PyLean.CWP.CWave10b.c_Objects_abstract_c_PyMapping_Check_L2269_fn),
  (PyLean.CWP.CWave26d.c_Objects_descrobject_c_wrapperdescr_call_L536_fn, PyLean.CWP.CWave10b.c_Objects_abstract_c__PyObject_RealIsSubclass_L2806_fn),
  (PyLean.CWP.CWave27c.c_Objects_weakrefobject_c_proxy_iternext_L793_fn, PyLean.CWP.CWave10b.c_Objects_abstract_c_PyIter_Check_L2856_fn),
  (PyLean.CWP.CWave9c.c_Python_bltinmodule_c_builtin_isinstance_impl_L3130_fn, PyLean.CWP.CWave10b.c_Objects_abstract_c_PyObject_IsInstance_L2704_fn),
  (PyLean.CWP.CWave9c.c_Python_bltinmodule_c_builtin_issubclass_impl_L3158_fn, PyLean.CWP.CWave10b.c_Objects_abstract_c_PyObject_IsSubclass_L2792_fn),
  (PyLean.CWP.CWave21b.c_Python_hamt_c__PyHamt_Find_L2307_fn, PyLean.CWP.CWave10c.c_Python_hamt_c_hamt_find_L2291_fn),
  (PyLean.CWP.CWave21b.c_Python_hamt_c_hamt_tp_subscript_L2703_fn, PyLean.CWP.CWave10c.c_Python_hamt_c_hamt_find_L2291_fn),
  (PyLean.CWP.CWave21e.c_Python_context_c_context_new_empty_L489_fn, PyLean.CWP.CWave10c.c_Python_hamt_c__PyHamt_New_L2412_fn),
  (PyLean.CWP.CWave22a.c_Modules_faulthandler_c_faulthandler_dump_c_stack_L224_fn, PyLean.CWP.CWave10c.c_Python_fileutils_c__Py_write_noraise_L2081_fn),
  (PyLean.CWP.CWave25d.c_Python_hamt_c__PyHamt_Without_L2250_fn, PyLean.CWP.CWave10c.c_Python_hamt_c__PyHamt_New_L2412_fn),
  (PyLean.CWP.CWave25d.c_Python_hamt_c_hamt_py_get_L2750_fn, PyLean.CWP.CWave10c.c_Python_hamt_c_hamt_find_L2291_fn),
  (PyLean.CWP.CWave25d.c_Python_tracemalloc_c__PyMem_DumpFrame_L1287_fn, PyLean.CWP.CWave10c.c_Python_fileutils_c__Py_write_noraise_L2081_fn),
  (PyLean.CWP.CWave25f.c_Python_fileutils_c__Py_device_encoding_L79_fn, PyLean.CWP.CWave10c.c_Python_fileutils_c__Py_GetLocaleEncodingObject_L960_fn),
  (PyLean.CWP.CWave26g.c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_fn, PyLean.CWP.CWave10c.c_Python_fileutils_c__Py_write_noraise_L2081_fn),
  (PyLean.CWP.CWave27c.c_Python_traceback_c_write_thread_id_L1245_fn, PyLean.CWP.CWave10c.c_Python_fileutils_c__Py_write_noraise_L2081_fn),
  (PyLean.CWP.CWave27c.c_Python_traceback_c_write_thread_name_L1192_fn, PyLean.CWP.CWave10c.c_Python_fileutils_c__Py_write_noraise_L2081_fn),
  (PyLean.CWP.CWave27d.c_Modules_getpath_c_getpath_isdir_L174_fn, PyLean.CWP.CWave10c.c_Python_fileutils_c__Py_wstat_L1354_fn),
  (PyLean.CWP.CWave27d.c_Modules_getpath_c_getpath_isfile_L199_fn, PyLean.CWP.CWave10c.c_Python_fileutils_c__Py_wstat_L1354_fn),
  (PyLean.CWP.CWave27d.c_Modules_getpath_c_getpath_isxfile_L224_fn, PyLean.CWP.CWave10c.c_Python_fileutils_c__Py_wstat_L1354_fn),
  (PyLean.CWP.CWave27e.c_Modules__io_fileio_c__io_FileIO_write_impl_L927_fn, PyLean.CWP.CWave10c.c_Python_fileutils_c__Py_write_L2061_fn),
  (PyLean.CWP.CWave5c.c_Modules__localemodule_c__locale_getencoding_impl_L971_fn, PyLean.CWP.CWave10c.c_Python_fileutils_c__Py_GetLocaleEncodingObject_L960_fn),
  (PyLean.CWP.CWave7b.c_Python_marshal_c_getfilesize_L1841_fn, PyLean.CWP.CWave10c.c_Python_fileutils_c__Py_fstat_noraise_L1257_fn),
  (PyLean.CWP.CWave8b.c_Python_context_c__PyContext_NewHamtForTests_L106_fn, PyLean.CWP.CWave10c.c_Python_hamt_c__PyHamt_New_L2412_fn),
  (PyLean.CWP.CWave8c.c_Python_context_c__contextvars_Context_items_impl_L725_fn, PyLean.CWP.CWave10c.c_Python_hamt_c__PyHamt_NewIterItems_L2561_fn),
  (PyLean.CWP.CWave8c.c_Python_context_c__contextvars_Context_keys_impl_L742_fn, PyLean.CWP.CWave10c.c_Python_hamt_c__PyHamt_NewIterKeys_L2584_fn)
]
private theorem pchunk_3_ok : ∀ p ∈ pchunk_3, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_3, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_4 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave8c.c_Python_context_c__contextvars_Context_values_impl_L759_fn, PyLean.CWP.CWave10c.c_Python_hamt_c__PyHamt_NewIterValues_L2607_fn),
  (PyLean.CWP.CWave8c.c_Python_context_c_context_tp_iter_L593_fn, PyLean.CWP.CWave10c.c_Python_hamt_c__PyHamt_NewIterKeys_L2584_fn),
  (PyLean.CWP.CWave8c.c_Python_context_c_context_tp_len_L633_fn, PyLean.CWP.CWave10c.c_Python_hamt_c__PyHamt_Len_L2388_fn)
]
private theorem pchunk_4_ok : ∀ p ∈ pchunk_4, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_4, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl <;> rfl

def shardPairs : List (CFunc × CFunc) := pchunk_0 ++ (pchunk_1 ++ (pchunk_2 ++ (pchunk_3 ++ (pchunk_4))))
def shard1_link_count : Nat := shardPairs.length
def shard1_link_spec : Prop := ∀ p ∈ shardPairs, linkPairValid p.1 p.2 = true
theorem shard1_link_thm : shard1_link_spec := by
  intro p h
  simp only [shardPairs, List.mem_append] at h
  rcases h with h0 | h1 | h2 | h3 | h4
  · exact pchunk_0_ok p h0
  · exact pchunk_1_ok p h1
  · exact pchunk_2_ok p h2
  · exact pchunk_3_ok p h3
  · exact pchunk_4_ok p h4

def entries : List Entry := [
  { id := "t2-clink-certs-shard-1"
    pyFile := "CWave10a"
    pyFns := ["linkPairValid_shard_1"]
    statement := "All 103 caller-callee pairs in CLinkCerts1 satisfy linkPairValid (and hence linkPairValid_resolves)"
    source := "lean/PyLean/Tier2/CLinkCerts1.lean"
    status := .proven
    prop := ``shard1_link_spec
    thm := some ``shard1_link_thm }
]

end PyLean.Tier2.CLinkCerts1
