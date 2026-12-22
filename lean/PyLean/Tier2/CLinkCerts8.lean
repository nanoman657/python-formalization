import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.Tier2.CLoopScale
import PyLean.CWP.CWave12f
import PyLean.CWP.CWave23f
import PyLean.CWP.CWave23g
import PyLean.CWP.CWave23h
import PyLean.CWP.CWave24a
import PyLean.CWP.CWave24b
import PyLean.CWP.CWave24c
import PyLean.CWP.CWave24e
import PyLean.CWP.CWave24f
import PyLean.CWP.CWave24g
import PyLean.CWP.CWave24h
import PyLean.CWP.CWave25a
import PyLean.CWP.CWave25b
import PyLean.CWP.CWave25c
import PyLean.CWP.CWave25d
import PyLean.CWP.CWave25e
import PyLean.CWP.CWave25f
import PyLean.CWP.CWave25g
import PyLean.CWP.CWave25h
import PyLean.CWP.CWave26a
import PyLean.CWP.CWave26b

/-!
PyLean.Tier2.CLinkCerts8 — Verified Cross-File `CWave` Caller-Callee `EnvLink` Pairs (Shard 8).
Certifies 120 pairs across 21 `CWave` modules via `linkPairValid`.
-/

namespace PyLean.Tier2.CLinkCerts8

open PyLean.Registry PyLean.CWP PyLean.Tier2.CLoopScale

