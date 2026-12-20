import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 17 (Wave17aq): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave17aq

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w17aq_Lib_sysconfig___init___py__init_config_vars_code : Code :=
{
  name := "_init_config_vars"
  qualname := "_init_config_vars"
  flags := 3
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 8
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "", .str "posix", .str "_PYTHON_PROJECT_BASE", .str "host_prefix", .str "host_exec_prefix", .str "ABIFLAGS", .str "prefix", .str "exec_prefix", .str "py_version", .str "py_version_short", .str "py_version_nodot", .str "installed_base", .str "base", .str "installed_platbase", .str "platbase", .str "projectbase", .str "platlibdir", .str "implementation", .str "implementation_lower", .str "abiflags", .str ".", .str "py_version_nodot_plat", .str "nt", .str "VPATH", .str "userbase", .str "Py_GIL_DISABLED", .str "t", .str "abi_thread", .str "srcdir", .str "darwin"]
  names := #["_CONFIG_VARS", "os", "path", "normpath", "sys", "prefix", "exec_prefix", "_BASE_PREFIX", "_BASE_EXEC_PREFIX", "abiflags", "AttributeError", "name", "_init_posix", "environ", "_PY_VERSION", "_PY_VERSION_SHORT", "_PY_VERSION_SHORT_NO_DOT", "_PROJECT_BASE", "platlibdir", "_get_implementation", "lower", "winver", "replace", "_init_non_posix", "_vpath", "_HAS_USER_BASE", "_getuserbase", "get", "_PYTHON_BUILD", "dirname", "get_makefile_filename", "join", "_safe_realpath", "platform", "_osx_support", "customize_config_vars", "_CONFIG_VARS_INITIALIZED"]
  localsplusnames := #["prefix", "exec_prefix", "base_prefix", "base_exec_prefix", "abiflags", "srcdir", "base", "_osx_support"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .STORE_GLOBAL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 102 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 66 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 9 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 10 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 11 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 12 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 13 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 14 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 15 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 16 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 17 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 18 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 19 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 45 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 20 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 21 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 22 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 47 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 23 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 24 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 25 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 26 }, { op := .JUMP_FORWARD, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 27 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 28 }, { op := .LOAD_GLOBAL, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 123 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 56 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 59 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 61 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 63 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 101 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .JUMP_FORWARD, arg := 39 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 59 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 61 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 65 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 28 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 66 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 29 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 138 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_ATTR, arg := 71 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .STORE_GLOBAL, arg := 36 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .STORE_FAST, arg := 4 }, { op := .POP_EXCEPT, arg := 0 }, { op := .EXTENDED_ARG, arg := 2 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 215 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 21 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .EXTENDED_ARG, arg := 1 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 150 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 43, 16, 77, 2, 0, 198, 48, 39, 77, 22, 0, 205, 2, 13, 77, 19, 3, 205, 18, 1, 77, 19, 3, 205, 22, 20, 77, 46, 3, 205, 45, 1, 77, 46, 3]
}

def w17aq_Lib_sysconfig___init___py__init_config_vars_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt6 : Rt) (mp1 ev5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_sysconfig___init___py__init_config_vars_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    ((dictSetStr f.globals "_CONFIG_VARS" (mp1) : RM Unit) (rt3) = .ok () rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "os" r = .error (.exc ev5) { r with rt := rt6 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 4 } (ev5) (rt6))

theorem w17aq_Lib_sysconfig___init___py__init_config_vars_wp : w17aq_Lib_sysconfig___init___py__init_config_vars_spec := by
  unfold w17aq_Lib_sysconfig___init___py__init_config_vars_spec
  intros
  bytecode_wp


def w17aq_Lib_sysconfig___init___py_get_config_vars_code : Code :=
{
  name := "get_config_vars"
  qualname := "get_config_vars"
  flags := 67108871
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "With no arguments, return a dictionary of all configuration\nvariables relevant for the current platform.\n\nOn Unix, this means every variable defined in Python's installed Makefile;\nOn Windows it's a much smaller set.\n\nWith arguments, return a list of values that result from looking up\neach argument in the configuration variable dictionary.\n", .str "prefix", .str "exec_prefix"]
  names := #["_CONFIG_VARS_INITIALIZED", "os", "path", "normpath", "sys", "prefix", "exec_prefix", "_CONFIG_VARS", "_CONFIG_VARS_LOCK", "_init_config_vars", "append", "get"]
  localsplusnames := #["args", "prefix", "exec_prefix", "vals", "name"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 164 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .STORE_GLOBAL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 42 }, { op := .JUMP_FORWARD, arg := 41 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 51 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 80 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 99 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[194, 26, 13, 68, 26, 5, 194, 63, 19, 68, 45, 5, 196, 26, 11, 68, 42, 9, 196, 45, 11, 68, 61, 9]
}

def w17aq_Lib_sysconfig___init___py_get_config_vars_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_sysconfig___init___py_get_config_vars_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_CONFIG_VARS_INITIALIZED" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt9 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt27 rt28 : Rt) (g1 g5 sm7 sself8 sm10 sself11 call13 g15 g17 call19 call21 arg0 it25 idx26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_sysconfig___init___py_get_config_vars_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_CONFIG_VARS_INITIALIZED" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_CONFIG_VARS_LOCK" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.lookupSpecial ctx (g5) (specialName 1) (rt6) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (g5) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_CONFIG_VARS" r = .ok g15 { r with rt := rt16 }) →
    (g15 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "_init_config_vars" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) []) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (methodParts (sm7) (rt20) = .ok none (rt20)) →
    (isFunction (sm7) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg0) (rt22) = .ok true rt24) →
    (3 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ rt24 with heap := (rt24).heap.push (.list ([] : List Val).toArray) }) = .ok [it25, idx26] rt27) →
    (∀ e, (virtualNext e (it25) (idx26) : RM (Option (Val × Val))) (rt27) = .ok none rt28) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (.ref (rt24).heap.size) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt9 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 : Rt) (g1 g5 sm7 sself8 sm10 sself11 call13 g15 g17 call19 call21 arg0 g25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_sysconfig___init___py_get_config_vars_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_CONFIG_VARS_INITIALIZED" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_CONFIG_VARS_LOCK" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.lookupSpecial ctx (g5) (specialName 1) (rt6) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (g5) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_CONFIG_VARS" r = .ok g15 { r with rt := rt16 }) →
    (g15 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "_init_config_vars" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) []) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (methodParts (sm7) (rt20) = .ok none (rt20)) →
    (isFunction (sm7) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg0) (rt22) = .ok false rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "_CONFIG_VARS" r = .ok g25 { r with rt := rt26 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (g25) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt9 rt12 rt14 rt16 rt18 rt20 rt23 rt24 : Rt) (g1 g5 sm7 sself8 sm10 sself11 call13 g15 call17 arg0 it21 idx22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_sysconfig___init___py_get_config_vars_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_CONFIG_VARS_INITIALIZED" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_CONFIG_VARS_LOCK" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.lookupSpecial ctx (g5) (specialName 1) (rt6) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (g5) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_CONFIG_VARS" r = .ok g15 { r with rt := rt16 }) →
    (g15 ≠ .none) →
    (methodParts (sm7) (rt16) = .ok none (rt16)) →
    (isFunction (sm7) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg0) (rt18) = .ok true rt20) →
    (3 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ rt20 with heap := (rt20).heap.push (.list ([] : List Val).toArray) }) = .ok [it21, idx22] rt23) →
    (∀ e, (virtualNext e (it21) (idx22) : RM (Option (Val × Val))) (rt23) = .ok none rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.ref (rt20).heap.size) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt9 rt12 rt14 rt16 rt18 rt20 rt22 : Rt) (g1 g5 sm7 sself8 sm10 sself11 call13 g15 call17 arg0 g21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_sysconfig___init___py_get_config_vars_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_CONFIG_VARS_INITIALIZED" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_CONFIG_VARS_LOCK" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.lookupSpecial ctx (g5) (specialName 1) (rt6) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (g5) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_CONFIG_VARS" r = .ok g15 { r with rt := rt16 }) →
    (g15 ≠ .none) →
    (methodParts (sm7) (rt16) = .ok none (rt16)) →
    (isFunction (sm7) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg0) (rt18) = .ok false rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "_CONFIG_VARS" r = .ok g21 { r with rt := rt22 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (g21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt9 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt27 rt30 rt31 rt35 rt36 rt40 rt42 rt43 : Rt) (g1 g5 sm7 sself8 sm10 sself11 call13 g15 g17 call19 call21 arg0 it25 idx26 item28 idx29 m32 self33 g34 m37 self38 call39 call41 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_sysconfig___init___py_get_config_vars_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_CONFIG_VARS_INITIALIZED" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_CONFIG_VARS_LOCK" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.lookupSpecial ctx (g5) (specialName 1) (rt6) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (g5) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_CONFIG_VARS" r = .ok g15 { r with rt := rt16 }) →
    (g15 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "_init_config_vars" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) []) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (methodParts (sm7) (rt20) = .ok none (rt20)) →
    (isFunction (sm7) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg0) (rt22) = .ok true rt24) →
    (3 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ rt24 with heap := (rt24).heap.push (.list ([] : List Val).toArray) }) = .ok [it25, idx26] rt27) →
    (∀ e, (virtualNext e (it25) (idx26) : RM (Option (Val × Val))) (rt27) = .ok (some (item28, idx29)) rt30) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (.ref (rt24).heap.size) "append" (rt30) = .ok (m32, self33) rt31) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "_CONFIG_VARS" r = .ok g34 { r with rt := rt35 }) →
    (∀ ctx, om.getMethod ctx (g34) "get" (rt35) = .ok (m37, self38) rt36) →
    (methodParts (m37) (rt36) = .ok none (rt36)) →
    (isFunction (m37) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m37) (withSelf (self38) [item28]) [] (rt36) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (methodParts (m32) (rt40) = .ok none (rt40)) →
    (isFunction (m32) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [call39]) [] (rt40) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    ((rt42).pendingExc = .null) →
    (∀ e, (virtualNext e (it25) (idx29) : RM (Option (Val × Val))) (rt42) = .ok none rt43) →
    ∀ fuel : Nat, evalFrame P om (fuel + 47) f none rt = .ok (.ref (rt24).heap.size) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt9 rt12 rt14 rt16 rt18 rt20 rt23 rt26 rt27 rt31 rt32 rt36 rt38 rt39 : Rt) (g1 g5 sm7 sself8 sm10 sself11 call13 g15 call17 arg0 it21 idx22 item24 idx25 m28 self29 g30 m33 self34 call35 call37 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_sysconfig___init___py_get_config_vars_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_CONFIG_VARS_INITIALIZED" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_CONFIG_VARS_LOCK" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.lookupSpecial ctx (g5) (specialName 1) (rt6) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (g5) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_CONFIG_VARS" r = .ok g15 { r with rt := rt16 }) →
    (g15 ≠ .none) →
    (methodParts (sm7) (rt16) = .ok none (rt16)) →
    (isFunction (sm7) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg0) (rt18) = .ok true rt20) →
    (3 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ rt20 with heap := (rt20).heap.push (.list ([] : List Val).toArray) }) = .ok [it21, idx22] rt23) →
    (∀ e, (virtualNext e (it21) (idx22) : RM (Option (Val × Val))) (rt23) = .ok (some (item24, idx25)) rt26) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (.ref (rt20).heap.size) "append" (rt26) = .ok (m28, self29) rt27) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "_CONFIG_VARS" r = .ok g30 { r with rt := rt31 }) →
    (∀ ctx, om.getMethod ctx (g30) "get" (rt31) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) [item24]) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (methodParts (m28) (rt36) = .ok none (rt36)) →
    (isFunction (m28) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) [call35]) [] (rt36) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    ((rt38).pendingExc = .null) →
    (∀ e, (virtualNext e (it21) (idx25) : RM (Option (Val × Val))) (rt38) = .ok none rt39) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (.ref (rt20).heap.size) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 })

theorem w17aq_Lib_sysconfig___init___py_get_config_vars_wp : w17aq_Lib_sysconfig___init___py_get_config_vars_spec := by
  unfold w17aq_Lib_sysconfig___init___py_get_config_vars_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_sysconfig___main___py__print_config_dict_code (k_1 : Val) : Code :=
{
  name := "_print_config_dict"
  qualname := "_print_config_dict"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "{", k_1, .str "    ", .str ": ", .str ",", .str "}"]
  names := #["print", "sorted", "items"]
  localsplusnames := #["d", "stream", "k", "v"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_STRING, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_sysconfig___main___py__print_config_dict_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_sysconfig___main___py__print_config_dict_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "print" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt7 rt8 rt12 rt14 rt17 rt18 rt20 rt23 : Rt) (k_1 g1 arg1 callkw4 g6 arg0 m9 self10 call11 call13 it15 idx16 g19 callkw22 : Val) (kw3 kw21 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_sysconfig___main___py__print_config_dict_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "print" r = .ok g1 { r with rt := rt2 }) →
    (kwNames (k_1) (rt2) = .ok kw3 (rt2)) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.str "{", arg1]) kw3 (rt2) = .ok callkw4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "sorted" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getMethod ctx (arg0) "items" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) []) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (methodParts (g6) (rt12) = .ok none (rt12)) →
    (isFunction (g6) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [call11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call13) : RM (List Val)) (rt14) = .ok [it15, idx16] rt17) →
    (∀ e, (virtualNext e (it15) (idx16) : RM (Option (Val × Val))) (rt17) = .ok none rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "print" r = .ok g19 { r with rt := rt20 }) →
    (kwNames (k_1) (rt20) = .ok kw21 (rt20)) →
    (methodParts (g19) (rt20) = .ok none (rt20)) →
    (isFunction (g19) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [.str "}", arg1]) kw21 (rt20) = .ok callkw22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt7 rt8 rt12 rt14 rt17 rt20 rt23 rt25 rt27 rt29 rt32 rt33 rt35 rt38 : Rt) (k_1 g1 arg1 callkw4 g6 arg0 m9 self10 call11 call13 it15 idx16 item18 idx19 u21 u22 g24 callkw31 g34 callkw37 : Val) (cv26 cv28 : String) (kw3 kw30 kw36 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_sysconfig___main___py__print_config_dict_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "print" r = .ok g1 { r with rt := rt2 }) →
    (kwNames (k_1) (rt2) = .ok kw3 (rt2)) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.str "{", arg1]) kw3 (rt2) = .ok callkw4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "sorted" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getMethod ctx (arg0) "items" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) []) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (methodParts (g6) (rt12) = .ok none (rt12)) →
    (isFunction (g6) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [call11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call13) : RM (List Val)) (rt14) = .ok [it15, idx16] rt17) →
    (∀ e, (virtualNext e (it15) (idx16) : RM (Option (Val × Val))) (rt17) = .ok (some (item18, idx19)) rt20) →
    (∀ ctx, (unpackIterable om ctx (item18) 2 none : RM (List Val)) (rt20) = .ok [u21, u22] rt23) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "print" r = .ok g24 { r with rt := rt25 }) →
    (∀ ctx, om.repr ctx (u21) (rt25) = .ok (.str cv26) rt27) →
    (∀ ctx, om.repr ctx (u22) (rt27) = .ok (.str cv28) rt29) →
    (kwNames (k_1) (rt29) = .ok kw30 (rt29)) →
    (methodParts (g24) (rt29) = .ok none (rt29)) →
    (isFunction (g24) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [.str (String.join (([Val.str "    ", Val.str cv26, Val.str ": ", Val.str cv28, Val.str ","] : List Val).map fun | Val.str sv => sv | _ => "")), arg1]) kw30 (rt29) = .ok callkw31 rt32) →
    (rt32.pendingExc = .null) →
    ((rt32).pendingExc = .null) →
    (∀ e, (virtualNext e (it15) (idx19) : RM (Option (Val × Val))) (rt32) = .ok none rt33) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt33 → loadGlobal e "print" r = .ok g34 { r with rt := rt35 }) →
    (kwNames (k_1) (rt35) = .ok kw36 (rt35)) →
    (methodParts (g34) (rt35) = .ok none (rt35)) →
    (isFunction (g34) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (g34) (withSelf (.null) [.str "}", arg1]) kw36 (rt35) = .ok callkw37 rt38) →
    (rt38.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (.none) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 })

