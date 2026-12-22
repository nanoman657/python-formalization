import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.Tier2.CLoopScale
import PyLean.CWP.CWave12b
import PyLean.CWP.CWave12c
import PyLean.CWP.CWave12d
import PyLean.CWP.CWave12e
import PyLean.CWP.CWave12f
import PyLean.CWP.CWave12g
import PyLean.CWP.CWave13a
import PyLean.CWP.CWave13b
import PyLean.CWP.CWave13d
import PyLean.CWP.CWave14a
import PyLean.CWP.CWave14b
import PyLean.CWP.CWave14c
import PyLean.CWP.CWave14d
import PyLean.CWP.CWave14e
import PyLean.CWP.CWave15a
import PyLean.CWP.CWave15c
import PyLean.CWP.CWave16a
import PyLean.CWP.CWave16b
import PyLean.CWP.CWave16c
import PyLean.CWP.CWave16d
import PyLean.CWP.CWave16e
import PyLean.CWP.CWave18a
import PyLean.CWP.CWave18b
import PyLean.CWP.CWave18c
import PyLean.CWP.CWave19a
import PyLean.CWP.CWave19b
import PyLean.CWP.CWave19d
import PyLean.CWP.CWave19f
import PyLean.CWP.CWave19g
import PyLean.CWP.CWave1a
import PyLean.CWP.CWave1b
import PyLean.CWP.CWave20a
import PyLean.CWP.CWave20b
import PyLean.CWP.CWave20c

/-!
PyLean.Tier2.CLinkCerts6 — Verified Cross-File `CWave` Caller-Callee `EnvLink` Pairs (Shard 6).
Certifies 120 pairs across 34 `CWave` modules via `linkPairValid`.
-/

namespace PyLean.Tier2.CLinkCerts6

open PyLean.Registry PyLean.CWP PyLean.Tier2.CLoopScale