private def pchunk_0 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave23f.c_Modules__ctypes__ctypes_c_PyCPointerType_set_type_impl_L1345_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23f.c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23f.c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_set_impl_L1488_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23f.c_Modules__ctypes__ctypes_c__ctypes_Simple_value_set_impl_L5422_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23f.c_Modules__pickle_c__Pickler_SetProtocol_L1183_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave23f.c_Modules__pickle_c_load_get_L6539_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave23f.c_Modules__pickle_c_load_long_binput_L6751_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23f.c_Modules__pickle_c_load_persid_L6438_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave23f.c_Modules__pickle_c_load_persid_L6438_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23g.c_Modules__pickle_c__pickle_Unpickler_load_impl_L7384_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23g.c_Modules__pickle_c_load_float_L5737_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave23g.c_Modules__pickle_c_load_float_L5737_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23g.c_Modules__pickle_c_load_next_buffer_L5961_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave23g.c_Modules__pickle_c_load_next_buffer_L5961_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave23h.c_Python_flowgraph_c_maybe_instr_make_load_smallint_L1435_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave24a.c_Python_import_c_PyImport_AddModuleObject_L455_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave24a.c_Python_import_c_PyImport_AddModuleObject_L455_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24a.c_Python_import_c_PyImport_ReloadModule_L4604_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave24a.c_Python_import_c_PyImport_SetLazyImportsFilter_L4931_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24a.c_Python_import_c_PyState_AddModule_L670_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave24a.c_Python_import_c_remove_module_L510_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_ChainExceptions1_L733_fn),
  (PyLean.CWP.CWave24a.c_Python_import_c_remove_module_L510_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_Clear_L549_fn),
  (PyLean.CWP.CWave24a.c_Python_import_c_remove_module_L510_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_ExceptionMatches_L374_fn),
  (PyLean.CWP.CWave24a.c_Python_import_c_remove_module_L510_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave24b.c_Modules__interpchannelsmodule_c_channel_id_converter_L2313_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn)
]
private theorem pchunk_0_ok : ∀ p ∈ pchunk_0, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_0, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_1 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave24b.c_Modules__interpchannelsmodule_c_channelsmod__register_end_types_L3501_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24b.c_Modules__interpchannelsmodule_c_newchannelid_L2347_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave24c.c_Modules__decimal__decimal_c_PyDecType_FromLongExact_L2561_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24c.c_Modules__decimal__decimal_c_PyDecType_FromLong_L2534_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24c.c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24c.c_Modules__decimal__decimal_c__decimal_Context_is_canonical_impl_L6963_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24c.c_Modules__decimal__decimal_c__decimal_Decimal_number_class_impl_L5311_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24c.c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24c.c_Modules__decimal__decimal_c_dec_new_impl_L3280_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24c.c_Modules__decimal__decimal_c_dict_get_item_string_L3680_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave24c.c_Modules__decimal__decimal_c_multiply_by_denominator_L3410_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24e.c_Modules__elementtree_c__elementtree_Element_get_impl_L1453_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave24e.c_Modules__elementtree_c__elementtree_XMLParser_close_impl_L3970_fn, PyLean.CWP.CWave12f.c_Modules__elementtree_c_treebuilder_done_L3065_fn),
  (PyLean.CWP.CWave24e.c_Modules__elementtree_c_element_attrib_setter_L2127_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24e.c_Modules__elementtree_c_expat_data_handler_L3391_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave24e.c_Modules__elementtree_c_expat_end_handler_L3420_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave24e.c_Modules__elementtree_c_expat_parse_L3918_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave24e.c_Python_crossinterp_c__PyPickle_GetXIData_L806_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave24e.c_Python_crossinterp_c__PyPickle_LoadFromXIData_L771_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave24e.c_Python_crossinterp_c__copy_string_obj_raw_L1089_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24e.c_Python_crossinterp_c__sharedns_alloc_L2300_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave24e.c_Python_crossinterp_c__sharedns_alloc_L2300_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24e.c_Python_crossinterp_c__xidata_release_L1035_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave24e.c_Python_crossinterp_c_restore_main_L228_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave24e.c_Python_crossinterp_c_sync_module_capture_exc_L93_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn)
]
private theorem pchunk_1_ok : ∀ p ∈ pchunk_1, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_1, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_2 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave24f.c_Modules__sqlite_connection_c_autocommit_converter_L97_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave24f.c_Modules__sqlite_connection_c_autocommit_converter_L97_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24f.c_Modules__sqlite_connection_c_isolation_level_converter_L72_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24f.c_Python_instrumentation_c_monitoring_use_tool_id_impl_L2194_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_authorizer_callback_L1445_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_connection_set_row_factory_L573_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_connection_set_text_factory_L593_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_pysqlite_connection_exit_impl_L2413_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_pysqlite_connection_exit_impl_L2413_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_ChainExceptions1_L733_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_pysqlite_connection_set_isolation_level_L1825_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_setconfig_impl_L2555_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24g.c_Modules__sqlite_connection_c_value_callback_L1299_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave24g.c_Python_symtable_c__PyST_GetSymbol_L538_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave24g.c_Python_symtable_c__PyST_GetSymbol_L538_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24g.c_Python_symtable_c_check_name_L1621_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24h.c_Objects_dictobject_c_PyObject_GenericGetDict_L8058_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave24h.c_Objects_dictobject_c__PyDict_SetItem_LockHeld_L7361_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave25a.c_Objects_setobject_c_set_discard_impl_L2681_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave25a.c_Objects_setobject_c_set_discard_impl_L2681_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave25a.c_Python_specialize_c_unspecialize_L377_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave25b.c_Python_pystate_c__Py_CheckMainModule_L1236_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave25b.c_Python_pystate_c__Py_GetMainModule_L1219_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn)
]
private theorem pchunk_2_ok : ∀ p ∈ pchunk_2, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_2, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_3 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave25c.c_Python_ceval_c__PyEval_GetIter_L1131_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave25c.c_Python_ceval_c_set_globals_builtins_L2797_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave25c.c_Python_sysmodule_c_PySys_GetAttr_L80_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave25d.c_Python_optimizer_c_write_str_L2067_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave25d.c_Python_sysmodule_c_PySys_GetObject_L149_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave25d.c_Python_sysmodule_c_PySys_HasWarnOptions_L3258_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave25d.c_Python_sysmodule_c_PySys_ResetWarnOptions_L3188_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave25d.c_Python_sysmodule_c_sys_format_L4687_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_Clear_L549_fn),
  (PyLean.CWP.CWave25d.c_Python_sysmodule_c_sys_format_L4687_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave25d.c_Python_sysmodule_c_sys_getsizeof_L1983_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_Clear_L549_fn),
  (PyLean.CWP.CWave25d.c_Python_sysmodule_c_sys_getsizeof_L1983_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_ExceptionMatches_L374_fn),
  (PyLean.CWP.CWave25e.c_Modules__interpqueuesmodule_c__queueobj_shared_L1384_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave25e.c_Modules__interpqueuesmodule_c__queues_incref_L977_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave25e.c_Modules__interpqueuesmodule_c_queue_get_L1171_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave25e.c_Objects_frameobject_c_framelocalsproxy_new_L421_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PyMapping_GetOptionalItem_L209_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PyMapping_GetOptionalItem_L209_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PyObject_AsWriteBuffer_L410_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PySequence_Fast_L2104_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_ExceptionMatches_L374_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_PySequence_Fast_L2104_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave25f.c_Objects_abstract_c_method_output_as_list_L2433_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_ExceptionMatches_L374_fn),
  (PyLean.CWP.CWave25f.c_Python_bltinmodule_c_builtin_vars_L2778_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave25g.c_Modules__io_textio_c_incrementalnewlinedecoder_newlines_get_L639_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave25g.c_Modules__sre_sre_c__sre_SRE_Pattern_fullmatch_impl_L827_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave25g.c_Modules__sre_sre_c__sre_SRE_Pattern_prefixmatch_impl_L782_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn)
]
private theorem pchunk_3_ok : ∀ p ∈ pchunk_3, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_3, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_4 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave25g.c_Modules__sre_sre_c__sre_SRE_Pattern_search_impl_L875_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave25g.c_Modules__sre_sre_c__validate_L2255_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave25g.c_Modules__sre_sre_c_getstring_L502_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave25g.c_Modules_pyexpat_c_string_intern_L330_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave25g.c_Python_bltinmodule_c_builtin_chr_L790_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave25g.c_Python_bltinmodule_c_builtin_iter_L1898_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave25g.c_Python_bltinmodule_c_builtin_round_impl_L2695_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave25h.c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave25h.c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26a.c_Modules_unicodedata_c_unicodedata_UCD_lookup_impl_L1739_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26b.c_Objects_funcobject_c_PyFunction_SetAnnotations_L596_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26b.c_Objects_funcobject_c_PyFunction_SetDefaults_L422_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26b.c_Objects_funcobject_c_PyFunction_SetKwDefaults_L471_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26b.c_Objects_funcobject_c_descriptor_set_wrapped_attribute_L1442_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave26b.c_Objects_funcobject_c_descriptor_set_wrapped_attribute_L1442_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave26b.c_Objects_funcobject_c_func_set_name_L716_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26b.c_Objects_funcobject_c_func_set_qualname_L743_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26b.c_Objects_funcobject_c_function___annotate___set_impl_L934_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26b.c_Objects_funcobject_c_function___annotations___set_impl_L989_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave26b.c_Objects_funcobject_c_function___type_params___set_impl_L1035_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn)
]
private theorem pchunk_4_ok : ∀ p ∈ pchunk_4, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_4, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