theorem w17aq_Lib_sysconfig___main___py__print_config_dict_wp : w17aq_Lib_sysconfig___main___py__print_config_dict_spec := by
  unfold w17aq_Lib_sysconfig___main___py__print_config_dict_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_sysconfig___main___py__print_dict_code : Code :=
{
  name := "_print_dict"
  qualname := "_print_dict"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.int (0), .str ": ", .str "\t", .str " = \"", .str "\""]
  names := #["enumerate", "sorted", "items", "print"]
  localsplusnames := #["title", "data", "index", "key", "value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 47 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_STRING, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 49 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_sysconfig___main___py__print_dict_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_sysconfig___main___py__print_dict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "enumerate" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt11 rt13 rt16 rt17 : Rt) (g1 g3 arg1 m6 self7 call8 call10 call12 it14 idx15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_sysconfig___main___py__print_dict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "enumerate" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "sorted" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getMethod ctx (arg1) "items" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (g3) (rt9) = .ok none (rt9)) →
    (isFunction (g3) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [call8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (g1) (rt11) = .ok none (rt11)) →
    (isFunction (g1) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call12) : RM (List Val)) (rt13) = .ok [it14, idx15] rt16) →
    (∀ e, (virtualNext e (it14) (idx15) : RM (Option (Val × Val))) (rt16) = .ok none rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w17aq_Lib_sysconfig___main___py__print_dict_wp : w17aq_Lib_sysconfig___main___py__print_dict_spec := by
  unfold w17aq_Lib_sysconfig___main___py__print_dict_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_sysconfig___main___py__main_code : Code :=
{
  name := "_main"
  qualname := "_main"
  flags := 67108867
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 0
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Display all information sysconfig detains.", .str "--generate-posix-vars", .str "Platform: \"", .str "\"", .str "Python version: \"", .str "Current installation scheme: \"", .str "Paths", .str "Variables"]
  names := #["sys", "argv", "_generate_posix_vars", "print", "get_platform", "get_python_version", "get_default_scheme", "_print_dict", "get_paths", "get_config_vars"]
  localsplusnames := #[]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_sysconfig___main___py__main_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_sysconfig___main___py__main_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 : Rt) (g1 a4 g7 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_sysconfig___main___py__main_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "argv" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.contains ctx (a4) (.str "--generate-posix-vars") (rt3) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "_generate_posix_vars" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt44 rt46 rt48 rt50 rt52 rt54 rt56 rt58 rt60 : Rt) (g1 a4 g7 g9 call11 fmt13 call15 g17 g19 call21 fmt23 call25 g27 g29 call31 fmt33 call35 g37 call39 g41 g43 call45 call47 g49 call51 g53 g55 call57 call59 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_sysconfig___main___py__main_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "argv" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.contains ctx (a4) (.str "--generate-posix-vars") (rt3) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "print" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "get_platform" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) []) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ sv, (call11) ≠ .str sv) →
    (∀ ctx, om.format ctx (call11) .null (rt12) = .ok fmt13 rt14) →
    (methodParts (g7) (rt14) = .ok none (rt14)) →
    (isFunction (g7) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [.str (String.join (([Val.str "Platform: \"", fmt13, Val.str "\""] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "print" r = .ok g17 { r with rt := rt18 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "get_python_version" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g19) (rt20) = .ok none (rt20)) →
    (isFunction (g19) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) []) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ sv, (call21) ≠ .str sv) →
    (∀ ctx, om.format ctx (call21) .null (rt22) = .ok fmt23 rt24) →
    (methodParts (g17) (rt24) = .ok none (rt24)) →
    (isFunction (g17) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [.str (String.join (([Val.str "Python version: \"", fmt23, Val.str "\""] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "print" r = .ok g27 { r with rt := rt28 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "get_default_scheme" r = .ok g29 { r with rt := rt30 }) →
    (methodParts (g29) (rt30) = .ok none (rt30)) →
    (isFunction (g29) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (g29) (withSelf (.null) []) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ sv, (call31) ≠ .str sv) →
    (∀ ctx, om.format ctx (call31) .null (rt32) = .ok fmt33 rt34) →
    (methodParts (g27) (rt34) = .ok none (rt34)) →
    (isFunction (g27) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (g27) (withSelf (.null) [.str (String.join (([Val.str "Current installation scheme: \"", fmt33, Val.str "\""] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "print" r = .ok g37 { r with rt := rt38 }) →
    (methodParts (g37) (rt38) = .ok none (rt38)) →
    (isFunction (g37) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (g37) (withSelf (.null) []) [] (rt38) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt40 → loadGlobal e "_print_dict" r = .ok g41 { r with rt := rt42 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt42 → loadGlobal e "get_paths" r = .ok g43 { r with rt := rt44 }) →
    (methodParts (g43) (rt44) = .ok none (rt44)) →
    (isFunction (g43) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (g43) (withSelf (.null) []) [] (rt44) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (methodParts (g41) (rt46) = .ok none (rt46)) →
    (isFunction (g41) (rt46) = .ok false (rt46)) →
    (∀ ctx, om.call ctx (g41) (withSelf (.null) [.str "Paths", call45]) [] (rt46) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt48 → loadGlobal e "print" r = .ok g49 { r with rt := rt50 }) →
    (methodParts (g49) (rt50) = .ok none (rt50)) →
    (isFunction (g49) (rt50) = .ok false (rt50)) →
    (∀ ctx, om.call ctx (g49) (withSelf (.null) []) [] (rt50) = .ok call51 rt52) →
    (rt52.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt52 → loadGlobal e "_print_dict" r = .ok g53 { r with rt := rt54 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt54 → loadGlobal e "get_config_vars" r = .ok g55 { r with rt := rt56 }) →
    (methodParts (g55) (rt56) = .ok none (rt56)) →
    (isFunction (g55) (rt56) = .ok false (rt56)) →
    (∀ ctx, om.call ctx (g55) (withSelf (.null) []) [] (rt56) = .ok call57 rt58) →
    (rt58.pendingExc = .null) →
    (methodParts (g53) (rt58) = .ok none (rt58)) →
    (isFunction (g53) (rt58) = .ok false (rt58)) →
    (∀ ctx, om.call ctx (g53) (withSelf (.null) [.str "Variables", call57]) [] (rt58) = .ok call59 rt60) →
    (rt60.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 54) f none rt = .ok (.none) { rt60 with pyRecursionRemaining := (rt60).pyRecursionRemaining + 1 })

theorem w17aq_Lib_sysconfig___main___py__main_wp : w17aq_Lib_sysconfig___main___py__main_spec := by
  unfold w17aq_Lib_sysconfig___main___py__main_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_tabnanny_py_errprint_code : Code :=
{
  name := "errprint"
  qualname := "errprint"
  flags := 7
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "", .str " ", .str "\n"]
  names := #["sys", "stderr", "write", "str", "exit"]
  localsplusnames := #["args", "sep", "arg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 52 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_FAST, arg := 1 }, { op := .JUMP_BACKWARD, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_tabnanny_py_errprint_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tabnanny_py_errprint_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt4 rt6 rt7 rt9 rt13 rt15 rt16 rt19 : Rt) (arg0 it1 idx2 g5 a8 m10 self11 call12 g14 a17 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tabnanny_py_errprint_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok none rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "sys" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "stderr" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "write" (rt7) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.str "\n"]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "sys" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (g14) "exit" (rt15) = .ok a17 rt16) →
    (methodParts (a17) (rt16) = .ok none (rt16)) →
    (isFunction (a17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (a17) (withSelf (.null) [Val.int 1]) [] (rt16) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt6 rt8 rt9 rt11 rt15 rt17 rt19 rt21 rt22 rt24 rt25 rt27 rt31 rt33 rt34 rt37 : Rt) (arg0 it1 idx2 item4 idx5 g7 a10 m12 self13 g14 call16 res18 call20 g23 a26 m28 self29 call30 g32 a35 call36 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tabnanny_py_errprint_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok (some (item4, idx5)) rt6) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "sys" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "stderr" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "write" (rt9) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "str" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [item4]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (.str "") (call16) (rt17) = .ok res18 rt19) →
    (methodParts (m12) (rt19) = .ok none (rt19)) →
    (isFunction (m12) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [res18]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (1 < f.fast.size) →
    ((rt21).pendingExc = .null) →
    (∀ e, (virtualNext e (it1) (idx5) : RM (Option (Val × Val))) (rt21) = .ok none rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "sys" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getAttr ctx (g23) "stderr" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getMethod ctx (a26) "write" (rt25) = .ok (m28, self29) rt27) →
    (methodParts (m28) (rt27) = .ok none (rt27)) →
    (isFunction (m28) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) [.str "\n"]) [] (rt27) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "sys" r = .ok g32 { r with rt := rt33 }) →
    (∀ ctx, om.getAttr ctx (g32) "exit" (rt33) = .ok a35 rt34) →
    (methodParts (a35) (rt34) = .ok none (rt34)) →
    (isFunction (a35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (a35) (withSelf (.null) [Val.int 1]) [] (rt34) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 })

theorem w17aq_Lib_tabnanny_py_errprint_wp : w17aq_Lib_tabnanny_py_errprint_spec := by
  unfold w17aq_Lib_tabnanny_py_errprint_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_tabnanny_py_Whitespace_not_equal_witness_code : Code :=
{
  name := "not_equal_witness"
  qualname := "Whitespace.not_equal_witness"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.int (1)]
  names := #["max", "longest_run_of_spaces", "range", "indent_level", "append"]
  localsplusnames := #["self", "other", "n", "a", "ts"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 92 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 94 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_tabnanny_py_Whitespace_not_equal_witness_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tabnanny_py_Whitespace_not_equal_witness_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "max" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt12 rt14 rt16 rt18 rt20 rt22 rt25 rt26 : Rt) (g1 arg0 m4 self5 call6 arg1 m9 self10 call11 call13 res15 g17 res19 call21 it23 idx24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tabnanny_py_Whitespace_not_equal_witness_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "max" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (arg0) "longest_run_of_spaces" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg1) "longest_run_of_spaces" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) []) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (methodParts (g1) (rt12) = .ok none (rt12)) →
    (isFunction (g1) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call6, call11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call13) (Val.int 1) (rt14) = .ok res15 rt16) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt16 with heap := (rt16).heap.push (.list ([] : List Val).toArray) } → loadGlobal e "range" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.binaryOp ctx 0 (res15) (Val.int 1) (rt18) = .ok res19 rt20) →
    (methodParts (g17) (rt20) = .ok none (rt20)) →
    (isFunction (g17) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [Val.int 1, res19]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call21) : RM (List Val)) (rt22) = .ok [it23, idx24] rt25) →
    (∀ e, (virtualNext e (it23) (idx24) : RM (Option (Val × Val))) (rt25) = .ok none rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.ref (rt16).heap.size) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 })

theorem w17aq_Lib_tabnanny_py_Whitespace_not_equal_witness_wp : w17aq_Lib_tabnanny_py_Whitespace_not_equal_witness_spec := by
  unfold w17aq_Lib_tabnanny_py_Whitespace_not_equal_witness_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_tabnanny_py_Whitespace_not_less_witness_code : Code :=
{
  name := "not_less_witness"
  qualname := "Whitespace.not_less_witness"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.int (1)]
  names := #["max", "longest_run_of_spaces", "range", "indent_level", "append"]
  localsplusnames := #["self", "other", "n", "a", "ts"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 92 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 94 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_tabnanny_py_Whitespace_not_less_witness_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tabnanny_py_Whitespace_not_less_witness_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "max" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt12 rt14 rt16 rt18 rt20 rt22 rt25 rt26 : Rt) (g1 arg0 m4 self5 call6 arg1 m9 self10 call11 call13 res15 g17 res19 call21 it23 idx24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tabnanny_py_Whitespace_not_less_witness_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "max" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (arg0) "longest_run_of_spaces" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg1) "longest_run_of_spaces" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) []) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (methodParts (g1) (rt12) = .ok none (rt12)) →
    (isFunction (g1) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call6, call11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call13) (Val.int 1) (rt14) = .ok res15 rt16) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt16 with heap := (rt16).heap.push (.list ([] : List Val).toArray) } → loadGlobal e "range" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.binaryOp ctx 0 (res15) (Val.int 1) (rt18) = .ok res19 rt20) →
    (methodParts (g17) (rt20) = .ok none (rt20)) →
    (isFunction (g17) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [Val.int 1, res19]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call21) : RM (List Val)) (rt22) = .ok [it23, idx24] rt25) →
    (∀ e, (virtualNext e (it23) (idx24) : RM (Option (Val × Val))) (rt25) = .ok none rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.ref (rt16).heap.size) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 })

theorem w17aq_Lib_tabnanny_py_Whitespace_not_less_witness_wp : w17aq_Lib_tabnanny_py_Whitespace_not_less_witness_spec := by
  unfold w17aq_Lib_tabnanny_py_Whitespace_not_less_witness_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_tempfile_py__exists_code : Code :=
{
  name := "_exists"
  qualname := "_exists"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.bool true]
  names := #["_os", "lstat", "OSError"]
  localsplusnames := #["fn"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 22, 27, 0, 155, 11, 42, 3, 169, 1, 42, 3]
}

def w17aq_Lib_tempfile_py__exists_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 a4 arg0 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__exists_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "lstat" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.bool true) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__exists_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_os" r = .error (.exc ev1) { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) → loadGlobal e "OSError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.bool false) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__exists_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_os" r = .error (.exc ev1) { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) → loadGlobal e "OSError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w17aq_Lib_tempfile_py__exists_wp : w17aq_Lib_tempfile_py__exists_spec := by
  unfold w17aq_Lib_tempfile_py__exists_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_tempfile_py__candidate_tempdir_list_code (k_8 : Val) (k_9 : Val) : Code :=
{
  name := "_candidate_tempdir_list"
  qualname := "_candidate_tempdir_list"
  flags := 67108867
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Generate a list of candidate temporary directories which\n_get_default_tempdir will try.", .str "nt", .str "~\\AppData\\Local\\Temp", .str "%SYSTEMROOT%\\Temp", .str "c:\\temp", .str "c:\\tmp", .str "\\temp", .str "\\tmp", k_8, k_9]
  names := #["_os", "getenv", "append", "name", "extend", "path", "expanduser", "expandvars", "getcwd", "AttributeError", "OSError", "curdir"]
  localsplusnames := #["dirlist", "envname", "dirname"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 52 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 83 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_CONST, arg := 7 }, { op := .BUILD_LIST, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 19 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 9 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[194, 58, 36, 67, 32, 0, 195, 32, 48, 68, 20, 3, 196, 19, 1, 68, 20, 3]
}

def w17aq_Lib_tempfile_py__candidate_tempdir_list_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_8 k_9 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__candidate_tempdir_list_code k_8 k_9) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (0 < f.fast.size) →
    (∀ e c, (getIterStack e c (k_8) : RM (List Val)) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))

theorem w17aq_Lib_tempfile_py__candidate_tempdir_list_wp : w17aq_Lib_tempfile_py__candidate_tempdir_list_spec := by
  unfold w17aq_Lib_tempfile_py__candidate_tempdir_list_spec
  intros
  bytecode_wp


def w17aq_Lib_tempfile_py__get_default_tempdir_code : Code :=
{
  name := "_get_default_tempdir"
  qualname := "_get_default_tempdir"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "Calculate the default directory to use for temporary files.\nThis routine should be called exactly once.\n\nWe determine whether or not a candidate temp dir is usable by\ntrying to create and write to a file in that directory.  If this\nis successful, the test file is deleted.  To prevent denial of\nservice, the name of the test file must be randomized.", .int (384), .bytes [98, 108, 97, 116], .str "nt", .str "No usable temporary directory found in %s"]
  names := #["_RandomNameSequence", "_candidate_tempdir_list", "_os", "curdir", "path", "abspath", "range", "TMP_MAX", "next", "join", "open", "_bin_openflags", "write", "close", "unlink", "FileExistsError", "PermissionError", "name", "isdir", "OSError", "FileNotFoundError", "_errno", "ENOENT"]
  localsplusnames := #["dirlist", "namer", "dir", "seq", "name", "filename", "fd"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 225 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 150 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 36 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .NOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .JUMP_BACKWARD, arg := 227 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 44 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .EXTENDED_ARG, arg := 1 }, { op := .JUMP_BACKWARD, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 70 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .EXTENDED_ARG, arg := 1 }, { op := .JUMP_BACKWARD, arg := 76 }, { op := .CACHE, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .EXTENDED_ARG, arg := 1 }, { op := .JUMP_BACKWARD, arg := 153 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .EXTENDED_ARG, arg := 1 }, { op := .JUMP_BACKWARD, arg := 169 }, { op := .CACHE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[194, 18, 28, 69, 25, 8, 194, 48, 23, 68, 35, 8, 195, 7, 22, 68, 62, 8, 195, 30, 23, 69, 25, 8, 196, 35, 24, 68, 59, 11, 196, 59, 3, 68, 62, 8, 196, 62, 24, 69, 22, 11, 197, 22, 3, 69, 25, 8, 197, 25, 11, 71, 7, 11, 197, 40, 65, 4, 71, 7, 11, 198, 54, 10, 71, 7, 11, 199, 6, 1, 71, 7, 11]
}