private def pchunk_0 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave12b.c_Objects_typevarobject_c_paramspec_mro_entries_L1421_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12b.c_Objects_typevarobject_c_typealias_subscript_L2134_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12b.c_Objects_typevarobject_c_typevartuple_impl_L1617_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12b.c_Objects_typevarobject_c_typevartuple_mro_entries_L1706_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12b.c_Objects_typevarobject_c_typevartuple_typing_subst_impl_L1649_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12b.c_Python_pystate_c__PyErr_SetInterpreterAlreadyRunning_L1113_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12c.c_Python_pystate_c_PyInterpreterGuard_FromCurrent_L3464_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12d.c_Modules__asynciomodule_c_TaskStepMethWrapper_call_L2098_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12d.c_Modules__asynciomodule_c__asyncio_Future__log_traceback_set_impl_L1432_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12d.c_Modules__asynciomodule_c__asyncio_Task_set_exception_impl_L2774_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12d.c_Modules__asynciomodule_c__asyncio_Task_set_result_impl_L2758_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12d.c_Modules__asynciomodule_c_future_ensure_alive_L409_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12e.c_Modules__asynciomodule_c_gen_status_from_result_L3053_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave12e.c_Modules__elementtree_c__check_xmlparser_L3906_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12e.c_Modules__elementtree_c_element_tag_setter_L2100_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12e.c_Modules__elementtree_c_element_tail_setter_L2118_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12e.c_Modules__elementtree_c_element_text_setter_L2109_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave12e.c_Modules__elementtree_c_ignore_attribute_error_L3701_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave12e.c_Modules__elementtree_c_ignore_attribute_error_L3701_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave12g.c_Python_errors_c_PyErr_BadArgument_L804_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave12g.c_Python_errors_c_PyErr_BadInternalCall_L1208_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave12g.c_Python_errors_c_PyErr_ProgramText_L2047_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave12g.c_Python_errors_c__PyErr_FormatV_L1219_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_Clear_L549_fn),
  (PyLean.CWP.CWave12g.c_Python_errors_c__PyErr_SetModuleNotFoundError_L1173_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave13a.c_Python_sysmodule_c_sys_setswitchinterval_impl_L1315_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn)
]
private theorem pchunk_0_ok : ∀ p ∈ pchunk_0, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_0, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_1 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave13b.c_Python_sysmodule_c_PySys_AddWarnOptionUnicode_L3225_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_Clear_L549_fn),
  (PyLean.CWP.CWave13b.c_Python_sysmodule_c_PySys_AddXOption_L3348_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_Clear_L549_fn),
  (PyLean.CWP.CWave13d.c_Python_instrumentation_c_exception_event_setup_L2834_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave14a.c_Modules__decimal__decimal_c_dotsep_as_utf8_L3656_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave14b.c_Python_crossinterp_c__PyMarshal_GetXIData_L865_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave14b.c_Python_crossinterp_c__check_xidata_L448_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave14b.c_Python_crossinterp_c__sharednsitem_copy_from_ns_L2171_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave14c.c_Python_crossinterp_c__PyXI_GetMainNamespace_L2970_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave14c.c_Python_crossinterp_c__propagate_not_shareable_error_L2648_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave14d.c_Modules__pickle_c__Unpickler_LeaveFrame_L1280_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave14d.c_Modules__pickle_c_bad_readline_L1261_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave14e.c_Modules__pickle_c__pickle_Unpickler_persistent_load_impl_L7359_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave15a.c_Python_import_c_PyState_RemoveModule_L700_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave15a.c_Python_import_c__PyState_AddModule_L652_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave15c.c_Modules__ctypes__ctypes_c_Pointer_set_contents_L5762_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave15c.c_Modules__ctypes__ctypes_c_PyCData_nohash_L3145_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave15c.c_Modules__ctypes__ctypes_c_PyCData_set_L3547_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave15c.c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_set_impl_L3670_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave16a.c_Objects_typeobject_c_type_init_L4175_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave16b.c_Objects_typeobject_c_PyType_Unwatch_L1154_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave16b.c_Objects_typeobject_c_PyType_Watch_L1134_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave16b.c_Objects_typeobject_c_check_pow_args_L9928_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave16b.c_Objects_typeobject_c_wrap_inquirypred_L9971_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave16b.c_Objects_typeobject_c_wrap_lenfunc_L9957_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave16c.c_Objects_typeobject_c_slot_tp_richcompare_L11172_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn)
]
private theorem pchunk_1_ok : ∀ p ∈ pchunk_1, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_1, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_2 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave16c.c_Objects_typeobject_c_wrap_hashfunc_L10319_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave16c.c_Objects_typeobject_c_wrap_next_L10380_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave16c.c_Objects_typeobject_c_wrap_next_L10380_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetNone_L285_fn),
  (PyLean.CWP.CWave16c.c_Objects_unicodeobject_c_PyUnicode_FromStringAndSize_L2024_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave16c.c_Objects_unicodeobject_c_PyUnicode_FromString_L2043_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave16c.c_Objects_unicodeobject_c_unicode_check_modifiable_L1374_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave16d.c_Objects_unicodeobject_c_PyUnicode_FromOrdinal_L3436_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave16d.c_Objects_unicodeobject_c_PyUnicode_GetSize_L4213_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave16d.c_Objects_unicodeobject_c__PyUnicode_AsUTF8NoNUL_L4194_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave16d.c_Objects_unicodeobject_c_unicode_index_impl_L11759_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave16e.c_Objects_unicodeobject_c_unicode_rindex_impl_L12830_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave16e.c_Python_Python_ast_c_obj2ast_identifier_L6056_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave16e.c_Python_Python_ast_c_obj2ast_string_L6065_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave18a.c_Modules__ctypes_cfield_c_O_get_L1019_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave18a.c_Modules__ctypes_cfield_c_O_get_L1019_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave18a.c_Modules__ctypes_cfield_c_P_set_L1404_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave18a.c_Modules__ctypes_cfield_c_P_set_L1404_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave18a.c_Modules__ctypes_cfield_c_d_set_L741_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave18a.c_Modules__ctypes_cfield_c_d_set_sw_L925_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave18a.c_Modules__ctypes_cfield_c_f_set_L956_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave18a.c_Modules__ctypes_cfield_c_f_set_sw_L978_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave18a.c_Modules__ctypes_cfield_c_g_set_L718_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave18b.c_Python_compile_c__PyAST_Compile_L1528_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave18b.c_Python_specialize_c_specialize_L363_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave18c.c_Modules__zstd_compressor_c__zstd_ZstdCompressor_flush_impl_L679_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn)
]
private theorem pchunk_2_ok : ∀ p ∈ pchunk_2, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_2, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_3 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave19a.c_Objects_typeobject_c_check_num_args_L9912_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave19a.c_Objects_typeobject_c_subtype_getweakref_L4109_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave19a.c_Objects_typeobject_c_valid_identifier_L4158_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave19a.c_Objects_typeobject_c_wrap_objobjargproc_L10187_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave19b.c_Objects_dictobject_c_PyDict_Unwatch_L8187_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave19b.c_Objects_dictobject_c_PyDict_Watch_L8171_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave19b.c_Objects_typeobject_c_slot_am_generic_L11593_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave19d.c_Objects_codeobject_c_hash_const_L3197_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave19f.c_Python_import_c_get_core_module_dict_L1742_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave19f.c_Python_import_c_get_importtime_name_L299_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave19f.c_Python_import_c_get_importtime_name_L299_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave19f.c_Python_import_c_get_modules_dict_L214_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_SetString_L293_fn),
  (PyLean.CWP.CWave19f.c_Python_import_c_unmarshal_frozen_code_L3248_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave19g.c_Modules__ctypes__ctypes_c_CDataType_from_address_impl_L825_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave19g.c_Modules__ctypes__ctypes_c_CDataType_from_address_impl_L825_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave19g.c_Modules__ctypes__ctypes_c_Pointer_new_L5794_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave19g.c_Python_import_c__imp__override_multi_interp_extensions_check_impl_L5393_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave19g.c_Python_import_c__imp_release_lock_impl_L5031_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave19g.c_Python_import_c_switch_back_from_main_interpreter_L1713_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave19g.c_Python_import_c_switch_back_from_main_interpreter_L1713_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_ExceptionMatches_L381_fn),
  (PyLean.CWP.CWave19g.c_Python_import_c_switch_back_from_main_interpreter_L1713_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave1a.c_Objects_dictobject_c__PyDictKeys_StringLookupSplit_L1297_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave1a.c_Objects_dictobject_c__PyDict_SetItem_KnownHash_L2840_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave1a.c_Objects_dictobject_c_dict_unhashable_type_L2442_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave1b.c_Modules__queuemodule_c_empty_error_L345_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetNone_L285_fn)
]
private theorem pchunk_3_ok : ∀ p ∈ pchunk_3, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_3, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