def shardPairs : List (CFunc × CFunc) := pchunk_0 ++ (pchunk_1 ++ (pchunk_2 ++ (pchunk_3 ++ (pchunk_4))))
def shard8_link_count : Nat := shardPairs.length
def shard8_link_spec : Prop := ∀ p ∈ shardPairs, linkPairValid p.1 p.2 = true
theorem shard8_link_thm : shard8_link_spec := by
  intro p h
  simp only [shardPairs, List.mem_append] at h
  rcases h with h0 | h1 | h2 | h3 | h4
  · exact pchunk_0_ok p h0
  · exact pchunk_1_ok p h1
  · exact pchunk_2_ok p h2
  · exact pchunk_3_ok p h3
  · exact pchunk_4_ok p h4

def entries : List Entry := [
  { id := "t2-clink-certs-shard-8"
    pyFile := "CWave12f"
    pyFns := ["linkPairValid_shard_8"]
    statement := "All 120 caller-callee pairs in CLinkCerts8 satisfy linkPairValid (and hence linkPairValid_resolves)"
    source := "lean/PyLean/Tier2/CLinkCerts8.lean"
    status := .proven
    prop := ``shard8_link_spec
    thm := some ``shard8_link_thm }
]

end PyLean.Tier2.CLinkCerts8