def w17aq_Lib_tempfile_py__get_default_tempdir_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__get_default_tempdir_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_RandomNameSequence" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt11 rt12 rt14 rt16 rt17 rt20 rt22 rt24 : Rt) (g1 call3 arg0 g5 call7 it9 idx10 g13 g15 a18 res19 call21 ev23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__get_default_tempdir_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_RandomNameSequence" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (arg0 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_candidate_tempdir_list" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) []) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e c, (getIterStack e c (call7) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok none rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "FileNotFoundError" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_errno" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "ENOENT" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.binaryOp ctx 6 (.str "No usable temporary directory found in %s") (call7) (rt17) = .ok res19 rt20) →
    (methodParts (g13) (rt20) = .ok none (rt20)) →
    (isFunction (g13) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [a18, res19]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call21) (Val.null) (rt22) = .error (.exc ev23) rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .error (.exc (ev23)) (excFinalRt P { f with instrPtr := 290 } (ev23) (rt24))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt7 rt8 rt10 rt12 rt13 rt16 rt18 rt20 : Rt) (g1 call3 arg0 it5 idx6 g9 g11 a14 res15 call17 ev19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__get_default_tempdir_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_RandomNameSequence" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (arg0 ≠ .none) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) (rt4) = .ok [it5, idx6] rt7) →
    (∀ e, (virtualNext e (it5) (idx6) : RM (Option (Val × Val))) (rt7) = .ok none rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "FileNotFoundError" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "_errno" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "ENOENT" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.binaryOp ctx 6 (.str "No usable temporary directory found in %s") (arg0) (rt13) = .ok res15 rt16) →
    (methodParts (g9) (rt16) = .ok none (rt16)) →
    (isFunction (g9) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [a14, res15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call17) (Val.null) (rt18) = .error (.exc ev19) rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .error (.exc (ev19)) (excFinalRt P { f with instrPtr := 290 } (ev19) (rt20)))

theorem w17aq_Lib_tempfile_py__get_default_tempdir_wp : w17aq_Lib_tempfile_py__get_default_tempdir_spec := by
  unfold w17aq_Lib_tempfile_py__get_default_tempdir_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_tempfile_py__get_candidate_names_code : Code :=
{
  name := "_get_candidate_names"
  qualname := "_get_candidate_names"
  flags := 67108867
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 0
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Common setup sequence for all user-callable interfaces."]
  names := #["_name_sequence", "_once_lock", "acquire", "_RandomNameSequence", "release"]
  localsplusnames := #[]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 66 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_GLOBAL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[159, 18, 65, 17, 0, 193, 17, 22, 65, 39, 3]
}

def w17aq_Lib_tempfile_py__get_candidate_names_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__get_candidate_names_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_name_sequence" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__get_candidate_names_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_name_sequence" r = .ok g1 { r with rt := rt2 }) →
    (g1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_name_sequence" r = .ok g3 { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .ok (g3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt11 rt13 rt15 rt16 rt18 rt19 rt23 rt25 : Rt) (g1 g3 m6 self7 call8 g10 g12 call14 g17 m20 self21 call22 g24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__get_candidate_names_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_name_sequence" r = .ok g1 { r with rt := rt2 }) →
    (g1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_once_lock" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getMethod ctx (g3) "acquire" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "_name_sequence" r = .ok g10 { r with rt := rt11 }) →
    (g10 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "_RandomNameSequence" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (g12) (rt13) = .ok none (rt13)) →
    (isFunction (g12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) []) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ((dictSetStr f.globals "_name_sequence" (call14) : RM Unit) (rt15) = .ok () rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "_once_lock" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getMethod ctx (g17) "release" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) []) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "_name_sequence" r = .ok g24 { r with rt := rt25 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (g24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt11 rt13 rt14 rt18 rt20 : Rt) (g1 g3 m6 self7 call8 g10 g12 m15 self16 call17 g19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__get_candidate_names_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_name_sequence" r = .ok g1 { r with rt := rt2 }) →
    (g1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_once_lock" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getMethod ctx (g3) "acquire" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "_name_sequence" r = .ok g10 { r with rt := rt11 }) →
    (g10 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "_once_lock" r = .ok g12 { r with rt := rt13 }) →
    (∀ ctx, om.getMethod ctx (g12) "release" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) []) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "_name_sequence" r = .ok g19 { r with rt := rt20 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (g19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w17aq_Lib_tempfile_py__get_candidate_names_wp : w17aq_Lib_tempfile_py__get_candidate_names_spec := by
  unfold w17aq_Lib_tempfile_py__get_candidate_names_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_tempfile_py__resetflags_code : Code :=
{
  name := "_resetflags"
  qualname := "_resetflags"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (0)]
  names := #["_os", "chflags", "_dont_follow_symlinks", "AttributeError"]
  localsplusnames := #["path", "chflags"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 16, 33, 0, 161, 11, 48, 3, 175, 1, 48, 3]
}

def w17aq_Lib_tempfile_py__resetflags_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 : Rt) (g1 a4 g5 arg0 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__resetflags_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "chflags" (rt2) = .ok a4 rt3) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "_dont_follow_symlinks" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [a4, arg0, Val.int 0]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__resetflags_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_os" r = .error (.exc ev1) { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) → loadGlobal e "AttributeError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__resetflags_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_os" r = .error (.exc ev1) { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) → loadGlobal e "AttributeError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w17aq_Lib_tempfile_py__resetflags_wp : w17aq_Lib_tempfile_py__resetflags_spec := by
  unfold w17aq_Lib_tempfile_py__resetflags_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_tempfile_py__resetperms_at_code (k_2 : Val) (k_3 : Val) : Code :=
{
  name := "_resetperms_at"
  qualname := "_resetperms_at"
  flags := 3
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.none, .int (448), k_2, k_3]
  names := #["_resetperms", "_resetflags", "_os", "chmod", "supports_follow_symlinks", "_nofollow_mode", "open", "close", "OSError", "lstat", "_stat", "S_ISLNK", "st_mode"]
  localsplusnames := #["name", "dir_fd", "path", "fd", "stat"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 79 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 130 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 38, 29, 68, 40, 0, 194, 4, 23, 68, 13, 0, 196, 13, 24, 68, 37, 3, 196, 40, 11, 68, 54, 3, 196, 53, 1, 68, 54, 3]
}

def w17aq_Lib_tempfile_py__resetperms_at_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_3 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__resetperms_at_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_resetperms" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (k_2 k_3 arg1 g1 arg2 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__resetperms_at_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_resetperms" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_3 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__resetperms_at_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_resetflags" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 19 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt10 rt11 rt14 rt16 rt17 rt21 : Rt) (k_2 k_3 arg1 g1 arg2 call3 g5 a8 g9 a12 g15 a18 arg0 callkw20 : Val) (kw19 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__resetperms_at_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_resetflags" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_os" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "chmod" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_os" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "supports_follow_symlinks" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.contains ctx (a12) (a8) (rt11) = .ok true rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_os" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "chmod" (rt16) = .ok a18 rt17) →
    (kwNames (k_2) (rt17) = .ok kw19 (rt17)) →
    (methodParts (a18) (rt17) = .ok none (rt17)) →
    (isFunction (a18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (a18) (withSelf (.null) [arg0, .int (448), arg1, .bool false]) kw19 (rt17) = .ok callkw20 rt21) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt10 rt11 rt14 rt16 rt18 rt19 rt22 rt25 rt27 rt28 rt31 rt33 rt34 rt37 : Rt) (k_2 k_3 arg1 g1 arg2 call3 g5 a8 g9 a12 g15 g17 a20 arg0 g21 callkw24 g26 a29 call30 g32 a35 call36 : Val) (kw23 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__resetperms_at_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_resetflags" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_os" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "chmod" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_os" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "supports_follow_symlinks" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.contains ctx (a12) (a8) (rt11) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_nofollow_mode" r = .ok g15 { r with rt := rt16 }) →
    (g15 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "_os" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "open" (rt18) = .ok a20 rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "_nofollow_mode" r = .ok g21 { r with rt := rt22 }) →
    (kwNames (k_3) (rt22) = .ok kw23 (rt22)) →
    (methodParts (a20) (rt22) = .ok none (rt22)) →
    (isFunction (a20) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (a20) (withSelf (.null) [arg0, g21, arg1]) kw23 (rt22) = .ok callkw24 rt25) →
    (rt25.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "_os" r = .ok g26 { r with rt := rt27 }) →
    (∀ ctx, om.getAttr ctx (g26) "chmod" (rt27) = .ok a29 rt28) →
    (methodParts (a29) (rt28) = .ok none (rt28)) →
    (isFunction (a29) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (a29) (withSelf (.null) [callkw24, .int (448)]) [] (rt28) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "_os" r = .ok g32 { r with rt := rt33 }) →
    (∀ ctx, om.getAttr ctx (g32) "close" (rt33) = .ok a35 rt34) →
    (methodParts (a35) (rt34) = .ok none (rt34)) →
    (isFunction (a35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (a35) (withSelf (.null) [callkw24]) [] (rt34) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt10 rt11 rt14 rt16 rt18 rt19 rt23 rt25 rt26 rt28 rt31 rt33 : Rt) (k_2 k_3 arg1 g1 arg2 call3 g5 a8 g9 a12 g15 g17 a20 arg0 callkw22 g24 a27 a29 call30 : Val) (kw21 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__resetperms_at_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_resetflags" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_os" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "chmod" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_os" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "supports_follow_symlinks" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.contains ctx (a12) (a8) (rt11) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_nofollow_mode" r = .ok g15 { r with rt := rt16 }) →
    (g15 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "_os" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "lstat" (rt18) = .ok a20 rt19) →
    (kwNames (k_3) (rt19) = .ok kw21 (rt19)) →
    (methodParts (a20) (rt19) = .ok none (rt19)) →
    (isFunction (a20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (a20) (withSelf (.null) [arg0, arg1]) kw21 (rt19) = .ok callkw22 rt23) →
    (rt23.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "_stat" r = .ok g24 { r with rt := rt25 }) →
    (∀ ctx, om.getAttr ctx (g24) "S_ISLNK" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.getAttr ctx (callkw22) "st_mode" (rt26) = .ok a29 rt28) →
    (methodParts (a27) (rt28) = .ok none (rt28)) →
    (isFunction (a27) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (a27) (withSelf (.null) [a29]) [] (rt28) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call30) (rt31) = .ok true rt33) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt10 rt11 rt14 rt16 rt18 rt19 rt23 rt25 rt26 rt28 rt31 rt33 rt35 rt36 rt40 : Rt) (k_2 k_3 arg1 g1 arg2 call3 g5 a8 g9 a12 g15 g17 a20 arg0 callkw22 g24 a27 a29 call30 g34 a37 callkw39 : Val) (kw21 kw38 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__resetperms_at_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_resetflags" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_os" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "chmod" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_os" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "supports_follow_symlinks" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.contains ctx (a12) (a8) (rt11) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_nofollow_mode" r = .ok g15 { r with rt := rt16 }) →
    (g15 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "_os" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "lstat" (rt18) = .ok a20 rt19) →
    (kwNames (k_3) (rt19) = .ok kw21 (rt19)) →
    (methodParts (a20) (rt19) = .ok none (rt19)) →
    (isFunction (a20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (a20) (withSelf (.null) [arg0, arg1]) kw21 (rt19) = .ok callkw22 rt23) →
    (rt23.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "_stat" r = .ok g24 { r with rt := rt25 }) →
    (∀ ctx, om.getAttr ctx (g24) "S_ISLNK" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.getAttr ctx (callkw22) "st_mode" (rt26) = .ok a29 rt28) →
    (methodParts (a27) (rt28) = .ok none (rt28)) →
    (isFunction (a27) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (a27) (withSelf (.null) [a29]) [] (rt28) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call30) (rt31) = .ok false rt33) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt33 → loadGlobal e "_os" r = .ok g34 { r with rt := rt35 }) →
    (∀ ctx, om.getAttr ctx (g34) "chmod" (rt35) = .ok a37 rt36) →
    (kwNames (k_3) (rt36) = .ok kw38 (rt36)) →
    (methodParts (a37) (rt36) = .ok none (rt36)) →
    (isFunction (a37) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (a37) (withSelf (.null) [arg0, .int (448), arg1]) kw38 (rt36) = .ok callkw39 rt40) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 })

theorem w17aq_Lib_tempfile_py__resetperms_at_wp : w17aq_Lib_tempfile_py__resetperms_at_spec := by
  unfold w17aq_Lib_tempfile_py__resetperms_at_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_tempfile_py__gettempdir_code : Code :=
{
  name := "_gettempdir"
  qualname := "_gettempdir"
  flags := 67108867
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 0
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Private accessor for tempfile.tempdir."]
  names := #["tempdir", "_once_lock", "acquire", "_get_default_tempdir", "release"]
  localsplusnames := #[]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 66 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_GLOBAL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[159, 18, 65, 17, 0, 193, 17, 22, 65, 39, 3]
}