private def pchunk_4 : List (CFunc × CFunc) := [
  (PyLean.CWP.CWave20a.c_Modules__decimal__decimal_c_runtime_error_int_L395_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave20a.c_Modules__decimal__decimal_c_runtime_error_ptr_L404_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave20a.c_Modules__decimal__decimal_c_type_error_int_L388_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave20a.c_Modules__decimal__decimal_c_value_error_ptr_L381_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave20a.c_Modules__interpchannelsmodule_c_wait_for_lock_L204_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave20a.c_Modules__interpchannelsmodule_c_wait_for_lock_L204_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave20a.c_Python_crossinterp_c__PyMarshal_ReadObjectFromXIData_L848_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave20a.c_Python_crossinterp_c__release_xid_data_L1204_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave20a.c_Python_crossinterp_c__release_xid_data_L1204_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_GetRaisedException_L517_fn),
  (PyLean.CWP.CWave20a.c_Python_crossinterp_c__set_pickle_xid_context_L748_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave20a.c_Python_crossinterp_c_xi_error_resolve_current_exc_L1937_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_GetRaisedException_L510_fn),
  (PyLean.CWP.CWave20a.c_Python_crossinterp_c_xi_error_set_exc_L1989_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Clear_L556_fn),
  (PyLean.CWP.CWave20a.c_Python_crossinterp_c_xi_error_set_exc_L1989_fn, PyLean.CWP.CWave12f.c_Python_errors_c__PyErr_ExceptionMatches_L374_fn),
  (PyLean.CWP.CWave20b.c_Modules__decimal__decimal_c__decimal_Context_canonical_impl_L7021_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave20b.c_Modules__decimal__decimal_c__decimal_Decimal___complex___impl_L5754_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave20b.c_Modules__decimal__decimal_c_sequence_as_tuple_L2765_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave20b.c_Modules__decimal__decimal_c_value_error_int_L374_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave20b.c_Modules__pickle_c_pickler_get_optional_attr_L4854_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_Occurred_L321_fn),
  (PyLean.CWP.CWave20b.c_Objects_unicodeobject_c_PyUnicode_FromKindAndData_L2334_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn),
  (PyLean.CWP.CWave20c.c_Modules__pickle_c__Pickler_SetOutputStream_L1212_fn, PyLean.CWP.CWave12f.c_Python_errors_c_PyErr_SetString_L304_fn)
]
private theorem pchunk_4_ok : ∀ p ∈ pchunk_4, linkPairValid p.1 p.2 = true := by
  intro p h
  simp only [pchunk_4, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

def shardPairs : List (CFunc × CFunc) := pchunk_0 ++ (pchunk_1 ++ (pchunk_2 ++ (pchunk_3 ++ (pchunk_4))))
def shard6_link_count : Nat := shardPairs.length
def shard6_link_spec : Prop := ∀ p ∈ shardPairs, linkPairValid p.1 p.2 = true
theorem shard6_link_thm : shard6_link_spec := by
  intro p h
  simp only [shardPairs, List.mem_append] at h
  rcases h with h0 | h1 | h2 | h3 | h4
  · exact pchunk_0_ok p h0
  · exact pchunk_1_ok p h1
  · exact pchunk_2_ok p h2
  · exact pchunk_3_ok p h3
  · exact pchunk_4_ok p h4

def entries : List Entry := [
  { id := "t2-clink-certs-shard-6"
    pyFile := "CWave12b"
    pyFns := ["linkPairValid_shard_6"]
    statement := "All 120 caller-callee pairs in CLinkCerts6 satisfy linkPairValid (and hence linkPairValid_resolves)"
    source := "lean/PyLean/Tier2/CLinkCerts6.lean"
    status := .proven
    prop := ``shard6_link_spec
    thm := some ``shard6_link_thm }
]

end PyLean.Tier2.CLinkCerts6