def w17aq_Lib_tempfile_py__gettempdir_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__gettempdir_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tempdir" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__gettempdir_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tempdir" r = .ok g1 { r with rt := rt2 }) →
    (g1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tempdir" r = .ok g3 { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .ok (g3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt11 rt13 rt15 rt16 rt18 rt19 rt23 rt25 : Rt) (g1 g3 m6 self7 call8 g10 g12 call14 g17 m20 self21 call22 g24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__gettempdir_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tempdir" r = .ok g1 { r with rt := rt2 }) →
    (g1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_once_lock" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getMethod ctx (g3) "acquire" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "tempdir" r = .ok g10 { r with rt := rt11 }) →
    (g10 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "_get_default_tempdir" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (g12) (rt13) = .ok none (rt13)) →
    (isFunction (g12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) []) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ((dictSetStr f.globals "tempdir" (call14) : RM Unit) (rt15) = .ok () rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "_once_lock" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getMethod ctx (g17) "release" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) []) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "tempdir" r = .ok g24 { r with rt := rt25 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (g24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt11 rt13 rt14 rt18 rt20 : Rt) (g1 g3 m6 self7 call8 g10 g12 m15 self16 call17 g19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__gettempdir_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tempdir" r = .ok g1 { r with rt := rt2 }) →
    (g1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_once_lock" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getMethod ctx (g3) "acquire" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "tempdir" r = .ok g10 { r with rt := rt11 }) →
    (g10 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "_once_lock" r = .ok g12 { r with rt := rt13 }) →
    (∀ ctx, om.getMethod ctx (g12) "release" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) []) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "tempdir" r = .ok g19 { r with rt := rt20 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (g19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w17aq_Lib_tempfile_py__gettempdir_wp : w17aq_Lib_tempfile_py__gettempdir_spec := by
  unfold w17aq_Lib_tempfile_py__gettempdir_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_tempfile_py__TemporaryFileCloser___init___code : Code :=
{
  name := "__init__"
  qualname := "_TemporaryFileCloser.__init__"
  flags := 134217731
  argcount := 6
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["file", "name", "delete", "delete_on_close", "warn_message"]
  localsplusnames := #["self", "file", "name", "delete", "delete_on_close", "warn_message"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 80 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_tempfile_py__TemporaryFileCloser___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__TemporaryFileCloser___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "file" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 rt5 : Rt) (arg1 arg0 arg2 arg3 arg4 arg5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__TemporaryFileCloser___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    f.fast[5]? = some arg5 →
    (∀ ctx, om.setAttr ctx (arg0) "file" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "name" (arg2) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "delete" (arg3) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "delete_on_close" (arg4) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "warn_message" (arg5) (rt4) = .ok () rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w17aq_Lib_tempfile_py__TemporaryFileCloser___init___wp : w17aq_Lib_tempfile_py__TemporaryFileCloser___init___spec := by
  unfold w17aq_Lib_tempfile_py__TemporaryFileCloser___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_tempfile_py__TemporaryFileWrapper___init___code (k_1 : Val) : Code :=
{
  name := "__init__"
  qualname := "_TemporaryFileWrapper.__init__"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Implicitly cleaning up ", k_1]
  names := #["file", "name", "_TemporaryFileCloser", "_closer"]
  localsplusnames := #["self", "file", "name", "delete", "delete_on_close"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_tempfile_py__TemporaryFileWrapper___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__TemporaryFileWrapper___init___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "file" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt6 rt9 rt10 : Rt) (k_1 arg1 arg0 arg2 g3 arg3 arg4 callkw8 : Val) (cv5 : String) (kw7 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py__TemporaryFileWrapper___init___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    (∀ ctx, om.setAttr ctx (arg0) "file" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "name" (arg2) (rt1) = .ok () rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_TemporaryFileCloser" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.repr ctx (arg0) (rt4) = .ok (.str cv5) rt6) →
    (kwNames (k_1) (rt6) = .ok kw7 (rt6)) →
    (methodParts (g3) (rt6) = .ok none (rt6)) →
    (isFunction (g3) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1, arg2, arg3, arg4, .str (String.join (([Val.str "Implicitly cleaning up ", Val.str cv5] : List Val).map fun | Val.str sv => sv | _ => ""))]) kw7 (rt6) = .ok callkw8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_closer" (callkw8) (rt9) = .ok () rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w17aq_Lib_tempfile_py__TemporaryFileWrapper___init___wp : w17aq_Lib_tempfile_py__TemporaryFileWrapper___init___spec := by
  unfold w17aq_Lib_tempfile_py__TemporaryFileWrapper___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_tempfile_py_SpooledTemporaryFile___del___code (k_1 : Val) : Code :=
{
  name := "__del__"
  qualname := "SpooledTemporaryFile.__del__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Unclosed file {!r}", k_1]
  names := #["closed", "_warnings", "warn", "format", "ResourceWarning", "close"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 64 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_tempfile_py_SpooledTemporaryFile___del___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py_SpooledTemporaryFile___del___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "closed" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (k_1 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py_SpooledTemporaryFile___del___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "closed" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt9 rt13 rt15 rt18 rt19 rt23 : Rt) (k_1 arg0 a2 g5 a8 m10 self11 call12 g14 callkw17 m20 self21 call22 : Val) (kw16 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py_SpooledTemporaryFile___del___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "closed" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_warnings" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "warn" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (.str "Unclosed file {!r}") "format" (rt7) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [arg0]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "ResourceWarning" r = .ok g14 { r with rt := rt15 }) →
    (kwNames (k_1) (rt15) = .ok kw16 (rt15)) →
    (methodParts (a8) (rt15) = .ok none (rt15)) →
    (isFunction (a8) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (a8) (withSelf (.null) [call12, g14, Val.int 2, arg0]) kw16 (rt15) = .ok callkw17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "close" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) []) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 })

theorem w17aq_Lib_tempfile_py_SpooledTemporaryFile___del___wp : w17aq_Lib_tempfile_py_SpooledTemporaryFile___del___spec := by
  unfold w17aq_Lib_tempfile_py_SpooledTemporaryFile___del___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_tempfile_py_SpooledTemporaryFile_mode_code : Code :=
{
  name := "mode"
  qualname := "SpooledTemporaryFile.mode"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "mode"]
  names := #["_file", "mode", "AttributeError", "_TemporaryFileArgs"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 21, 25, 0, 153, 30, 58, 3, 185, 1, 58, 3]
}

def w17aq_Lib_tempfile_py_SpooledTemporaryFile_mode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 : Rt) (arg0 a2 a4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py_SpooledTemporaryFile_mode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_file" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "mode" (rt1) = .ok a4 rt3) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (a4) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt8 rt11 : Rt) (arg0 ev1 g3 a9 res10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py_SpooledTemporaryFile_mode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_file" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "AttributeError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_TemporaryFileArgs" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.binaryOp ctx 26 (a9) (.str "mode") (rt8) = .ok res10 rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (res10) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt11) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt11)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py_SpooledTemporaryFile_mode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_file" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "AttributeError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w17aq_Lib_tempfile_py_SpooledTemporaryFile_mode_wp : w17aq_Lib_tempfile_py_SpooledTemporaryFile_mode_spec := by
  unfold w17aq_Lib_tempfile_py_SpooledTemporaryFile_mode_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_tempfile_py_TemporaryDirectory__cleanup_code (k_0 : Val) : Code :=
{
  name := "_cleanup"
  qualname := "TemporaryDirectory._cleanup"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[k_0]
  names := #["_rmtree", "_warnings", "warn", "ResourceWarning"]
  localsplusnames := #["cls", "name", "warn_message", "ignore_errors", "delete"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 19 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_tempfile_py_TemporaryDirectory__cleanup_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 arg4 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py_TemporaryDirectory__cleanup_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[4]? = some arg4 →
    (∀ ctx, om.isTrue ctx (arg4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt8 rt10 rt11 rt14 rt16 : Rt) (k_0 arg4 arg0 m4 self5 arg1 arg3 callkw7 g9 a12 arg2 g13 call15 : Val) (kw6 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py_TemporaryDirectory__cleanup_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    (∀ ctx, om.isTrue ctx (arg4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "_rmtree" (rt2) = .ok (m4, self5) rt3) →
    (kwNames (k_0) (rt3) = .ok kw6 (rt3)) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1, arg3]) kw6 (rt3) = .ok callkw7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "_warnings" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "warn" (rt10) = .ok a12 rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "ResourceWarning" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (a12) (rt14) = .ok none (rt14)) →
    (isFunction (a12) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (a12) (withSelf (.null) [arg2, g13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 arg4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py_TemporaryDirectory__cleanup_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[4]? = some arg4 →
    (∀ ctx, om.isTrue ctx (arg4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w17aq_Lib_tempfile_py_TemporaryDirectory__cleanup_wp : w17aq_Lib_tempfile_py_TemporaryDirectory__cleanup_spec := by
  unfold w17aq_Lib_tempfile_py_TemporaryDirectory__cleanup_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_tempfile_py_TemporaryDirectory_cleanup_code (k_0 : Val) : Code :=
{
  name := "cleanup"
  qualname := "TemporaryDirectory.cleanup"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[k_0]
  names := #["_finalizer", "detach", "_os", "path", "exists", "name", "_rmtree", "_ignore_cleanup_errors"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_tempfile_py_TemporaryDirectory_cleanup_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py_TemporaryDirectory_cleanup_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_finalizer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt9 rt10 rt13 rt15 rt19 : Rt) (k_0 arg0 a2 m4 self5 call6 m11 self12 a14 a16 callkw18 : Val) (kw17 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py_TemporaryDirectory_cleanup_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_finalizer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "detach" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok true rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "_rmtree" (rt9) = .ok (m11, self12) rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt10) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (arg0) "_ignore_cleanup_errors" (rt13) = .ok a16 rt15) →
    (kwNames (k_0) (rt15) = .ok kw17 (rt15)) →
    (methodParts (m11) (rt15) = .ok none (rt15)) →
    (isFunction (m11) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [a14, a16]) kw17 (rt15) = .ok callkw18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt9 rt11 rt12 rt14 rt17 rt20 rt22 rt23 rt26 rt28 rt32 : Rt) (k_0 arg0 a2 m4 self5 call6 g10 a13 m15 self16 a18 call19 m24 self25 a27 a29 callkw31 : Val) (kw30 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py_TemporaryDirectory_cleanup_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_finalizer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "detach" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "_os" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "path" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "exists" (rt12) = .ok (m15, self16) rt14) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt14) = .ok a18 rt17) →
    (methodParts (m15) (rt17) = .ok none (rt17)) →
    (isFunction (m15) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [a18]) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok true rt22) →
    (∀ ctx, om.getMethod ctx (arg0) "_rmtree" (rt22) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt23) = .ok a27 rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "_ignore_cleanup_errors" (rt26) = .ok a29 rt28) →
    (kwNames (k_0) (rt28) = .ok kw30 (rt28)) →
    (methodParts (m24) (rt28) = .ok none (rt28)) →
    (isFunction (m24) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [a27, a29]) kw30 (rt28) = .ok callkw31 rt32) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt9 rt11 rt12 rt14 rt17 rt20 rt22 : Rt) (k_0 arg0 a2 m4 self5 call6 g10 a13 m15 self16 a18 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_tempfile_py_TemporaryDirectory_cleanup_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_finalizer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "detach" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "_os" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "path" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "exists" (rt12) = .ok (m15, self16) rt14) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt14) = .ok a18 rt17) →
    (methodParts (m15) (rt17) = .ok none (rt17)) →
    (isFunction (m15) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [a18]) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w17aq_Lib_tempfile_py_TemporaryDirectory_cleanup_wp : w17aq_Lib_tempfile_py_TemporaryDirectory_cleanup_spec := by
  unfold w17aq_Lib_tempfile_py_TemporaryDirectory_cleanup_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_threading_py_Condition___init___code : Code :=
{
  name := "__init__"
  qualname := "Condition.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none, .str "_release_save", .str "_acquire_restore", .str "_is_owned"]
  names := #["RLock", "_lock", "acquire", "release", "locked", "hasattr", "_release_save", "_acquire_restore", "_is_owned", "_deque", "_waiters"]
  localsplusnames := #["self", "lock"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_threading_py_Condition___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "RLock" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 17 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt9 rt11 rt12 rt14 rt16 rt18 rt20 rt21 rt23 rt25 rt27 rt29 rt30 rt32 rt34 rt36 rt38 rt39 rt41 rt43 rt45 rt46 : Rt) (arg1 g1 call3 arg0 a7 a10 a13 g15 call17 a22 g24 call26 a31 g33 call35 a40 g42 call44 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "RLock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (call3) (rt4) = .ok () rt5) →
    (∀ ctx, om.getAttr ctx (call3) "acquire" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "acquire" (a7) (rt6) = .ok () rt8) →
    (∀ ctx, om.getAttr ctx (call3) "release" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "release" (a10) (rt9) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (call3) "locked" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "locked" (a13) (rt12) = .ok () rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "hasattr" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [call3, .str "_release_save"]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (call3) "_release_save" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "_release_save" (a22) (rt21) = .ok () rt23) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "hasattr" r = .ok g24 { r with rt := rt25 }) →
    (methodParts (g24) (rt25) = .ok none (rt25)) →
    (isFunction (g24) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [call3, .str "_acquire_restore"]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call26) (rt27) = .ok true rt29) →
    (∀ ctx, om.getAttr ctx (call3) "_acquire_restore" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.setAttr ctx (arg0) "_acquire_restore" (a31) (rt30) = .ok () rt32) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt32 → loadGlobal e "hasattr" r = .ok g33 { r with rt := rt34 }) →
    (methodParts (g33) (rt34) = .ok none (rt34)) →
    (isFunction (g33) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (g33) (withSelf (.null) [call3, .str "_is_owned"]) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call35) (rt36) = .ok true rt38) →
    (∀ ctx, om.getAttr ctx (call3) "_is_owned" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.setAttr ctx (arg0) "_is_owned" (a40) (rt39) = .ok () rt41) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt41 → loadGlobal e "_deque" r = .ok g42 { r with rt := rt43 }) →
    (methodParts (g42) (rt43) = .ok none (rt43)) →
    (isFunction (g42) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (g42) (withSelf (.null) []) [] (rt43) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (call44) (rt45) = .ok () rt46) →
    ∀ fuel : Nat, evalFrame P om (fuel + 61) f none rt = .ok (.none) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt9 rt11 rt12 rt14 rt16 rt18 rt20 rt21 rt23 rt25 rt27 rt29 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt43 : Rt) (arg1 g1 call3 arg0 a7 a10 a13 g15 call17 a22 g24 call26 a31 g33 call35 g39 call41 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "RLock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (call3) (rt4) = .ok () rt5) →
    (∀ ctx, om.getAttr ctx (call3) "acquire" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "acquire" (a7) (rt6) = .ok () rt8) →
    (∀ ctx, om.getAttr ctx (call3) "release" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "release" (a10) (rt9) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (call3) "locked" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "locked" (a13) (rt12) = .ok () rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "hasattr" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [call3, .str "_release_save"]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (call3) "_release_save" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "_release_save" (a22) (rt21) = .ok () rt23) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "hasattr" r = .ok g24 { r with rt := rt25 }) →
    (methodParts (g24) (rt25) = .ok none (rt25)) →
    (isFunction (g24) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [call3, .str "_acquire_restore"]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call26) (rt27) = .ok true rt29) →
    (∀ ctx, om.getAttr ctx (call3) "_acquire_restore" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.setAttr ctx (arg0) "_acquire_restore" (a31) (rt30) = .ok () rt32) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt32 → loadGlobal e "hasattr" r = .ok g33 { r with rt := rt34 }) →
    (methodParts (g33) (rt34) = .ok none (rt34)) →
    (isFunction (g33) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (g33) (withSelf (.null) [call3, .str "_is_owned"]) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call35) (rt36) = .ok false rt38) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "_deque" r = .ok g39 { r with rt := rt40 }) →
    (methodParts (g39) (rt40) = .ok none (rt40)) →
    (isFunction (g39) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (g39) (withSelf (.null) []) [] (rt40) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (call41) (rt42) = .ok () rt43) →
    ∀ fuel : Nat, evalFrame P om (fuel + 56) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt9 rt11 rt12 rt14 rt16 rt18 rt20 rt21 rt23 rt25 rt27 rt29 rt31 rt33 rt35 rt36 rt38 rt40 rt42 rt43 : Rt) (arg1 g1 call3 arg0 a7 a10 a13 g15 call17 a22 g24 call26 g30 call32 a37 g39 call41 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "RLock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (call3) (rt4) = .ok () rt5) →
    (∀ ctx, om.getAttr ctx (call3) "acquire" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "acquire" (a7) (rt6) = .ok () rt8) →
    (∀ ctx, om.getAttr ctx (call3) "release" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "release" (a10) (rt9) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (call3) "locked" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "locked" (a13) (rt12) = .ok () rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "hasattr" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [call3, .str "_release_save"]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (call3) "_release_save" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "_release_save" (a22) (rt21) = .ok () rt23) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "hasattr" r = .ok g24 { r with rt := rt25 }) →
    (methodParts (g24) (rt25) = .ok none (rt25)) →
    (isFunction (g24) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [call3, .str "_acquire_restore"]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call26) (rt27) = .ok false rt29) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "hasattr" r = .ok g30 { r with rt := rt31 }) →
    (methodParts (g30) (rt31) = .ok none (rt31)) →
    (isFunction (g30) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (g30) (withSelf (.null) [call3, .str "_is_owned"]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call32) (rt33) = .ok true rt35) →
    (∀ ctx, om.getAttr ctx (call3) "_is_owned" (rt35) = .ok a37 rt36) →
    (∀ ctx, om.setAttr ctx (arg0) "_is_owned" (a37) (rt36) = .ok () rt38) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "_deque" r = .ok g39 { r with rt := rt40 }) →
    (methodParts (g39) (rt40) = .ok none (rt40)) →
    (isFunction (g39) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (g39) (withSelf (.null) []) [] (rt40) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (call41) (rt42) = .ok () rt43) →
    ∀ fuel : Nat, evalFrame P om (fuel + 56) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt9 rt11 rt12 rt14 rt16 rt18 rt20 rt21 rt23 rt25 rt27 rt29 rt31 rt33 rt35 rt37 rt39 rt40 : Rt) (arg1 g1 call3 arg0 a7 a10 a13 g15 call17 a22 g24 call26 g30 call32 g36 call38 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "RLock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (call3) (rt4) = .ok () rt5) →
    (∀ ctx, om.getAttr ctx (call3) "acquire" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "acquire" (a7) (rt6) = .ok () rt8) →
    (∀ ctx, om.getAttr ctx (call3) "release" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "release" (a10) (rt9) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (call3) "locked" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "locked" (a13) (rt12) = .ok () rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "hasattr" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [call3, .str "_release_save"]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (call3) "_release_save" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "_release_save" (a22) (rt21) = .ok () rt23) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "hasattr" r = .ok g24 { r with rt := rt25 }) →
    (methodParts (g24) (rt25) = .ok none (rt25)) →
    (isFunction (g24) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [call3, .str "_acquire_restore"]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call26) (rt27) = .ok false rt29) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "hasattr" r = .ok g30 { r with rt := rt31 }) →
    (methodParts (g30) (rt31) = .ok none (rt31)) →
    (isFunction (g30) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (g30) (withSelf (.null) [call3, .str "_is_owned"]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call32) (rt33) = .ok false rt35) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt35 → loadGlobal e "_deque" r = .ok g36 { r with rt := rt37 }) →
    (methodParts (g36) (rt37) = .ok none (rt37)) →
    (isFunction (g36) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (g36) (withSelf (.null) []) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (call38) (rt39) = .ok () rt40) →
    ∀ fuel : Nat, evalFrame P om (fuel + 51) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt9 rt11 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt27 rt29 rt31 rt33 rt35 rt36 rt38 rt40 rt42 rt43 : Rt) (arg1 g1 call3 arg0 a7 a10 a13 g15 call17 g21 call23 a28 g30 call32 a37 g39 call41 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "RLock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (call3) (rt4) = .ok () rt5) →
    (∀ ctx, om.getAttr ctx (call3) "acquire" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "acquire" (a7) (rt6) = .ok () rt8) →
    (∀ ctx, om.getAttr ctx (call3) "release" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "release" (a10) (rt9) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (call3) "locked" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "locked" (a13) (rt12) = .ok () rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "hasattr" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [call3, .str "_release_save"]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "hasattr" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g21) (rt22) = .ok none (rt22)) →
    (isFunction (g21) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [call3, .str "_acquire_restore"]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call23) (rt24) = .ok true rt26) →
    (∀ ctx, om.getAttr ctx (call3) "_acquire_restore" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "_acquire_restore" (a28) (rt27) = .ok () rt29) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "hasattr" r = .ok g30 { r with rt := rt31 }) →
    (methodParts (g30) (rt31) = .ok none (rt31)) →
    (isFunction (g30) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (g30) (withSelf (.null) [call3, .str "_is_owned"]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call32) (rt33) = .ok true rt35) →
    (∀ ctx, om.getAttr ctx (call3) "_is_owned" (rt35) = .ok a37 rt36) →
    (∀ ctx, om.setAttr ctx (arg0) "_is_owned" (a37) (rt36) = .ok () rt38) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "_deque" r = .ok g39 { r with rt := rt40 }) →
    (methodParts (g39) (rt40) = .ok none (rt40)) →
    (isFunction (g39) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (g39) (withSelf (.null) []) [] (rt40) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (call41) (rt42) = .ok () rt43) →
    ∀ fuel : Nat, evalFrame P om (fuel + 56) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt9 rt11 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt27 rt29 rt31 rt33 rt35 rt37 rt39 rt40 : Rt) (arg1 g1 call3 arg0 a7 a10 a13 g15 call17 g21 call23 a28 g30 call32 g36 call38 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "RLock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (call3) (rt4) = .ok () rt5) →
    (∀ ctx, om.getAttr ctx (call3) "acquire" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "acquire" (a7) (rt6) = .ok () rt8) →
    (∀ ctx, om.getAttr ctx (call3) "release" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "release" (a10) (rt9) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (call3) "locked" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "locked" (a13) (rt12) = .ok () rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "hasattr" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [call3, .str "_release_save"]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "hasattr" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g21) (rt22) = .ok none (rt22)) →
    (isFunction (g21) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [call3, .str "_acquire_restore"]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call23) (rt24) = .ok true rt26) →
    (∀ ctx, om.getAttr ctx (call3) "_acquire_restore" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "_acquire_restore" (a28) (rt27) = .ok () rt29) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "hasattr" r = .ok g30 { r with rt := rt31 }) →
    (methodParts (g30) (rt31) = .ok none (rt31)) →
    (isFunction (g30) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (g30) (withSelf (.null) [call3, .str "_is_owned"]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call32) (rt33) = .ok false rt35) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt35 → loadGlobal e "_deque" r = .ok g36 { r with rt := rt37 }) →
    (methodParts (g36) (rt37) = .ok none (rt37)) →
    (isFunction (g36) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (g36) (withSelf (.null) []) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (call38) (rt39) = .ok () rt40) →
    ∀ fuel : Nat, evalFrame P om (fuel + 51) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt9 rt11 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt33 rt35 rt37 rt39 rt40 : Rt) (arg1 g1 call3 arg0 a7 a10 a13 g15 call17 g21 call23 g27 call29 a34 g36 call38 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "RLock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (call3) (rt4) = .ok () rt5) →
    (∀ ctx, om.getAttr ctx (call3) "acquire" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "acquire" (a7) (rt6) = .ok () rt8) →
    (∀ ctx, om.getAttr ctx (call3) "release" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "release" (a10) (rt9) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (call3) "locked" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "locked" (a13) (rt12) = .ok () rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "hasattr" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [call3, .str "_release_save"]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "hasattr" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g21) (rt22) = .ok none (rt22)) →
    (isFunction (g21) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [call3, .str "_acquire_restore"]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call23) (rt24) = .ok false rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "hasattr" r = .ok g27 { r with rt := rt28 }) →
    (methodParts (g27) (rt28) = .ok none (rt28)) →
    (isFunction (g27) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (g27) (withSelf (.null) [call3, .str "_is_owned"]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call29) (rt30) = .ok true rt32) →
    (∀ ctx, om.getAttr ctx (call3) "_is_owned" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.setAttr ctx (arg0) "_is_owned" (a34) (rt33) = .ok () rt35) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt35 → loadGlobal e "_deque" r = .ok g36 { r with rt := rt37 }) →
    (methodParts (g36) (rt37) = .ok none (rt37)) →
    (isFunction (g36) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (g36) (withSelf (.null) []) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (call38) (rt39) = .ok () rt40) →
    ∀ fuel : Nat, evalFrame P om (fuel + 51) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt9 rt11 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt37 : Rt) (arg1 g1 call3 arg0 a7 a10 a13 g15 call17 g21 call23 g27 call29 g33 call35 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "RLock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (call3) (rt4) = .ok () rt5) →
    (∀ ctx, om.getAttr ctx (call3) "acquire" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "acquire" (a7) (rt6) = .ok () rt8) →
    (∀ ctx, om.getAttr ctx (call3) "release" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "release" (a10) (rt9) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (call3) "locked" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "locked" (a13) (rt12) = .ok () rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "hasattr" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [call3, .str "_release_save"]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "hasattr" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g21) (rt22) = .ok none (rt22)) →
    (isFunction (g21) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [call3, .str "_acquire_restore"]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call23) (rt24) = .ok false rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "hasattr" r = .ok g27 { r with rt := rt28 }) →
    (methodParts (g27) (rt28) = .ok none (rt28)) →
    (isFunction (g27) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (g27) (withSelf (.null) [call3, .str "_is_owned"]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call29) (rt30) = .ok false rt32) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt32 → loadGlobal e "_deque" r = .ok g33 { r with rt := rt34 }) →
    (methodParts (g33) (rt34) = .ok none (rt34)) →
    (isFunction (g33) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (g33) (withSelf (.null) []) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (call35) (rt36) = .ok () rt37) →
    ∀ fuel : Nat, evalFrame P om (fuel + 46) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt5 rt7 rt8 rt10 rt12 rt14 rt16 rt17 rt19 rt21 rt23 rt25 rt26 rt28 rt30 rt32 rt34 rt35 rt37 rt39 rt41 rt42 : Rt) (arg1 arg0 a3 a6 a9 g11 call13 a18 g20 call22 a27 g29 call31 a36 g38 call40 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.getAttr ctx (arg1) "acquire" (rt1) = .ok a3 rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "acquire" (a3) (rt2) = .ok () rt4) →
    (∀ ctx, om.getAttr ctx (arg1) "release" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "release" (a6) (rt5) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg1) "locked" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "locked" (a9) (rt8) = .ok () rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "hasattr" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg1, .str "_release_save"]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ ctx, om.getAttr ctx (arg1) "_release_save" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.setAttr ctx (arg0) "_release_save" (a18) (rt17) = .ok () rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "hasattr" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g20) (rt21) = .ok none (rt21)) →
    (isFunction (g20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [arg1, .str "_acquire_restore"]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call22) (rt23) = .ok true rt25) →
    (∀ ctx, om.getAttr ctx (arg1) "_acquire_restore" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "_acquire_restore" (a27) (rt26) = .ok () rt28) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "hasattr" r = .ok g29 { r with rt := rt30 }) →
    (methodParts (g29) (rt30) = .ok none (rt30)) →
    (isFunction (g29) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (g29) (withSelf (.null) [arg1, .str "_is_owned"]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call31) (rt32) = .ok true rt34) →
    (∀ ctx, om.getAttr ctx (arg1) "_is_owned" (rt34) = .ok a36 rt35) →
    (∀ ctx, om.setAttr ctx (arg0) "_is_owned" (a36) (rt35) = .ok () rt37) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt37 → loadGlobal e "_deque" r = .ok g38 { r with rt := rt39 }) →
    (methodParts (g38) (rt39) = .ok none (rt39)) →
    (isFunction (g38) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (g38) (withSelf (.null) []) [] (rt39) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (call40) (rt41) = .ok () rt42) →
    ∀ fuel : Nat, evalFrame P om (fuel + 57) f none rt = .ok (.none) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt5 rt7 rt8 rt10 rt12 rt14 rt16 rt17 rt19 rt21 rt23 rt25 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt39 : Rt) (arg1 arg0 a3 a6 a9 g11 call13 a18 g20 call22 a27 g29 call31 g35 call37 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.getAttr ctx (arg1) "acquire" (rt1) = .ok a3 rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "acquire" (a3) (rt2) = .ok () rt4) →
    (∀ ctx, om.getAttr ctx (arg1) "release" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "release" (a6) (rt5) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg1) "locked" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "locked" (a9) (rt8) = .ok () rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "hasattr" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg1, .str "_release_save"]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ ctx, om.getAttr ctx (arg1) "_release_save" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.setAttr ctx (arg0) "_release_save" (a18) (rt17) = .ok () rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "hasattr" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g20) (rt21) = .ok none (rt21)) →
    (isFunction (g20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [arg1, .str "_acquire_restore"]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call22) (rt23) = .ok true rt25) →
    (∀ ctx, om.getAttr ctx (arg1) "_acquire_restore" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "_acquire_restore" (a27) (rt26) = .ok () rt28) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "hasattr" r = .ok g29 { r with rt := rt30 }) →
    (methodParts (g29) (rt30) = .ok none (rt30)) →
    (isFunction (g29) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (g29) (withSelf (.null) [arg1, .str "_is_owned"]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call31) (rt32) = .ok false rt34) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "_deque" r = .ok g35 { r with rt := rt36 }) →
    (methodParts (g35) (rt36) = .ok none (rt36)) →
    (isFunction (g35) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (g35) (withSelf (.null) []) [] (rt36) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (call37) (rt38) = .ok () rt39) →
    ∀ fuel : Nat, evalFrame P om (fuel + 52) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt5 rt7 rt8 rt10 rt12 rt14 rt16 rt17 rt19 rt21 rt23 rt25 rt27 rt29 rt31 rt32 rt34 rt36 rt38 rt39 : Rt) (arg1 arg0 a3 a6 a9 g11 call13 a18 g20 call22 g26 call28 a33 g35 call37 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.getAttr ctx (arg1) "acquire" (rt1) = .ok a3 rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "acquire" (a3) (rt2) = .ok () rt4) →
    (∀ ctx, om.getAttr ctx (arg1) "release" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "release" (a6) (rt5) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg1) "locked" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "locked" (a9) (rt8) = .ok () rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "hasattr" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg1, .str "_release_save"]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ ctx, om.getAttr ctx (arg1) "_release_save" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.setAttr ctx (arg0) "_release_save" (a18) (rt17) = .ok () rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "hasattr" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g20) (rt21) = .ok none (rt21)) →
    (isFunction (g20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [arg1, .str "_acquire_restore"]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call22) (rt23) = .ok false rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "hasattr" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (g26) (rt27) = .ok none (rt27)) →
    (isFunction (g26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [arg1, .str "_is_owned"]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call28) (rt29) = .ok true rt31) →
    (∀ ctx, om.getAttr ctx (arg1) "_is_owned" (rt31) = .ok a33 rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "_is_owned" (a33) (rt32) = .ok () rt34) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "_deque" r = .ok g35 { r with rt := rt36 }) →
    (methodParts (g35) (rt36) = .ok none (rt36)) →
    (isFunction (g35) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (g35) (withSelf (.null) []) [] (rt36) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (call37) (rt38) = .ok () rt39) →
    ∀ fuel : Nat, evalFrame P om (fuel + 52) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt5 rt7 rt8 rt10 rt12 rt14 rt16 rt17 rt19 rt21 rt23 rt25 rt27 rt29 rt31 rt33 rt35 rt36 : Rt) (arg1 arg0 a3 a6 a9 g11 call13 a18 g20 call22 g26 call28 g32 call34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.getAttr ctx (arg1) "acquire" (rt1) = .ok a3 rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "acquire" (a3) (rt2) = .ok () rt4) →
    (∀ ctx, om.getAttr ctx (arg1) "release" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "release" (a6) (rt5) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg1) "locked" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "locked" (a9) (rt8) = .ok () rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "hasattr" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg1, .str "_release_save"]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ ctx, om.getAttr ctx (arg1) "_release_save" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.setAttr ctx (arg0) "_release_save" (a18) (rt17) = .ok () rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "hasattr" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g20) (rt21) = .ok none (rt21)) →
    (isFunction (g20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [arg1, .str "_acquire_restore"]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call22) (rt23) = .ok false rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "hasattr" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (g26) (rt27) = .ok none (rt27)) →
    (isFunction (g26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [arg1, .str "_is_owned"]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call28) (rt29) = .ok false rt31) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "_deque" r = .ok g32 { r with rt := rt33 }) →
    (methodParts (g32) (rt33) = .ok none (rt33)) →
    (isFunction (g32) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (g32) (withSelf (.null) []) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (call34) (rt35) = .ok () rt36) →
    ∀ fuel : Nat, evalFrame P om (fuel + 47) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt5 rt7 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt29 rt31 rt33 rt35 rt36 : Rt) (arg1 arg0 a3 a6 a9 g11 call13 g17 call19 g23 call25 a30 g32 call34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.getAttr ctx (arg1) "acquire" (rt1) = .ok a3 rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "acquire" (a3) (rt2) = .ok () rt4) →
    (∀ ctx, om.getAttr ctx (arg1) "release" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "release" (a6) (rt5) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg1) "locked" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "locked" (a9) (rt8) = .ok () rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "hasattr" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg1, .str "_release_save"]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "hasattr" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [arg1, .str "_acquire_restore"]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "hasattr" r = .ok g23 { r with rt := rt24 }) →
    (methodParts (g23) (rt24) = .ok none (rt24)) →
    (isFunction (g23) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [arg1, .str "_is_owned"]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call25) (rt26) = .ok true rt28) →
    (∀ ctx, om.getAttr ctx (arg1) "_is_owned" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.setAttr ctx (arg0) "_is_owned" (a30) (rt29) = .ok () rt31) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "_deque" r = .ok g32 { r with rt := rt33 }) →
    (methodParts (g32) (rt33) = .ok none (rt33)) →
    (isFunction (g32) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (g32) (withSelf (.null) []) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (call34) (rt35) = .ok () rt36) →
    ∀ fuel : Nat, evalFrame P om (fuel + 47) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt5 rt7 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt33 : Rt) (arg1 arg0 a3 a6 a9 g11 call13 g17 call19 g23 call25 g29 call31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.getAttr ctx (arg1) "acquire" (rt1) = .ok a3 rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "acquire" (a3) (rt2) = .ok () rt4) →
    (∀ ctx, om.getAttr ctx (arg1) "release" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "release" (a6) (rt5) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg1) "locked" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "locked" (a9) (rt8) = .ok () rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "hasattr" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg1, .str "_release_save"]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "hasattr" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [arg1, .str "_acquire_restore"]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "hasattr" r = .ok g23 { r with rt := rt24 }) →
    (methodParts (g23) (rt24) = .ok none (rt24)) →
    (isFunction (g23) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [arg1, .str "_is_owned"]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call25) (rt26) = .ok false rt28) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "_deque" r = .ok g29 { r with rt := rt30 }) →
    (methodParts (g29) (rt30) = .ok none (rt30)) →
    (isFunction (g29) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (g29) (withSelf (.null) []) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (call31) (rt32) = .ok () rt33) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 })

theorem w17aq_Lib_threading_py_Condition___init___wp : w17aq_Lib_threading_py_Condition___init___spec := by
  unfold w17aq_Lib_threading_py_Condition___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_threading_py_Semaphore___repr___code : Code :=
{
  name := "__repr__"
  qualname := "Semaphore.__repr__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "<", .str ".", .str " at ", .str "#x", .str ": value=", .str ">"]
  names := #["__class__", "__module__", "__qualname__", "id", "_value"]
  localsplusnames := #["self", "cls"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .BUILD_STRING, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_threading_py_Semaphore___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Semaphore___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt12 rt14 rt16 rt17 rt20 : Rt) (arg0 a2 a4 fmt5 a8 fmt9 g11 call13 fmt15 a18 fmt19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Semaphore___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (a2) "__module__" (rt1) = .ok a4 rt3) →
    (∀ sv, (a4) ≠ .str sv) →
    (∀ ctx, om.format ctx (a4) .null (rt3) = .ok fmt5 rt6) →
    (∀ ctx, om.getAttr ctx (a2) "__qualname__" (rt6) = .ok a8 rt7) →
    (∀ sv, (a8) ≠ .str sv) →
    (∀ ctx, om.format ctx (a8) .null (rt7) = .ok fmt9 rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "id" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg0]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.format ctx (call13) (.str "#x") (rt14) = .ok fmt15 rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_value" (rt16) = .ok a18 rt17) →
    (∀ sv, (a18) ≠ .str sv) →
    (∀ ctx, om.format ctx (a18) .null (rt17) = .ok fmt19 rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.str (String.join (([Val.str "<", fmt5, Val.str ".", fmt9, Val.str " at ", fmt15, Val.str ": value=", fmt19, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w17aq_Lib_threading_py_Semaphore___repr___wp : w17aq_Lib_threading_py_Semaphore___repr___spec := by
  unfold w17aq_Lib_threading_py_Semaphore___repr___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_threading_py_BoundedSemaphore___repr___code : Code :=
{
  name := "__repr__"
  qualname := "BoundedSemaphore.__repr__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 11
  consts := #[.str "<", .str ".", .str " at ", .str "#x", .str ": value=", .str "/", .str ">"]
  names := #["__class__", "__module__", "__qualname__", "id", "_value", "_initial_value"]
  localsplusnames := #["self", "cls"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .BUILD_STRING, arg := 11 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_threading_py_BoundedSemaphore___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_BoundedSemaphore___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt12 rt14 rt16 rt17 rt20 rt21 rt24 : Rt) (arg0 a2 a4 fmt5 a8 fmt9 g11 call13 fmt15 a18 fmt19 a22 fmt23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_BoundedSemaphore___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (a2) "__module__" (rt1) = .ok a4 rt3) →
    (∀ sv, (a4) ≠ .str sv) →
    (∀ ctx, om.format ctx (a4) .null (rt3) = .ok fmt5 rt6) →
    (∀ ctx, om.getAttr ctx (a2) "__qualname__" (rt6) = .ok a8 rt7) →
    (∀ sv, (a8) ≠ .str sv) →
    (∀ ctx, om.format ctx (a8) .null (rt7) = .ok fmt9 rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "id" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg0]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.format ctx (call13) (.str "#x") (rt14) = .ok fmt15 rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_value" (rt16) = .ok a18 rt17) →
    (∀ sv, (a18) ≠ .str sv) →
    (∀ ctx, om.format ctx (a18) .null (rt17) = .ok fmt19 rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_initial_value" (rt20) = .ok a22 rt21) →
    (∀ sv, (a22) ≠ .str sv) →
    (∀ ctx, om.format ctx (a22) .null (rt21) = .ok fmt23 rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.str (String.join (([Val.str "<", fmt5, Val.str ".", fmt9, Val.str " at ", fmt15, Val.str ": value=", fmt19, Val.str "/", fmt23, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 })

theorem w17aq_Lib_threading_py_BoundedSemaphore___repr___wp : w17aq_Lib_threading_py_BoundedSemaphore___repr___spec := by
  unfold w17aq_Lib_threading_py_BoundedSemaphore___repr___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_threading_py_Barrier___repr___code : Code :=
{
  name := "__repr__"
  qualname := "Barrier.__repr__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 11
  consts := #[.str "<", .str ".", .str " at ", .str "#x", .str ": broken>", .str ": waiters=", .str "/", .str ">"]
  names := #["__class__", "broken", "__module__", "__qualname__", "id", "n_waiting", "parties"]
  localsplusnames := #["self", "cls"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_STRING, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .BUILD_STRING, arg := 11 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_threading_py_Barrier___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Barrier___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt11 rt14 rt16 rt18 rt20 : Rt) (arg0 a2 a4 a8 fmt9 a12 fmt13 g15 call17 fmt19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Barrier___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "broken" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ ctx, om.getAttr ctx (a2) "__module__" (rt6) = .ok a8 rt7) →
    (∀ sv, (a8) ≠ .str sv) →
    (∀ ctx, om.format ctx (a8) .null (rt7) = .ok fmt9 rt10) →
    (∀ ctx, om.getAttr ctx (a2) "__qualname__" (rt10) = .ok a12 rt11) →
    (∀ sv, (a12) ≠ .str sv) →
    (∀ ctx, om.format ctx (a12) .null (rt11) = .ok fmt13 rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "id" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg0]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.format ctx (call17) (.str "#x") (rt18) = .ok fmt19 rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.str (String.join (([Val.str "<", fmt9, Val.str ".", fmt13, Val.str " at ", fmt19, Val.str ": broken>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt11 rt14 rt16 rt18 rt20 rt21 rt24 rt25 rt28 : Rt) (arg0 a2 a4 a8 fmt9 a12 fmt13 g15 call17 fmt19 a22 fmt23 a26 fmt27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Barrier___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "broken" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ ctx, om.getAttr ctx (a2) "__module__" (rt6) = .ok a8 rt7) →
    (∀ sv, (a8) ≠ .str sv) →
    (∀ ctx, om.format ctx (a8) .null (rt7) = .ok fmt9 rt10) →
    (∀ ctx, om.getAttr ctx (a2) "__qualname__" (rt10) = .ok a12 rt11) →
    (∀ sv, (a12) ≠ .str sv) →
    (∀ ctx, om.format ctx (a12) .null (rt11) = .ok fmt13 rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "id" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg0]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.format ctx (call17) (.str "#x") (rt18) = .ok fmt19 rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "n_waiting" (rt20) = .ok a22 rt21) →
    (∀ sv, (a22) ≠ .str sv) →
    (∀ ctx, om.format ctx (a22) .null (rt21) = .ok fmt23 rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "parties" (rt24) = .ok a26 rt25) →
    (∀ sv, (a26) ≠ .str sv) →
    (∀ ctx, om.format ctx (a26) .null (rt25) = .ok fmt27 rt28) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.str (String.join (([Val.str "<", fmt9, Val.str ".", fmt13, Val.str " at ", fmt19, Val.str ": waiters=", fmt23, Val.str "/", fmt27, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 })

theorem w17aq_Lib_threading_py_Barrier___repr___wp : w17aq_Lib_threading_py_Barrier___repr___spec := by
  unfold w17aq_Lib_threading_py_Barrier___repr___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_threading_py_Barrier__break_code : Code :=
{
  name := "_break"
  qualname := "Barrier._break"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.int (2), .int (-2)]
  names := #["_state", "_cond", "notify_all"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_threading_py_Barrier__break_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Barrier__break_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "_state" (.int (-2)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt8 : Rt) (arg0 a3 m5 self6 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Barrier__break_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "_state" (.int (-2)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "_cond" (rt1) = .ok a3 rt2) →
    (∀ ctx, om.getMethod ctx (a3) "notify_all" (rt2) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) []) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w17aq_Lib_threading_py_Barrier__break_wp : w17aq_Lib_threading_py_Barrier__break_spec := by
  unfold w17aq_Lib_threading_py_Barrier__break_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_threading_py__concurrent_tee___next___code : Code :=
{
  name := "__next__"
  qualname := "_concurrent_tee.__next__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.int (1)]
  names := #["link", "lock", "next", "iterator"]
  localsplusnames := #["self", "link", "value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BUILD_LIST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_LOAD_FAST, arg := 32 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 27 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[173, 43, 65, 43, 5, 193, 43, 11, 65, 59, 9]
}

def w17aq_Lib_threading_py__concurrent_tee___next___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py__concurrent_tee___next___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "link" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt7 rt8 : Rt) (arg0 a2 res3 u5 u6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py__concurrent_tee___next___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "link" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 26 (a2) (Val.int 1) (rt1) = .ok res3 rt4) →
    (res3 ≠ .none) →
    (∀ ctx, (unpackIterable om ctx (a2) 2 none : RM (List Val)) (rt4) = .ok [u5, u6] rt7) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "link" (u6) (rt7) = .ok () rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (u5) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 rt12 rt14 rt16 rt18 rt19 rt22 rt23 rt24 rt26 rt29 rt30 : Rt) (arg0 a2 res3 a6 sm7 sself8 sm10 sself11 call13 res15 g17 a20 call21 call25 u27 u28 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py__concurrent_tee___next___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "link" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 26 (a2) (Val.int 1) (rt1) = .ok res3 rt4) →
    (res3 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "lock" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 1) (rt5) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 26 (a2) (Val.int 1) (rt14) = .ok res15 rt16) →
    (res15 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "next" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (arg0) "iterator" (rt18) = .ok a20 rt19) →
    (methodParts (g17) (rt19) = .ok none (rt19)) →
    (isFunction (g17) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [a20]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.setItem ctx (a2) (Val.int 0) (call21) (rt22) = .ok () rt23) →
    (∀ ctx, om.setItem ctx (a2) (Val.int 1) (.ref (rt23).heap.size) ({ rt23 with heap := (rt23).heap.push (.list ([.none, .none] : List Val).toArray) }) = .ok () rt24) →
    (methodParts (sm7) (rt24) = .ok none (rt24)) →
    (isFunction (sm7) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (a2) 2 none : RM (List Val)) (rt26) = .ok [u27, u28] rt29) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "link" (u28) (rt29) = .ok () rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 48) f none rt = .ok (u27) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 rt12 rt14 rt16 rt18 rt21 rt22 : Rt) (arg0 a2 res3 a6 sm7 sself8 sm10 sself11 call13 res15 call17 u19 u20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py__concurrent_tee___next___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "link" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 26 (a2) (Val.int 1) (rt1) = .ok res3 rt4) →
    (res3 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "lock" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 1) (rt5) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 26 (a2) (Val.int 1) (rt14) = .ok res15 rt16) →
    (res15 ≠ .none) →
    (methodParts (sm7) (rt16) = .ok none (rt16)) →
    (isFunction (sm7) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (a2) 2 none : RM (List Val)) (rt18) = .ok [u19, u20] rt21) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "link" (u20) (rt21) = .ok () rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (u19) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w17aq_Lib_threading_py__concurrent_tee___next___wp : w17aq_Lib_threading_py__concurrent_tee___next___spec := by
  unfold w17aq_Lib_threading_py__concurrent_tee___next___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_threading_py_Thread_start_code (k_3 : Val) : Code :=
{
  name := "start"
  qualname := "Thread.start"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Start the thread's activity.\n\nIt must be called at most once per thread object. It arranges for the\nobject's run() method to be invoked in a separate thread of control.\n\nThis method will raise a RuntimeError if called more than once on the\nsame thread object.\n\n", .str "thread.__init__() not called", .str "threads can only be started once", k_3]
  names := #["_initialized", "RuntimeError", "_started", "is_set", "_active_limbo_lock", "_limbo", "_context", "_sys", "flags", "thread_inherit_context", "_contextvars", "copy_context", "Context", "_start_joinable_thread", "_bootstrap", "_os_thread_handle", "daemon", "Exception", "wait"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 86 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 26 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 188 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 52 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .DELETE_SUBSCR, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RAISE_VARARGS, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RAISE_VARARGS, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 24, 10, 68, 22, 5, 195, 14, 44, 68, 41, 0, 196, 22, 11, 68, 38, 9, 196, 41, 25, 69, 39, 3, 197, 2, 8, 69, 19, 7, 197, 10, 9, 69, 39, 3, 197, 19, 11, 69, 35, 11, 197, 30, 9, 69, 39, 3]
}

def w17aq_Lib_threading_py_Thread_start_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Thread_start_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_initialized" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt10 : Rt) (k_3 arg0 a2 g5 call7 ev9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Thread_start_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_initialized" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "RuntimeError" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [.str "thread.__init__() not called"]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call7) (Val.null) (rt8) = .error (.exc ev9) rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .error (.exc (ev9)) (excFinalRt P { f with instrPtr := 30 } (ev9) (rt10))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt11 rt13 rt15 rt17 rt19 : Rt) (k_3 arg0 a2 a6 m8 self9 call10 g14 call16 ev18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Thread_start_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_initialized" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_started" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "is_set" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "RuntimeError" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [.str "threads can only be started once"]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call16) (Val.null) (rt17) = .error (.exc ev18) rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .error (.exc (ev18)) (excFinalRt P { f with instrPtr := 73 } (ev18) (rt19))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt11 rt13 rt15 rt18 rt21 rt23 rt25 rt26 rt28 rt29 rt32 rt33 rt35 rt37 rt41 rt42 rt44 rt48 : Rt) (k_3 arg0 a2 a6 m8 self9 call10 g14 sm16 sself17 sm19 sself20 call22 g24 call27 a30 g31 a34 a36 a38 callkw40 a43 m45 self46 call47 : Val) (kw39 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Thread_start_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_initialized" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_started" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "is_set" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok false rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "_active_limbo_lock" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.lookupSpecial ctx (g14) (specialName 1) (rt15) = .ok (some (sm16, sself17)) rt18) →
    (∀ ctx, om.lookupSpecial ctx (g14) (specialName 0) (rt18) = .ok (some (sm19, sself20)) rt21) →
    (methodParts (sm19) (rt21) = .ok none (rt21)) →
    (isFunction (sm19) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (sm19) (withSelf (sself20) []) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "_limbo" r = .ok g24 { r with rt := rt25 }) →
    (∀ ctx, om.setItem ctx (g24) (arg0) (arg0) (rt25) = .ok () rt26) →
    (methodParts (sm16) (rt26) = .ok none (rt26)) →
    (isFunction (sm16) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (sm16) (withSelf (sself17) [.none, .none, .none]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_context" (rt28) = .ok a30 rt29) →
    (a30 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "_start_joinable_thread" r = .ok g31 { r with rt := rt32 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_bootstrap" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "_os_thread_handle" (rt33) = .ok a36 rt35) →
    (∀ ctx, om.getAttr ctx (arg0) "daemon" (rt35) = .ok a38 rt37) →
    (kwNames (k_3) (rt37) = .ok kw39 (rt37)) →
    (methodParts (g31) (rt37) = .ok none (rt37)) →
    (isFunction (g31) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (g31) (withSelf (.null) [a34, a36, a38]) kw39 (rt37) = .ok callkw40 rt41) →
    (rt41.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_started" (rt41) = .ok a43 rt42) →
    (∀ ctx, om.getMethod ctx (a43) "wait" (rt42) = .ok (m45, self46) rt44) →
    (methodParts (m45) (rt44) = .ok none (rt44)) →
    (isFunction (m45) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m45) (withSelf (self46) []) [] (rt44) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 50) f none rt = .ok (.none) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt11 rt13 rt15 rt18 rt21 rt23 rt25 rt26 rt28 rt29 rt32 rt33 rt35 rt38 rt40 rt41 rt44 rt45 rt47 rt48 rt50 rt52 rt56 rt57 rt59 rt63 : Rt) (k_3 arg0 a2 a6 m8 self9 call10 g14 sm16 sself17 sm19 sself20 call22 g24 call27 a30 g31 a34 a36 g39 a42 call43 g46 a49 a51 a53 callkw55 a58 m60 self61 call62 : Val) (kw54 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Thread_start_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_initialized" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_started" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "is_set" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok false rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "_active_limbo_lock" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.lookupSpecial ctx (g14) (specialName 1) (rt15) = .ok (some (sm16, sself17)) rt18) →
    (∀ ctx, om.lookupSpecial ctx (g14) (specialName 0) (rt18) = .ok (some (sm19, sself20)) rt21) →
    (methodParts (sm19) (rt21) = .ok none (rt21)) →
    (isFunction (sm19) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (sm19) (withSelf (sself20) []) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "_limbo" r = .ok g24 { r with rt := rt25 }) →
    (∀ ctx, om.setItem ctx (g24) (arg0) (arg0) (rt25) = .ok () rt26) →
    (methodParts (sm16) (rt26) = .ok none (rt26)) →
    (isFunction (sm16) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (sm16) (withSelf (sself17) [.none, .none, .none]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_context" (rt28) = .ok a30 rt29) →
    (a30 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "_sys" r = .ok g31 { r with rt := rt32 }) →
    (∀ ctx, om.getAttr ctx (g31) "flags" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.getAttr ctx (a34) "thread_inherit_context" (rt33) = .ok a36 rt35) →
    (∀ ctx, om.isTrue ctx (a36) (rt35) = .ok true rt38) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "_contextvars" r = .ok g39 { r with rt := rt40 }) →
    (∀ ctx, om.getAttr ctx (g39) "copy_context" (rt40) = .ok a42 rt41) →
    (methodParts (a42) (rt41) = .ok none (rt41)) →
    (isFunction (a42) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (a42) (withSelf (.null) []) [] (rt41) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (call43) (rt44) = .ok () rt45) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt45 → loadGlobal e "_start_joinable_thread" r = .ok g46 { r with rt := rt47 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_bootstrap" (rt47) = .ok a49 rt48) →
    (∀ ctx, om.getAttr ctx (arg0) "_os_thread_handle" (rt48) = .ok a51 rt50) →
    (∀ ctx, om.getAttr ctx (arg0) "daemon" (rt50) = .ok a53 rt52) →
    (kwNames (k_3) (rt52) = .ok kw54 (rt52)) →
    (methodParts (g46) (rt52) = .ok none (rt52)) →
    (isFunction (g46) (rt52) = .ok false (rt52)) →
    (∀ ctx, om.call ctx (g46) (withSelf (.null) [a49, a51, a53]) kw54 (rt52) = .ok callkw55 rt56) →
    (rt56.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_started" (rt56) = .ok a58 rt57) →
    (∀ ctx, om.getMethod ctx (a58) "wait" (rt57) = .ok (m60, self61) rt59) →
    (methodParts (m60) (rt59) = .ok none (rt59)) →
    (isFunction (m60) (rt59) = .ok false (rt59)) →
    (∀ ctx, om.call ctx (m60) (withSelf (self61) []) [] (rt59) = .ok call62 rt63) →
    (rt63.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 64) f none rt = .ok (.none) { rt63 with pyRecursionRemaining := (rt63).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt11 rt13 rt15 rt18 rt21 rt23 rt25 rt26 rt28 rt29 rt32 rt33 rt35 rt38 rt40 rt41 rt44 rt45 rt47 rt48 rt50 rt52 rt56 rt57 rt59 rt63 : Rt) (k_3 arg0 a2 a6 m8 self9 call10 g14 sm16 sself17 sm19 sself20 call22 g24 call27 a30 g31 a34 a36 g39 a42 call43 g46 a49 a51 a53 callkw55 a58 m60 self61 call62 : Val) (kw54 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Thread_start_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_initialized" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_started" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "is_set" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok false rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "_active_limbo_lock" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.lookupSpecial ctx (g14) (specialName 1) (rt15) = .ok (some (sm16, sself17)) rt18) →
    (∀ ctx, om.lookupSpecial ctx (g14) (specialName 0) (rt18) = .ok (some (sm19, sself20)) rt21) →
    (methodParts (sm19) (rt21) = .ok none (rt21)) →
    (isFunction (sm19) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (sm19) (withSelf (sself20) []) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "_limbo" r = .ok g24 { r with rt := rt25 }) →
    (∀ ctx, om.setItem ctx (g24) (arg0) (arg0) (rt25) = .ok () rt26) →
    (methodParts (sm16) (rt26) = .ok none (rt26)) →
    (isFunction (sm16) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (sm16) (withSelf (sself17) [.none, .none, .none]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_context" (rt28) = .ok a30 rt29) →
    (a30 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "_sys" r = .ok g31 { r with rt := rt32 }) →
    (∀ ctx, om.getAttr ctx (g31) "flags" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.getAttr ctx (a34) "thread_inherit_context" (rt33) = .ok a36 rt35) →
    (∀ ctx, om.isTrue ctx (a36) (rt35) = .ok false rt38) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "_contextvars" r = .ok g39 { r with rt := rt40 }) →
    (∀ ctx, om.getAttr ctx (g39) "Context" (rt40) = .ok a42 rt41) →
    (methodParts (a42) (rt41) = .ok none (rt41)) →
    (isFunction (a42) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (a42) (withSelf (.null) []) [] (rt41) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (call43) (rt44) = .ok () rt45) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt45 → loadGlobal e "_start_joinable_thread" r = .ok g46 { r with rt := rt47 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_bootstrap" (rt47) = .ok a49 rt48) →
    (∀ ctx, om.getAttr ctx (arg0) "_os_thread_handle" (rt48) = .ok a51 rt50) →
    (∀ ctx, om.getAttr ctx (arg0) "daemon" (rt50) = .ok a53 rt52) →
    (kwNames (k_3) (rt52) = .ok kw54 (rt52)) →
    (methodParts (g46) (rt52) = .ok none (rt52)) →
    (isFunction (g46) (rt52) = .ok false (rt52)) →
    (∀ ctx, om.call ctx (g46) (withSelf (.null) [a49, a51, a53]) kw54 (rt52) = .ok callkw55 rt56) →
    (rt56.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_started" (rt56) = .ok a58 rt57) →
    (∀ ctx, om.getMethod ctx (a58) "wait" (rt57) = .ok (m60, self61) rt59) →
    (methodParts (m60) (rt59) = .ok none (rt59)) →
    (isFunction (m60) (rt59) = .ok false (rt59)) →
    (∀ ctx, om.call ctx (m60) (withSelf (self61) []) [] (rt59) = .ok call62 rt63) →
    (rt63.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 62) f none rt = .ok (.none) { rt63 with pyRecursionRemaining := (rt63).pyRecursionRemaining + 1 })

theorem w17aq_Lib_threading_py_Thread_start_wp : w17aq_Lib_threading_py_Thread_start_spec := by
  unfold w17aq_Lib_threading_py_Thread_start_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_threading_py_Thread__bootstrap_inner_code : Code :=
{
  name := "_bootstrap_inner"
  qualname := "Thread._bootstrap_inner"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.none]
  names := #["_set_ident", "_HAVE_THREAD_NATIVE_ID", "_set_native_id", "_set_os_name", "_started", "set", "_active_limbo_lock", "_active", "_ident", "_limbo", "_trace_hook", "_sys", "settrace", "_profile_hook", "setprofile", "_context", "run", "_invoke_excepthook", "_delete"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .DELETE_SUBSCR, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 148 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 58 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 65, 36, 68, 57, 0, 193, 39, 27, 68, 14, 5, 194, 2, 65, 20, 68, 57, 0, 195, 23, 37, 68, 33, 0, 196, 14, 11, 68, 30, 9, 196, 25, 8, 68, 57, 0, 196, 33, 19, 68, 54, 3, 196, 52, 5, 68, 57, 0, 196, 57, 18, 69, 11, 3]
}

def w17aq_Lib_threading_py_Thread__bootstrap_inner_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 : Rt) (arg0 ev1 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Thread__bootstrap_inner_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_set_ident" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "_delete" (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt10 rt14 rt15 rt19 rt20 rt22 rt26 rt28 rt31 rt34 rt36 rt38 rt39 rt41 rt43 rt44 rt46 rt48 rt50 rt52 rt53 rt56 rt58 rt60 rt62 rt64 rt65 rt68 rt70 rt71 rt73 rt76 rt79 rt80 rt84 : Rt) (arg0 m2 self3 call4 g6 m11 self12 call13 m16 self17 call18 a21 m23 self24 call25 g27 sm29 sself30 sm32 sself33 call35 g37 a40 g42 call45 g47 g51 a54 g55 call57 g59 g63 a66 g67 call69 a72 m74 self75 a77 call78 m81 self82 call83 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Thread__bootstrap_inner_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_set_ident" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_HAVE_THREAD_NATIVE_ID" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.isTrue ctx (g6) (rt7) = .ok true rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_native_id" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_os_name" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_started" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.getMethod ctx (a21) "set" (rt20) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) []) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "_active_limbo_lock" r = .ok g27 { r with rt := rt28 }) →
    (∀ ctx, om.lookupSpecial ctx (g27) (specialName 1) (rt28) = .ok (some (sm29, sself30)) rt31) →
    (∀ ctx, om.lookupSpecial ctx (g27) (specialName 0) (rt31) = .ok (some (sm32, sself33)) rt34) →
    (methodParts (sm32) (rt34) = .ok none (rt34)) →
    (isFunction (sm32) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (sm32) (withSelf (sself33) []) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "_active" r = .ok g37 { r with rt := rt38 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_ident" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.setItem ctx (g37) (a40) (arg0) (rt39) = .ok () rt41) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt41 → loadGlobal e "_limbo" r = .ok g42 { r with rt := rt43 }) →
    (∀ ctx, om.delItem ctx (g42) (arg0) (rt43) = .ok () rt44) →
    (methodParts (sm29) (rt44) = .ok none (rt44)) →
    (isFunction (sm29) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (sm29) (withSelf (sself30) [.none, .none, .none]) [] (rt44) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt46 → loadGlobal e "_trace_hook" r = .ok g47 { r with rt := rt48 }) →
    (∀ ctx, om.isTrue ctx (g47) (rt48) = .ok true rt50) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt50 → loadGlobal e "_sys" r = .ok g51 { r with rt := rt52 }) →
    (∀ ctx, om.getAttr ctx (g51) "settrace" (rt52) = .ok a54 rt53) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt53 → loadGlobal e "_trace_hook" r = .ok g55 { r with rt := rt56 }) →
    (methodParts (a54) (rt56) = .ok none (rt56)) →
    (isFunction (a54) (rt56) = .ok false (rt56)) →
    (∀ ctx, om.call ctx (a54) (withSelf (.null) [g55]) [] (rt56) = .ok call57 rt58) →
    (rt58.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt58 → loadGlobal e "_profile_hook" r = .ok g59 { r with rt := rt60 }) →
    (∀ ctx, om.isTrue ctx (g59) (rt60) = .ok true rt62) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt62 → loadGlobal e "_sys" r = .ok g63 { r with rt := rt64 }) →
    (∀ ctx, om.getAttr ctx (g63) "setprofile" (rt64) = .ok a66 rt65) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt65 → loadGlobal e "_profile_hook" r = .ok g67 { r with rt := rt68 }) →
    (methodParts (a66) (rt68) = .ok none (rt68)) →
    (isFunction (a66) (rt68) = .ok false (rt68)) →
    (∀ ctx, om.call ctx (a66) (withSelf (.null) [g67]) [] (rt68) = .ok call69 rt70) →
    (rt70.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_context" (rt70) = .ok a72 rt71) →
    (∀ ctx, om.getMethod ctx (a72) "run" (rt71) = .ok (m74, self75) rt73) →
    (∀ ctx, om.getAttr ctx (arg0) "run" (rt73) = .ok a77 rt76) →
    (methodParts (m74) (rt76) = .ok none (rt76)) →
    (isFunction (m74) (rt76) = .ok false (rt76)) →
    (∀ ctx, om.call ctx (m74) (withSelf (self75) [a77]) [] (rt76) = .ok call78 rt79) →
    (rt79.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_delete" (rt79) = .ok (m81, self82) rt80) →
    (methodParts (m81) (rt80) = .ok none (rt80)) →
    (isFunction (m81) (rt80) = .ok false (rt80)) →
    (∀ ctx, om.call ctx (m81) (withSelf (self82) []) [] (rt80) = .ok call83 rt84) →
    (rt84.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 79) f none rt = .ok (.none) { rt84 with pyRecursionRemaining := (rt84).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt10 rt14 rt15 rt19 rt20 rt22 rt26 rt28 rt31 rt34 rt36 rt38 rt39 rt41 rt43 rt44 rt46 rt48 rt50 rt52 rt53 rt56 rt58 rt60 rt62 rt63 rt65 rt68 rt71 rt72 rt76 : Rt) (arg0 m2 self3 call4 g6 m11 self12 call13 m16 self17 call18 a21 m23 self24 call25 g27 sm29 sself30 sm32 sself33 call35 g37 a40 g42 call45 g47 g51 a54 g55 call57 g59 a64 m66 self67 a69 call70 m73 self74 call75 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Thread__bootstrap_inner_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_set_ident" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_HAVE_THREAD_NATIVE_ID" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.isTrue ctx (g6) (rt7) = .ok true rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_native_id" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_os_name" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_started" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.getMethod ctx (a21) "set" (rt20) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) []) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "_active_limbo_lock" r = .ok g27 { r with rt := rt28 }) →
    (∀ ctx, om.lookupSpecial ctx (g27) (specialName 1) (rt28) = .ok (some (sm29, sself30)) rt31) →
    (∀ ctx, om.lookupSpecial ctx (g27) (specialName 0) (rt31) = .ok (some (sm32, sself33)) rt34) →
    (methodParts (sm32) (rt34) = .ok none (rt34)) →
    (isFunction (sm32) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (sm32) (withSelf (sself33) []) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "_active" r = .ok g37 { r with rt := rt38 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_ident" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.setItem ctx (g37) (a40) (arg0) (rt39) = .ok () rt41) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt41 → loadGlobal e "_limbo" r = .ok g42 { r with rt := rt43 }) →
    (∀ ctx, om.delItem ctx (g42) (arg0) (rt43) = .ok () rt44) →
    (methodParts (sm29) (rt44) = .ok none (rt44)) →
    (isFunction (sm29) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (sm29) (withSelf (sself30) [.none, .none, .none]) [] (rt44) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt46 → loadGlobal e "_trace_hook" r = .ok g47 { r with rt := rt48 }) →
    (∀ ctx, om.isTrue ctx (g47) (rt48) = .ok true rt50) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt50 → loadGlobal e "_sys" r = .ok g51 { r with rt := rt52 }) →
    (∀ ctx, om.getAttr ctx (g51) "settrace" (rt52) = .ok a54 rt53) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt53 → loadGlobal e "_trace_hook" r = .ok g55 { r with rt := rt56 }) →
    (methodParts (a54) (rt56) = .ok none (rt56)) →
    (isFunction (a54) (rt56) = .ok false (rt56)) →
    (∀ ctx, om.call ctx (a54) (withSelf (.null) [g55]) [] (rt56) = .ok call57 rt58) →
    (rt58.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt58 → loadGlobal e "_profile_hook" r = .ok g59 { r with rt := rt60 }) →
    (∀ ctx, om.isTrue ctx (g59) (rt60) = .ok false rt62) →
    (∀ ctx, om.getAttr ctx (arg0) "_context" (rt62) = .ok a64 rt63) →
    (∀ ctx, om.getMethod ctx (a64) "run" (rt63) = .ok (m66, self67) rt65) →
    (∀ ctx, om.getAttr ctx (arg0) "run" (rt65) = .ok a69 rt68) →
    (methodParts (m66) (rt68) = .ok none (rt68)) →
    (isFunction (m66) (rt68) = .ok false (rt68)) →
    (∀ ctx, om.call ctx (m66) (withSelf (self67) [a69]) [] (rt68) = .ok call70 rt71) →
    (rt71.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_delete" (rt71) = .ok (m73, self74) rt72) →
    (methodParts (m73) (rt72) = .ok none (rt72)) →
    (isFunction (m73) (rt72) = .ok false (rt72)) →
    (∀ ctx, om.call ctx (m73) (withSelf (self74) []) [] (rt72) = .ok call75 rt76) →
    (rt76.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 72) f none rt = .ok (.none) { rt76 with pyRecursionRemaining := (rt76).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt10 rt14 rt15 rt19 rt20 rt22 rt26 rt28 rt31 rt34 rt36 rt38 rt39 rt41 rt43 rt44 rt46 rt48 rt50 rt52 rt54 rt56 rt57 rt60 rt62 rt63 rt65 rt68 rt71 rt72 rt76 : Rt) (arg0 m2 self3 call4 g6 m11 self12 call13 m16 self17 call18 a21 m23 self24 call25 g27 sm29 sself30 sm32 sself33 call35 g37 a40 g42 call45 g47 g51 g55 a58 g59 call61 a64 m66 self67 a69 call70 m73 self74 call75 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Thread__bootstrap_inner_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_set_ident" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_HAVE_THREAD_NATIVE_ID" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.isTrue ctx (g6) (rt7) = .ok true rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_native_id" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_os_name" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_started" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.getMethod ctx (a21) "set" (rt20) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) []) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "_active_limbo_lock" r = .ok g27 { r with rt := rt28 }) →
    (∀ ctx, om.lookupSpecial ctx (g27) (specialName 1) (rt28) = .ok (some (sm29, sself30)) rt31) →
    (∀ ctx, om.lookupSpecial ctx (g27) (specialName 0) (rt31) = .ok (some (sm32, sself33)) rt34) →
    (methodParts (sm32) (rt34) = .ok none (rt34)) →
    (isFunction (sm32) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (sm32) (withSelf (sself33) []) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "_active" r = .ok g37 { r with rt := rt38 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_ident" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.setItem ctx (g37) (a40) (arg0) (rt39) = .ok () rt41) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt41 → loadGlobal e "_limbo" r = .ok g42 { r with rt := rt43 }) →
    (∀ ctx, om.delItem ctx (g42) (arg0) (rt43) = .ok () rt44) →
    (methodParts (sm29) (rt44) = .ok none (rt44)) →
    (isFunction (sm29) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (sm29) (withSelf (sself30) [.none, .none, .none]) [] (rt44) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt46 → loadGlobal e "_trace_hook" r = .ok g47 { r with rt := rt48 }) →
    (∀ ctx, om.isTrue ctx (g47) (rt48) = .ok false rt50) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt50 → loadGlobal e "_profile_hook" r = .ok g51 { r with rt := rt52 }) →
    (∀ ctx, om.isTrue ctx (g51) (rt52) = .ok true rt54) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt54 → loadGlobal e "_sys" r = .ok g55 { r with rt := rt56 }) →
    (∀ ctx, om.getAttr ctx (g55) "setprofile" (rt56) = .ok a58 rt57) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt57 → loadGlobal e "_profile_hook" r = .ok g59 { r with rt := rt60 }) →
    (methodParts (a58) (rt60) = .ok none (rt60)) →
    (isFunction (a58) (rt60) = .ok false (rt60)) →
    (∀ ctx, om.call ctx (a58) (withSelf (.null) [g59]) [] (rt60) = .ok call61 rt62) →
    (rt62.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_context" (rt62) = .ok a64 rt63) →
    (∀ ctx, om.getMethod ctx (a64) "run" (rt63) = .ok (m66, self67) rt65) →
    (∀ ctx, om.getAttr ctx (arg0) "run" (rt65) = .ok a69 rt68) →
    (methodParts (m66) (rt68) = .ok none (rt68)) →
    (isFunction (m66) (rt68) = .ok false (rt68)) →
    (∀ ctx, om.call ctx (m66) (withSelf (self67) [a69]) [] (rt68) = .ok call70 rt71) →
    (rt71.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_delete" (rt71) = .ok (m73, self74) rt72) →
    (methodParts (m73) (rt72) = .ok none (rt72)) →
    (isFunction (m73) (rt72) = .ok false (rt72)) →
    (∀ ctx, om.call ctx (m73) (withSelf (self74) []) [] (rt72) = .ok call75 rt76) →
    (rt76.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 72) f none rt = .ok (.none) { rt76 with pyRecursionRemaining := (rt76).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt10 rt14 rt15 rt19 rt20 rt22 rt26 rt28 rt31 rt34 rt36 rt38 rt39 rt41 rt43 rt44 rt46 rt48 rt50 rt52 rt54 rt55 rt57 rt60 rt63 rt64 rt68 : Rt) (arg0 m2 self3 call4 g6 m11 self12 call13 m16 self17 call18 a21 m23 self24 call25 g27 sm29 sself30 sm32 sself33 call35 g37 a40 g42 call45 g47 g51 a56 m58 self59 a61 call62 m65 self66 call67 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Thread__bootstrap_inner_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_set_ident" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_HAVE_THREAD_NATIVE_ID" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.isTrue ctx (g6) (rt7) = .ok true rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_native_id" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_os_name" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_started" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.getMethod ctx (a21) "set" (rt20) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) []) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "_active_limbo_lock" r = .ok g27 { r with rt := rt28 }) →
    (∀ ctx, om.lookupSpecial ctx (g27) (specialName 1) (rt28) = .ok (some (sm29, sself30)) rt31) →
    (∀ ctx, om.lookupSpecial ctx (g27) (specialName 0) (rt31) = .ok (some (sm32, sself33)) rt34) →
    (methodParts (sm32) (rt34) = .ok none (rt34)) →
    (isFunction (sm32) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (sm32) (withSelf (sself33) []) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "_active" r = .ok g37 { r with rt := rt38 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_ident" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.setItem ctx (g37) (a40) (arg0) (rt39) = .ok () rt41) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt41 → loadGlobal e "_limbo" r = .ok g42 { r with rt := rt43 }) →
    (∀ ctx, om.delItem ctx (g42) (arg0) (rt43) = .ok () rt44) →
    (methodParts (sm29) (rt44) = .ok none (rt44)) →
    (isFunction (sm29) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (sm29) (withSelf (sself30) [.none, .none, .none]) [] (rt44) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt46 → loadGlobal e "_trace_hook" r = .ok g47 { r with rt := rt48 }) →
    (∀ ctx, om.isTrue ctx (g47) (rt48) = .ok false rt50) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt50 → loadGlobal e "_profile_hook" r = .ok g51 { r with rt := rt52 }) →
    (∀ ctx, om.isTrue ctx (g51) (rt52) = .ok false rt54) →
    (∀ ctx, om.getAttr ctx (arg0) "_context" (rt54) = .ok a56 rt55) →
    (∀ ctx, om.getMethod ctx (a56) "run" (rt55) = .ok (m58, self59) rt57) →
    (∀ ctx, om.getAttr ctx (arg0) "run" (rt57) = .ok a61 rt60) →
    (methodParts (m58) (rt60) = .ok none (rt60)) →
    (isFunction (m58) (rt60) = .ok false (rt60)) →
    (∀ ctx, om.call ctx (m58) (withSelf (self59) [a61]) [] (rt60) = .ok call62 rt63) →
    (rt63.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_delete" (rt63) = .ok (m65, self66) rt64) →
    (methodParts (m65) (rt64) = .ok none (rt64)) →
    (isFunction (m65) (rt64) = .ok false (rt64)) →
    (∀ ctx, om.call ctx (m65) (withSelf (self66) []) [] (rt64) = .ok call67 rt68) →
    (rt68.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 65) f none rt = .ok (.none) { rt68 with pyRecursionRemaining := (rt68).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt10 rt14 rt15 rt17 rt21 rt23 rt26 rt29 rt31 rt33 rt34 rt36 rt38 rt39 rt41 rt43 rt45 rt47 rt48 rt51 rt53 rt55 rt57 rt59 rt60 rt63 rt65 rt66 rt68 rt71 rt74 rt75 rt79 : Rt) (arg0 m2 self3 call4 g6 m11 self12 call13 a16 m18 self19 call20 g22 sm24 sself25 sm27 sself28 call30 g32 a35 g37 call40 g42 g46 a49 g50 call52 g54 g58 a61 g62 call64 a67 m69 self70 a72 call73 m76 self77 call78 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Thread__bootstrap_inner_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_set_ident" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_HAVE_THREAD_NATIVE_ID" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.isTrue ctx (g6) (rt7) = .ok false rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_os_name" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_started" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "set" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "_active_limbo_lock" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.lookupSpecial ctx (g22) (specialName 1) (rt23) = .ok (some (sm24, sself25)) rt26) →
    (∀ ctx, om.lookupSpecial ctx (g22) (specialName 0) (rt26) = .ok (some (sm27, sself28)) rt29) →
    (methodParts (sm27) (rt29) = .ok none (rt29)) →
    (isFunction (sm27) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (sm27) (withSelf (sself28) []) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "_active" r = .ok g32 { r with rt := rt33 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_ident" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.setItem ctx (g32) (a35) (arg0) (rt34) = .ok () rt36) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "_limbo" r = .ok g37 { r with rt := rt38 }) →
    (∀ ctx, om.delItem ctx (g37) (arg0) (rt38) = .ok () rt39) →
    (methodParts (sm24) (rt39) = .ok none (rt39)) →
    (isFunction (sm24) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (sm24) (withSelf (sself25) [.none, .none, .none]) [] (rt39) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt41 → loadGlobal e "_trace_hook" r = .ok g42 { r with rt := rt43 }) →
    (∀ ctx, om.isTrue ctx (g42) (rt43) = .ok true rt45) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt45 → loadGlobal e "_sys" r = .ok g46 { r with rt := rt47 }) →
    (∀ ctx, om.getAttr ctx (g46) "settrace" (rt47) = .ok a49 rt48) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt48 → loadGlobal e "_trace_hook" r = .ok g50 { r with rt := rt51 }) →
    (methodParts (a49) (rt51) = .ok none (rt51)) →
    (isFunction (a49) (rt51) = .ok false (rt51)) →
    (∀ ctx, om.call ctx (a49) (withSelf (.null) [g50]) [] (rt51) = .ok call52 rt53) →
    (rt53.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt53 → loadGlobal e "_profile_hook" r = .ok g54 { r with rt := rt55 }) →
    (∀ ctx, om.isTrue ctx (g54) (rt55) = .ok true rt57) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt57 → loadGlobal e "_sys" r = .ok g58 { r with rt := rt59 }) →
    (∀ ctx, om.getAttr ctx (g58) "setprofile" (rt59) = .ok a61 rt60) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt60 → loadGlobal e "_profile_hook" r = .ok g62 { r with rt := rt63 }) →
    (methodParts (a61) (rt63) = .ok none (rt63)) →
    (isFunction (a61) (rt63) = .ok false (rt63)) →
    (∀ ctx, om.call ctx (a61) (withSelf (.null) [g62]) [] (rt63) = .ok call64 rt65) →
    (rt65.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_context" (rt65) = .ok a67 rt66) →
    (∀ ctx, om.getMethod ctx (a67) "run" (rt66) = .ok (m69, self70) rt68) →
    (∀ ctx, om.getAttr ctx (arg0) "run" (rt68) = .ok a72 rt71) →
    (methodParts (m69) (rt71) = .ok none (rt71)) →
    (isFunction (m69) (rt71) = .ok false (rt71)) →
    (∀ ctx, om.call ctx (m69) (withSelf (self70) [a72]) [] (rt71) = .ok call73 rt74) →
    (rt74.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_delete" (rt74) = .ok (m76, self77) rt75) →
    (methodParts (m76) (rt75) = .ok none (rt75)) →
    (isFunction (m76) (rt75) = .ok false (rt75)) →
    (∀ ctx, om.call ctx (m76) (withSelf (self77) []) [] (rt75) = .ok call78 rt79) →
    (rt79.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 74) f none rt = .ok (.none) { rt79 with pyRecursionRemaining := (rt79).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt10 rt14 rt15 rt17 rt21 rt23 rt26 rt29 rt31 rt33 rt34 rt36 rt38 rt39 rt41 rt43 rt45 rt47 rt48 rt51 rt53 rt55 rt57 rt58 rt60 rt63 rt66 rt67 rt71 : Rt) (arg0 m2 self3 call4 g6 m11 self12 call13 a16 m18 self19 call20 g22 sm24 sself25 sm27 sself28 call30 g32 a35 g37 call40 g42 g46 a49 g50 call52 g54 a59 m61 self62 a64 call65 m68 self69 call70 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Thread__bootstrap_inner_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_set_ident" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_HAVE_THREAD_NATIVE_ID" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.isTrue ctx (g6) (rt7) = .ok false rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_os_name" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_started" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "set" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "_active_limbo_lock" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.lookupSpecial ctx (g22) (specialName 1) (rt23) = .ok (some (sm24, sself25)) rt26) →
    (∀ ctx, om.lookupSpecial ctx (g22) (specialName 0) (rt26) = .ok (some (sm27, sself28)) rt29) →
    (methodParts (sm27) (rt29) = .ok none (rt29)) →
    (isFunction (sm27) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (sm27) (withSelf (sself28) []) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "_active" r = .ok g32 { r with rt := rt33 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_ident" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.setItem ctx (g32) (a35) (arg0) (rt34) = .ok () rt36) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "_limbo" r = .ok g37 { r with rt := rt38 }) →
    (∀ ctx, om.delItem ctx (g37) (arg0) (rt38) = .ok () rt39) →
    (methodParts (sm24) (rt39) = .ok none (rt39)) →
    (isFunction (sm24) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (sm24) (withSelf (sself25) [.none, .none, .none]) [] (rt39) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt41 → loadGlobal e "_trace_hook" r = .ok g42 { r with rt := rt43 }) →
    (∀ ctx, om.isTrue ctx (g42) (rt43) = .ok true rt45) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt45 → loadGlobal e "_sys" r = .ok g46 { r with rt := rt47 }) →
    (∀ ctx, om.getAttr ctx (g46) "settrace" (rt47) = .ok a49 rt48) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt48 → loadGlobal e "_trace_hook" r = .ok g50 { r with rt := rt51 }) →
    (methodParts (a49) (rt51) = .ok none (rt51)) →
    (isFunction (a49) (rt51) = .ok false (rt51)) →
    (∀ ctx, om.call ctx (a49) (withSelf (.null) [g50]) [] (rt51) = .ok call52 rt53) →
    (rt53.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt53 → loadGlobal e "_profile_hook" r = .ok g54 { r with rt := rt55 }) →
    (∀ ctx, om.isTrue ctx (g54) (rt55) = .ok false rt57) →
    (∀ ctx, om.getAttr ctx (arg0) "_context" (rt57) = .ok a59 rt58) →
    (∀ ctx, om.getMethod ctx (a59) "run" (rt58) = .ok (m61, self62) rt60) →
    (∀ ctx, om.getAttr ctx (arg0) "run" (rt60) = .ok a64 rt63) →
    (methodParts (m61) (rt63) = .ok none (rt63)) →
    (isFunction (m61) (rt63) = .ok false (rt63)) →
    (∀ ctx, om.call ctx (m61) (withSelf (self62) [a64]) [] (rt63) = .ok call65 rt66) →
    (rt66.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_delete" (rt66) = .ok (m68, self69) rt67) →
    (methodParts (m68) (rt67) = .ok none (rt67)) →
    (isFunction (m68) (rt67) = .ok false (rt67)) →
    (∀ ctx, om.call ctx (m68) (withSelf (self69) []) [] (rt67) = .ok call70 rt71) →
    (rt71.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 67) f none rt = .ok (.none) { rt71 with pyRecursionRemaining := (rt71).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt10 rt14 rt15 rt17 rt21 rt23 rt26 rt29 rt31 rt33 rt34 rt36 rt38 rt39 rt41 rt43 rt45 rt47 rt49 rt51 rt52 rt55 rt57 rt58 rt60 rt63 rt66 rt67 rt71 : Rt) (arg0 m2 self3 call4 g6 m11 self12 call13 a16 m18 self19 call20 g22 sm24 sself25 sm27 sself28 call30 g32 a35 g37 call40 g42 g46 g50 a53 g54 call56 a59 m61 self62 a64 call65 m68 self69 call70 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Thread__bootstrap_inner_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_set_ident" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_HAVE_THREAD_NATIVE_ID" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.isTrue ctx (g6) (rt7) = .ok false rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_os_name" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_started" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "set" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "_active_limbo_lock" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.lookupSpecial ctx (g22) (specialName 1) (rt23) = .ok (some (sm24, sself25)) rt26) →
    (∀ ctx, om.lookupSpecial ctx (g22) (specialName 0) (rt26) = .ok (some (sm27, sself28)) rt29) →
    (methodParts (sm27) (rt29) = .ok none (rt29)) →
    (isFunction (sm27) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (sm27) (withSelf (sself28) []) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "_active" r = .ok g32 { r with rt := rt33 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_ident" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.setItem ctx (g32) (a35) (arg0) (rt34) = .ok () rt36) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "_limbo" r = .ok g37 { r with rt := rt38 }) →
    (∀ ctx, om.delItem ctx (g37) (arg0) (rt38) = .ok () rt39) →
    (methodParts (sm24) (rt39) = .ok none (rt39)) →
    (isFunction (sm24) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (sm24) (withSelf (sself25) [.none, .none, .none]) [] (rt39) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt41 → loadGlobal e "_trace_hook" r = .ok g42 { r with rt := rt43 }) →
    (∀ ctx, om.isTrue ctx (g42) (rt43) = .ok false rt45) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt45 → loadGlobal e "_profile_hook" r = .ok g46 { r with rt := rt47 }) →
    (∀ ctx, om.isTrue ctx (g46) (rt47) = .ok true rt49) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt49 → loadGlobal e "_sys" r = .ok g50 { r with rt := rt51 }) →
    (∀ ctx, om.getAttr ctx (g50) "setprofile" (rt51) = .ok a53 rt52) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt52 → loadGlobal e "_profile_hook" r = .ok g54 { r with rt := rt55 }) →
    (methodParts (a53) (rt55) = .ok none (rt55)) →
    (isFunction (a53) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (a53) (withSelf (.null) [g54]) [] (rt55) = .ok call56 rt57) →
    (rt57.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_context" (rt57) = .ok a59 rt58) →
    (∀ ctx, om.getMethod ctx (a59) "run" (rt58) = .ok (m61, self62) rt60) →
    (∀ ctx, om.getAttr ctx (arg0) "run" (rt60) = .ok a64 rt63) →
    (methodParts (m61) (rt63) = .ok none (rt63)) →
    (isFunction (m61) (rt63) = .ok false (rt63)) →
    (∀ ctx, om.call ctx (m61) (withSelf (self62) [a64]) [] (rt63) = .ok call65 rt66) →
    (rt66.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_delete" (rt66) = .ok (m68, self69) rt67) →
    (methodParts (m68) (rt67) = .ok none (rt67)) →
    (isFunction (m68) (rt67) = .ok false (rt67)) →
    (∀ ctx, om.call ctx (m68) (withSelf (self69) []) [] (rt67) = .ok call70 rt71) →
    (rt71.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 67) f none rt = .ok (.none) { rt71 with pyRecursionRemaining := (rt71).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt10 rt14 rt15 rt17 rt21 rt23 rt26 rt29 rt31 rt33 rt34 rt36 rt38 rt39 rt41 rt43 rt45 rt47 rt49 rt50 rt52 rt55 rt58 rt59 rt63 : Rt) (arg0 m2 self3 call4 g6 m11 self12 call13 a16 m18 self19 call20 g22 sm24 sself25 sm27 sself28 call30 g32 a35 g37 call40 g42 g46 a51 m53 self54 a56 call57 m60 self61 call62 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Thread__bootstrap_inner_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_set_ident" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_HAVE_THREAD_NATIVE_ID" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.isTrue ctx (g6) (rt7) = .ok false rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_os_name" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_started" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "set" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "_active_limbo_lock" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.lookupSpecial ctx (g22) (specialName 1) (rt23) = .ok (some (sm24, sself25)) rt26) →
    (∀ ctx, om.lookupSpecial ctx (g22) (specialName 0) (rt26) = .ok (some (sm27, sself28)) rt29) →
    (methodParts (sm27) (rt29) = .ok none (rt29)) →
    (isFunction (sm27) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (sm27) (withSelf (sself28) []) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "_active" r = .ok g32 { r with rt := rt33 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_ident" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.setItem ctx (g32) (a35) (arg0) (rt34) = .ok () rt36) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "_limbo" r = .ok g37 { r with rt := rt38 }) →
    (∀ ctx, om.delItem ctx (g37) (arg0) (rt38) = .ok () rt39) →
    (methodParts (sm24) (rt39) = .ok none (rt39)) →
    (isFunction (sm24) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (sm24) (withSelf (sself25) [.none, .none, .none]) [] (rt39) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt41 → loadGlobal e "_trace_hook" r = .ok g42 { r with rt := rt43 }) →
    (∀ ctx, om.isTrue ctx (g42) (rt43) = .ok false rt45) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt45 → loadGlobal e "_profile_hook" r = .ok g46 { r with rt := rt47 }) →
    (∀ ctx, om.isTrue ctx (g46) (rt47) = .ok false rt49) →
    (∀ ctx, om.getAttr ctx (arg0) "_context" (rt49) = .ok a51 rt50) →
    (∀ ctx, om.getMethod ctx (a51) "run" (rt50) = .ok (m53, self54) rt52) →
    (∀ ctx, om.getAttr ctx (arg0) "run" (rt52) = .ok a56 rt55) →
    (methodParts (m53) (rt55) = .ok none (rt55)) →
    (isFunction (m53) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (m53) (withSelf (self54) [a56]) [] (rt55) = .ok call57 rt58) →
    (rt58.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_delete" (rt58) = .ok (m60, self61) rt59) →
    (methodParts (m60) (rt59) = .ok none (rt59)) →
    (isFunction (m60) (rt59) = .ok false (rt59)) →
    (∀ ctx, om.call ctx (m60) (withSelf (self61) []) [] (rt59) = .ok call62 rt63) →
    (rt63.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 60) f none rt = .ok (.none) { rt63 with pyRecursionRemaining := (rt63).pyRecursionRemaining + 1 })

theorem w17aq_Lib_threading_py_Thread__bootstrap_inner_wp : w17aq_Lib_threading_py_Thread__bootstrap_inner_spec := by
  unfold w17aq_Lib_threading_py_Thread__bootstrap_inner_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17aq_Lib_threading_py_Timer___init___code : Code :=
{
  name := "__init__"
  qualname := "Timer.__init__"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["Thread", "__init__", "interval", "function", "args", "kwargs", "Event", "finished"]
  localsplusnames := #["self", "interval", "function", "args", "kwargs"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .JUMP_FORWARD, arg := 1 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .POP_JUMP_IF_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 4 }, { op := .JUMP_FORWARD, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17aq_Lib_threading_py_Timer___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Timer___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Thread" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt9 rt10 rt12 rt13 rt14 rt16 rt18 rt19 : Rt) (g1 m4 self5 arg0 call6 arg1 arg2 arg3 arg4 mp11 g15 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Timer___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Thread" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__init__" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "interval" (arg1) (rt7) = .ok () rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "function" (arg2) (rt8) = .ok () rt9) →
    (arg3 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "args" (.ref (rt9).heap.size) ({ rt9 with heap := (rt9).heap.push (.list ([] : List Val).toArray) }) = .ok () rt10) →
    (arg4 = .none) →
    (mkDict (rt10) = .ok mp11 rt12) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp11) : RM Unit) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "kwargs" (mp11) (rt13) = .ok () rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "Event" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) []) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "finished" (call17) (rt18) = .ok () rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt9 rt10 rt11 rt13 rt15 rt16 : Rt) (g1 m4 self5 arg0 call6 arg1 arg2 arg3 arg4 g12 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Timer___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Thread" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__init__" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "interval" (arg1) (rt7) = .ok () rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "function" (arg2) (rt8) = .ok () rt9) →
    (arg3 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "args" (.ref (rt9).heap.size) ({ rt9 with heap := (rt9).heap.push (.list ([] : List Val).toArray) }) = .ok () rt10) →
    (arg4 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "kwargs" (arg4) (rt10) = .ok () rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "Event" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (g12) (rt13) = .ok none (rt13)) →
    (isFunction (g12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) []) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "finished" (call14) (rt15) = .ok () rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt9 rt10 rt12 rt13 rt14 rt16 rt18 rt19 : Rt) (g1 m4 self5 arg0 call6 arg1 arg2 arg3 arg4 mp11 g15 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Timer___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Thread" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__init__" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "interval" (arg1) (rt7) = .ok () rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "function" (arg2) (rt8) = .ok () rt9) →
    (arg3 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "args" (arg3) (rt9) = .ok () rt10) →
    (arg4 = .none) →
    (mkDict (rt10) = .ok mp11 rt12) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp11) : RM Unit) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "kwargs" (mp11) (rt13) = .ok () rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "Event" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) []) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "finished" (call17) (rt18) = .ok () rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt9 rt10 rt11 rt13 rt15 rt16 : Rt) (g1 m4 self5 arg0 call6 arg1 arg2 arg3 arg4 g12 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17aq_Lib_threading_py_Timer___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Thread" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__init__" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "interval" (arg1) (rt7) = .ok () rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "function" (arg2) (rt8) = .ok () rt9) →
    (arg3 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "args" (arg3) (rt9) = .ok () rt10) →
    (arg4 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "kwargs" (arg4) (rt10) = .ok () rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "Event" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (g12) (rt13) = .ok none (rt13)) →
    (isFunction (g12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) []) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "finished" (call14) (rt15) = .ok () rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w17aq_Lib_threading_py_Timer___init___wp : w17aq_Lib_threading_py_Timer___init___spec := by
  unfold w17aq_Lib_threading_py_Timer___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w17aq-Lib-sysconfig---init---py--init-config-vars"
    pyFile := "Lib/sysconfig/__init__.py"
    pyFns := ["_init_config_vars"]
    statement := "Certified bytecode WP with E37 blind external spec (16/16 non-trivial mutants killed, 1 paths, sha256=26454a3a87230a70)."
    source := "Lib/sysconfig/__init__.py:_init_config_vars"
    status := .proven
    prop := ``w17aq_Lib_sysconfig___init___py__init_config_vars_spec
    thm := some ``w17aq_Lib_sysconfig___init___py__init_config_vars_wp },
  { id := "bytecode-wp-w17aq-Lib-sysconfig---init---py-get-config-vars"
    pyFile := "Lib/sysconfig/__init__.py"
    pyFns := ["get_config_vars"]
    statement := "Certified bytecode WP with E37 blind external spec (9/10 non-trivial mutants killed, 7 paths, sha256=dc270c2fa7d99187)."
    source := "Lib/sysconfig/__init__.py:get_config_vars"
    status := .proven
    prop := ``w17aq_Lib_sysconfig___init___py_get_config_vars_spec
    thm := some ``w17aq_Lib_sysconfig___init___py_get_config_vars_wp },
  { id := "bytecode-wp-w17aq-Lib-sysconfig---main---py--print-config-dict"
    pyFile := "Lib/sysconfig/__main__.py"
    pyFns := ["_print_config_dict"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 3 paths, sha256=f4350e6b9da3dcb8)."
    source := "Lib/sysconfig/__main__.py:_print_config_dict"
    status := .proven
    prop := ``w17aq_Lib_sysconfig___main___py__print_config_dict_spec
    thm := some ``w17aq_Lib_sysconfig___main___py__print_config_dict_wp },
  { id := "bytecode-wp-w17aq-Lib-sysconfig---main---py--print-dict"
    pyFile := "Lib/sysconfig/__main__.py"
    pyFns := ["_print_dict"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 2 paths, sha256=260dfedc1b55d5fb)."
    source := "Lib/sysconfig/__main__.py:_print_dict"
    status := .proven
    prop := ``w17aq_Lib_sysconfig___main___py__print_dict_spec
    thm := some ``w17aq_Lib_sysconfig___main___py__print_dict_wp },
  { id := "bytecode-wp-w17aq-Lib-sysconfig---main---py--main"
    pyFile := "Lib/sysconfig/__main__.py"
    pyFns := ["_main"]
    statement := "Certified bytecode WP with E37 blind external spec (11/11 non-trivial mutants killed, 3 paths, sha256=85f1adac171c839d)."
    source := "Lib/sysconfig/__main__.py:_main"
    status := .proven
    prop := ``w17aq_Lib_sysconfig___main___py__main_spec
    thm := some ``w17aq_Lib_sysconfig___main___py__main_wp },
  { id := "bytecode-wp-w17aq-Lib-tabnanny-py-errprint"
    pyFile := "Lib/tabnanny.py"
    pyFns := ["errprint"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 3 paths, sha256=1ab6fbba7e95e42f)."
    source := "Lib/tabnanny.py:errprint"
    status := .proven
    prop := ``w17aq_Lib_tabnanny_py_errprint_spec
    thm := some ``w17aq_Lib_tabnanny_py_errprint_wp },
  { id := "bytecode-wp-w17aq-Lib-tabnanny-py-Whitespace-not-equal-witness"
    pyFile := "Lib/tabnanny.py"
    pyFns := ["Whitespace.not_equal_witness"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 2 paths, sha256=8f53d766ba1ba389)."
    source := "Lib/tabnanny.py:Whitespace.not_equal_witness"
    status := .proven
    prop := ``w17aq_Lib_tabnanny_py_Whitespace_not_equal_witness_spec
    thm := some ``w17aq_Lib_tabnanny_py_Whitespace_not_equal_witness_wp },
  { id := "bytecode-wp-w17aq-Lib-tabnanny-py-Whitespace-not-less-witness"
    pyFile := "Lib/tabnanny.py"
    pyFns := ["Whitespace.not_less_witness"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 2 paths, sha256=8ac5375171662ee7)."
    source := "Lib/tabnanny.py:Whitespace.not_less_witness"
    status := .proven
    prop := ``w17aq_Lib_tabnanny_py_Whitespace_not_less_witness_spec
    thm := some ``w17aq_Lib_tabnanny_py_Whitespace_not_less_witness_wp },
  { id := "bytecode-wp-w17aq-Lib-tempfile-py--exists"
    pyFile := "Lib/tempfile.py"
    pyFns := ["_exists"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=5076d4bfc98f0d94)."
    source := "Lib/tempfile.py:_exists"
    status := .proven
    prop := ``w17aq_Lib_tempfile_py__exists_spec
    thm := some ``w17aq_Lib_tempfile_py__exists_wp },
  { id := "bytecode-wp-w17aq-Lib-tempfile-py--candidate-tempdir-list"
    pyFile := "Lib/tempfile.py"
    pyFns := ["_candidate_tempdir_list"]
    statement := "Certified bytecode WP with E37 blind external spec (9/16 non-trivial mutants killed, 1 paths, sha256=c8947ce0259799b6)."
    source := "Lib/tempfile.py:_candidate_tempdir_list"
    status := .proven
    prop := ``w17aq_Lib_tempfile_py__candidate_tempdir_list_spec
    thm := some ``w17aq_Lib_tempfile_py__candidate_tempdir_list_wp },
  { id := "bytecode-wp-w17aq-Lib-tempfile-py--get-default-tempdir"
    pyFile := "Lib/tempfile.py"
    pyFns := ["_get_default_tempdir"]
    statement := "Certified bytecode WP with E37 blind external spec (11/12 non-trivial mutants killed, 3 paths, sha256=4fd7b3339c55caab)."
    source := "Lib/tempfile.py:_get_default_tempdir"
    status := .proven
    prop := ``w17aq_Lib_tempfile_py__get_default_tempdir_spec
    thm := some ``w17aq_Lib_tempfile_py__get_default_tempdir_wp },
  { id := "bytecode-wp-w17aq-Lib-tempfile-py--get-candidate-names"
    pyFile := "Lib/tempfile.py"
    pyFns := ["_get_candidate_names"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 4 paths, sha256=1135f59f57014028)."
    source := "Lib/tempfile.py:_get_candidate_names"
    status := .proven
    prop := ``w17aq_Lib_tempfile_py__get_candidate_names_spec
    thm := some ``w17aq_Lib_tempfile_py__get_candidate_names_wp },
  { id := "bytecode-wp-w17aq-Lib-tempfile-py--resetflags"
    pyFile := "Lib/tempfile.py"
    pyFns := ["_resetflags"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=2c125b4a4de22963)."
    source := "Lib/tempfile.py:_resetflags"
    status := .proven
    prop := ``w17aq_Lib_tempfile_py__resetflags_spec
    thm := some ``w17aq_Lib_tempfile_py__resetflags_wp },
  { id := "bytecode-wp-w17aq-Lib-tempfile-py--resetperms-at"
    pyFile := "Lib/tempfile.py"
    pyFns := ["_resetperms_at"]
    statement := "Certified bytecode WP with E37 blind external spec (9/11 non-trivial mutants killed, 7 paths, sha256=fe00d52b4c37c98d)."
    source := "Lib/tempfile.py:_resetperms_at"
    status := .proven
    prop := ``w17aq_Lib_tempfile_py__resetperms_at_spec
    thm := some ``w17aq_Lib_tempfile_py__resetperms_at_wp },
  { id := "bytecode-wp-w17aq-Lib-tempfile-py--gettempdir"
    pyFile := "Lib/tempfile.py"
    pyFns := ["_gettempdir"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 4 paths, sha256=1135f59f57014028)."
    source := "Lib/tempfile.py:_gettempdir"
    status := .proven
    prop := ``w17aq_Lib_tempfile_py__gettempdir_spec
    thm := some ``w17aq_Lib_tempfile_py__gettempdir_wp },
  { id := "bytecode-wp-w17aq-Lib-tempfile-py--TemporaryFileCloser---init--"
    pyFile := "Lib/tempfile.py"
    pyFns := ["_TemporaryFileCloser.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=02be8a7e4c196b61)."
    source := "Lib/tempfile.py:_TemporaryFileCloser.__init__"
    status := .proven
    prop := ``w17aq_Lib_tempfile_py__TemporaryFileCloser___init___spec
    thm := some ``w17aq_Lib_tempfile_py__TemporaryFileCloser___init___wp },
  { id := "bytecode-wp-w17aq-Lib-tempfile-py--TemporaryFileWrapper---init--"
    pyFile := "Lib/tempfile.py"
    pyFns := ["_TemporaryFileWrapper.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 2 paths, sha256=51a25a45f6e47a1d)."
    source := "Lib/tempfile.py:_TemporaryFileWrapper.__init__"
    status := .proven
    prop := ``w17aq_Lib_tempfile_py__TemporaryFileWrapper___init___spec
    thm := some ``w17aq_Lib_tempfile_py__TemporaryFileWrapper___init___wp },
  { id := "bytecode-wp-w17aq-Lib-tempfile-py-SpooledTemporaryFile---del--"
    pyFile := "Lib/tempfile.py"
    pyFns := ["SpooledTemporaryFile.__del__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 3 paths, sha256=7ee8babfc195d9eb)."
    source := "Lib/tempfile.py:SpooledTemporaryFile.__del__"
    status := .proven
    prop := ``w17aq_Lib_tempfile_py_SpooledTemporaryFile___del___spec
    thm := some ``w17aq_Lib_tempfile_py_SpooledTemporaryFile___del___wp },
  { id := "bytecode-wp-w17aq-Lib-tempfile-py-SpooledTemporaryFile-mode"
    pyFile := "Lib/tempfile.py"
    pyFns := ["SpooledTemporaryFile.mode"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=2d14b8fdd85a0a45)."
    source := "Lib/tempfile.py:SpooledTemporaryFile.mode"
    status := .proven
    prop := ``w17aq_Lib_tempfile_py_SpooledTemporaryFile_mode_spec
    thm := some ``w17aq_Lib_tempfile_py_SpooledTemporaryFile_mode_wp },
  { id := "bytecode-wp-w17aq-Lib-tempfile-py-TemporaryDirectory--cleanup"
    pyFile := "Lib/tempfile.py"
    pyFns := ["TemporaryDirectory._cleanup"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=eb672280ca12aa4f)."
    source := "Lib/tempfile.py:TemporaryDirectory._cleanup"
    status := .proven
    prop := ``w17aq_Lib_tempfile_py_TemporaryDirectory__cleanup_spec
    thm := some ``w17aq_Lib_tempfile_py_TemporaryDirectory__cleanup_wp },
  { id := "bytecode-wp-w17aq-Lib-tempfile-py-TemporaryDirectory-cleanup"
    pyFile := "Lib/tempfile.py"
    pyFns := ["TemporaryDirectory.cleanup"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 4 paths, sha256=d0ea3f29f4178b8f)."
    source := "Lib/tempfile.py:TemporaryDirectory.cleanup"
    status := .proven
    prop := ``w17aq_Lib_tempfile_py_TemporaryDirectory_cleanup_spec
    thm := some ``w17aq_Lib_tempfile_py_TemporaryDirectory_cleanup_wp },
  { id := "bytecode-wp-w17aq-Lib-threading-py-Condition---init--"
    pyFile := "Lib/threading.py"
    pyFns := ["Condition.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (6/8 non-trivial mutants killed, 16 paths, sha256=06657e36a7687db5)."
    source := "Lib/threading.py:Condition.__init__"
    status := .proven
    prop := ``w17aq_Lib_threading_py_Condition___init___spec
    thm := some ``w17aq_Lib_threading_py_Condition___init___wp },
  { id := "bytecode-wp-w17aq-Lib-threading-py-Semaphore---repr--"
    pyFile := "Lib/threading.py"
    pyFns := ["Semaphore.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 2 paths, sha256=b8e5a743de2bc62b)."
    source := "Lib/threading.py:Semaphore.__repr__"
    status := .proven
    prop := ``w17aq_Lib_threading_py_Semaphore___repr___spec
    thm := some ``w17aq_Lib_threading_py_Semaphore___repr___wp },
  { id := "bytecode-wp-w17aq-Lib-threading-py-BoundedSemaphore---repr--"
    pyFile := "Lib/threading.py"
    pyFns := ["BoundedSemaphore.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 2 paths, sha256=8d57f5e0b2ccb25a)."
    source := "Lib/threading.py:BoundedSemaphore.__repr__"
    status := .proven
    prop := ``w17aq_Lib_threading_py_BoundedSemaphore___repr___spec
    thm := some ``w17aq_Lib_threading_py_BoundedSemaphore___repr___wp },
  { id := "bytecode-wp-w17aq-Lib-threading-py-Barrier---repr--"
    pyFile := "Lib/threading.py"
    pyFns := ["Barrier.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (13/13 non-trivial mutants killed, 3 paths, sha256=29e26dabd0cda825)."
    source := "Lib/threading.py:Barrier.__repr__"
    status := .proven
    prop := ``w17aq_Lib_threading_py_Barrier___repr___spec
    thm := some ``w17aq_Lib_threading_py_Barrier___repr___wp },
  { id := "bytecode-wp-w17aq-Lib-threading-py-Barrier--break"
    pyFile := "Lib/threading.py"
    pyFns := ["Barrier._break"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=fafe92295ae1ab04)."
    source := "Lib/threading.py:Barrier._break"
    status := .proven
    prop := ``w17aq_Lib_threading_py_Barrier__break_spec
    thm := some ``w17aq_Lib_threading_py_Barrier__break_wp },
  { id := "bytecode-wp-w17aq-Lib-threading-py--concurrent-tee---next--"
    pyFile := "Lib/threading.py"
    pyFns := ["_concurrent_tee.__next__"]
    statement := "Certified bytecode WP with E37 blind external spec (8/8 non-trivial mutants killed, 4 paths, sha256=c142d9fc36335766)."
    source := "Lib/threading.py:_concurrent_tee.__next__"
    status := .proven
    prop := ``w17aq_Lib_threading_py__concurrent_tee___next___spec
    thm := some ``w17aq_Lib_threading_py__concurrent_tee___next___wp },
  { id := "bytecode-wp-w17aq-Lib-threading-py-Thread-start"
    pyFile := "Lib/threading.py"
    pyFns := ["Thread.start"]
    statement := "Certified bytecode WP with E37 blind external spec (9/10 non-trivial mutants killed, 6 paths, sha256=33a85d65692ce318)."
    source := "Lib/threading.py:Thread.start"
    status := .proven
    prop := ``w17aq_Lib_threading_py_Thread_start_spec
    thm := some ``w17aq_Lib_threading_py_Thread_start_wp },
  { id := "bytecode-wp-w17aq-Lib-threading-py-Thread--bootstrap-inner"
    pyFile := "Lib/threading.py"
    pyFns := ["Thread._bootstrap_inner"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 9 paths, sha256=aeb423e0a4d4469a)."
    source := "Lib/threading.py:Thread._bootstrap_inner"
    status := .proven
    prop := ``w17aq_Lib_threading_py_Thread__bootstrap_inner_spec
    thm := some ``w17aq_Lib_threading_py_Thread__bootstrap_inner_wp },
  { id := "bytecode-wp-w17aq-Lib-threading-py-Timer---init--"
    pyFile := "Lib/threading.py"
    pyFns := ["Timer.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 5 paths, sha256=53593eb1d7072a05)."
    source := "Lib/threading.py:Timer.__init__"
    status := .proven
    prop := ``w17aq_Lib_threading_py_Timer___init___spec
    thm := some ``w17aq_Lib_threading_py_Timer___init___wp }
]

end PyLean.Bytecode.Wave17aq
