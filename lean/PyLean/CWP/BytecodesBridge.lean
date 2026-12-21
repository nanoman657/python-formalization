import PyLean.Registry
import PyLean.Bytecode.Opcode

namespace PyLean.CWP.BytecodesBridge

open PyLean.Registry PyLean.Bytecode

set_option maxRecDepth 2000

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:260-260` (`opcode:INSTRUMENTED_RESUME`). -/
def bc_INSTRUMENTED_RESUME_L260_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_RESUME.toNat) = some Op.INSTRUMENTED_RESUME ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_RESUME a = 0 ∧ numPushed Op.INSTRUMENTED_RESUME a = 0)

theorem bc_INSTRUMENTED_RESUME_L260_thm : bc_INSTRUMENTED_RESUME_L260_spec := by
  unfold bc_INSTRUMENTED_RESUME_L260_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:409-409` (`opcode:INSTRUMENTED_END_FOR`). -/
def bc_INSTRUMENTED_END_FOR_L409_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_END_FOR.toNat) = some Op.INSTRUMENTED_END_FOR ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_END_FOR a = 3 ∧ numPushed Op.INSTRUMENTED_END_FOR a = 2)

theorem bc_INSTRUMENTED_END_FOR_L409_thm : bc_INSTRUMENTED_END_FOR_L409_spec := by
  unfold bc_INSTRUMENTED_END_FOR_L409_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:421-421` (`opcode:INSTRUMENTED_POP_ITER`). -/
def bc_INSTRUMENTED_POP_ITER_L421_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_POP_ITER.toNat) = some Op.INSTRUMENTED_POP_ITER ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_POP_ITER a = 2 ∧ numPushed Op.INSTRUMENTED_POP_ITER a = 0)

theorem bc_INSTRUMENTED_POP_ITER_L421_thm : bc_INSTRUMENTED_POP_ITER_L421_spec := by
  unfold bc_INSTRUMENTED_POP_ITER_L421_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:436-436` (`opcode:INSTRUMENTED_END_SEND`). -/
def bc_INSTRUMENTED_END_SEND_L436_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_END_SEND.toNat) = some Op.INSTRUMENTED_END_SEND ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_END_SEND a = 3 ∧ numPushed Op.INSTRUMENTED_END_SEND a = 1)

theorem bc_INSTRUMENTED_END_SEND_L436_thm : bc_INSTRUMENTED_END_SEND_L436_spec := by
  unfold bc_INSTRUMENTED_END_SEND_L436_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:597-597` (`opcode:TO_BOOL_ALWAYS_TRUE`). -/
def bc_TO_BOOL_ALWAYS_TRUE_L597_spec : Prop :=
  Op.ofNat? (Op.TO_BOOL_ALWAYS_TRUE.toNat) = some Op.TO_BOOL_ALWAYS_TRUE ∧
  (∀ a : Nat, numPopped Op.TO_BOOL_ALWAYS_TRUE a = 1 ∧ numPushed Op.TO_BOOL_ALWAYS_TRUE a = 1)

theorem bc_TO_BOOL_ALWAYS_TRUE_L597_thm : bc_TO_BOOL_ALWAYS_TRUE_L597_spec := by
  unfold bc_TO_BOOL_ALWAYS_TRUE_L597_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:1066-1066` (`opcode:BINARY_OP_EXTEND`). -/
def bc_BINARY_OP_EXTEND_L1066_spec : Prop :=
  Op.ofNat? (Op.BINARY_OP_EXTEND.toNat) = some Op.BINARY_OP_EXTEND ∧
  (∀ a : Nat, numPopped Op.BINARY_OP_EXTEND a = 2 ∧ numPushed Op.BINARY_OP_EXTEND a = 1)

theorem bc_BINARY_OP_EXTEND_L1066_thm : bc_BINARY_OP_EXTEND_L1066_spec := by
  unfold bc_BINARY_OP_EXTEND_L1066_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:1069-1069` (`opcode:BINARY_OP_INPLACE_ADD_UNICODE`). -/
def bc_BINARY_OP_INPLACE_ADD_UNICODE_L1069_spec : Prop :=
  Op.ofNat? (Op.BINARY_OP_INPLACE_ADD_UNICODE.toNat) = some Op.BINARY_OP_INPLACE_ADD_UNICODE ∧
  (∀ a : Nat, numPopped Op.BINARY_OP_INPLACE_ADD_UNICODE a = 2 ∧ numPushed Op.BINARY_OP_INPLACE_ADD_UNICODE a = 1)

theorem bc_BINARY_OP_INPLACE_ADD_UNICODE_L1069_thm : bc_BINARY_OP_INPLACE_ADD_UNICODE_L1069_spec := by
  unfold bc_BINARY_OP_INPLACE_ADD_UNICODE_L1069_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:1108-1108` (`opcode:BINARY_SLICE`). -/
def bc_BINARY_SLICE_L1108_spec : Prop :=
  Op.ofNat? (Op.BINARY_SLICE.toNat) = some Op.BINARY_SLICE ∧
  (∀ a : Nat, numPopped Op.BINARY_SLICE a = 3 ∧ numPushed Op.BINARY_SLICE a = 1)

theorem bc_BINARY_SLICE_L1108_thm : bc_BINARY_SLICE_L1108_spec := by
  unfold bc_BINARY_SLICE_L1108_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:1132-1132` (`opcode:STORE_SLICE`). -/
def bc_STORE_SLICE_L1132_spec : Prop :=
  Op.ofNat? (Op.STORE_SLICE.toNat) = some Op.STORE_SLICE ∧
  (∀ a : Nat, numPopped Op.STORE_SLICE a = 4 ∧ numPushed Op.STORE_SLICE a = 0)

theorem bc_STORE_SLICE_L1132_thm : bc_STORE_SLICE_L1132_spec := by
  unfold bc_STORE_SLICE_L1132_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:1164-1164` (`opcode:BINARY_OP_SUBSCR_LIST_SLICE`). -/
def bc_BINARY_OP_SUBSCR_LIST_SLICE_L1164_spec : Prop :=
  Op.ofNat? (Op.BINARY_OP_SUBSCR_LIST_SLICE.toNat) = some Op.BINARY_OP_SUBSCR_LIST_SLICE ∧
  (∀ a : Nat, numPopped Op.BINARY_OP_SUBSCR_LIST_SLICE a = 2 ∧ numPushed Op.BINARY_OP_SUBSCR_LIST_SLICE a = 1)

theorem bc_BINARY_OP_SUBSCR_LIST_SLICE_L1164_thm : bc_BINARY_OP_SUBSCR_LIST_SLICE_L1164_spec := by
  unfold bc_BINARY_OP_SUBSCR_LIST_SLICE_L1164_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:1307-1307` (`opcode:BINARY_OP_SUBSCR_DICT`). -/
def bc_BINARY_OP_SUBSCR_DICT_L1307_spec : Prop :=
  Op.ofNat? (Op.BINARY_OP_SUBSCR_DICT.toNat) = some Op.BINARY_OP_SUBSCR_DICT ∧
  (∀ a : Nat, numPopped Op.BINARY_OP_SUBSCR_DICT a = 2 ∧ numPushed Op.BINARY_OP_SUBSCR_DICT a = 1)

theorem bc_BINARY_OP_SUBSCR_DICT_L1307_thm : bc_BINARY_OP_SUBSCR_DICT_L1307_spec := by
  unfold bc_BINARY_OP_SUBSCR_DICT_L1307_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:1366-1366` (`opcode:BINARY_OP_SUBSCR_GETITEM`). -/
def bc_BINARY_OP_SUBSCR_GETITEM_L1366_spec : Prop :=
  Op.ofNat? (Op.BINARY_OP_SUBSCR_GETITEM.toNat) = some Op.BINARY_OP_SUBSCR_GETITEM ∧
  (∀ a : Nat, numPopped Op.BINARY_OP_SUBSCR_GETITEM a = 2 ∧ numPushed Op.BINARY_OP_SUBSCR_GETITEM a = 0)

theorem bc_BINARY_OP_SUBSCR_GETITEM_L1366_thm : bc_BINARY_OP_SUBSCR_GETITEM_L1366_spec := by
  unfold bc_BINARY_OP_SUBSCR_GETITEM_L1366_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:1454-1454` (`opcode:STORE_SUBSCR_DICT`). -/
def bc_STORE_SUBSCR_DICT_L1454_spec : Prop :=
  Op.ofNat? (Op.STORE_SUBSCR_DICT.toNat) = some Op.STORE_SUBSCR_DICT ∧
  (∀ a : Nat, numPopped Op.STORE_SUBSCR_DICT a = 3 ∧ numPushed Op.STORE_SUBSCR_DICT a = 0)

theorem bc_STORE_SUBSCR_DICT_L1454_thm : bc_STORE_SUBSCR_DICT_L1454_spec := by
  unfold bc_STORE_SUBSCR_DICT_L1454_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:1544-1544` (`opcode:INTERPRETER_EXIT`). -/
def bc_INTERPRETER_EXIT_L1544_spec : Prop :=
  Op.ofNat? (Op.INTERPRETER_EXIT.toNat) = some Op.INTERPRETER_EXIT ∧
  (∀ a : Nat, numPopped Op.INTERPRETER_EXIT a = 1 ∧ numPushed Op.INTERPRETER_EXIT a = 0)

theorem bc_INTERPRETER_EXIT_L1544_thm : bc_INTERPRETER_EXIT_L1544_spec := by
  unfold bc_INTERPRETER_EXIT_L1544_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:1602-1602` (`opcode:INSTRUMENTED_RETURN_VALUE`). -/
def bc_INSTRUMENTED_RETURN_VALUE_L1602_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_RETURN_VALUE.toNat) = some Op.INSTRUMENTED_RETURN_VALUE ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_RETURN_VALUE a = 1 ∧ numPushed Op.INSTRUMENTED_RETURN_VALUE a = 1)

theorem bc_INSTRUMENTED_RETURN_VALUE_L1602_thm : bc_INSTRUMENTED_RETURN_VALUE_L1602_spec := by
  unfold bc_INSTRUMENTED_RETURN_VALUE_L1602_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:1795-1795` (`opcode:SEND_VIRTUAL`). -/
def bc_SEND_VIRTUAL_L1795_spec : Prop :=
  Op.ofNat? (Op.SEND_VIRTUAL.toNat) = some Op.SEND_VIRTUAL ∧
  (∀ a : Nat, numPopped Op.SEND_VIRTUAL a = 3 ∧ numPushed Op.SEND_VIRTUAL a = 3)

theorem bc_SEND_VIRTUAL_L1795_thm : bc_SEND_VIRTUAL_L1795_spec := by
  unfold bc_SEND_VIRTUAL_L1795_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:1906-1906` (`opcode:INSTRUMENTED_YIELD_VALUE`). -/
def bc_INSTRUMENTED_YIELD_VALUE_L1906_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_YIELD_VALUE.toNat) = some Op.INSTRUMENTED_YIELD_VALUE ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_YIELD_VALUE a = 1 ∧ numPushed Op.INSTRUMENTED_YIELD_VALUE a = 1)

theorem bc_INSTRUMENTED_YIELD_VALUE_L1906_thm : bc_INSTRUMENTED_YIELD_VALUE_L1906_spec := by
  unfold bc_INSTRUMENTED_YIELD_VALUE_L1906_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:1954-1954` (`opcode:INSTRUMENTED_END_ASYNC_FOR`). -/
def bc_INSTRUMENTED_END_ASYNC_FOR_L1954_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_END_ASYNC_FOR.toNat) = some Op.INSTRUMENTED_END_ASYNC_FOR ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_END_ASYNC_FOR a = 2 ∧ numPushed Op.INSTRUMENTED_END_ASYNC_FOR a = 0)

theorem bc_INSTRUMENTED_END_ASYNC_FOR_L1954_thm : bc_INSTRUMENTED_END_ASYNC_FOR_L1954_spec := by
  unfold bc_INSTRUMENTED_END_ASYNC_FOR_L1954_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:1980-1980` (`opcode:LOAD_COMMON_CONSTANT`). -/
def bc_LOAD_COMMON_CONSTANT_L1980_spec : Prop :=
  Op.ofNat? (Op.LOAD_COMMON_CONSTANT.toNat) = some Op.LOAD_COMMON_CONSTANT ∧
  (∀ a : Nat, numPopped Op.LOAD_COMMON_CONSTANT a = 0 ∧ numPushed Op.LOAD_COMMON_CONSTANT a = 1)

theorem bc_LOAD_COMMON_CONSTANT_L1980_thm : bc_LOAD_COMMON_CONSTANT_L1980_spec := by
  unfold bc_LOAD_COMMON_CONSTANT_L1980_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:1986-1986` (`opcode:LOAD_BUILD_CLASS`). -/
def bc_LOAD_BUILD_CLASS_L1986_spec : Prop :=
  Op.ofNat? (Op.LOAD_BUILD_CLASS.toNat) = some Op.LOAD_BUILD_CLASS ∧
  (∀ a : Nat, numPopped Op.LOAD_BUILD_CLASS a = 0 ∧ numPushed Op.LOAD_BUILD_CLASS a = 1)

theorem bc_LOAD_BUILD_CLASS_L1986_thm : bc_LOAD_BUILD_CLASS_L1986_spec := by
  unfold bc_LOAD_BUILD_CLASS_L1986_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:1998-1998` (`opcode:STORE_NAME`). -/
def bc_STORE_NAME_L1998_spec : Prop :=
  Op.ofNat? (Op.STORE_NAME.toNat) = some Op.STORE_NAME ∧
  (∀ a : Nat, numPopped Op.STORE_NAME a = 1 ∧ numPushed Op.STORE_NAME a = 0)

theorem bc_STORE_NAME_L1998_thm : bc_STORE_NAME_L1998_spec := by
  unfold bc_STORE_NAME_L1998_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2018-2018` (`opcode:DELETE_NAME`). -/
def bc_DELETE_NAME_L2018_spec : Prop :=
  Op.ofNat? (Op.DELETE_NAME.toNat) = some Op.DELETE_NAME ∧
  (∀ a : Nat, numPopped Op.DELETE_NAME a = 0 ∧ numPushed Op.DELETE_NAME a = 0)

theorem bc_DELETE_NAME_L2018_thm : bc_DELETE_NAME_L2018_spec := by
  unfold bc_DELETE_NAME_L2018_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2198-2198` (`opcode:DELETE_GLOBAL`). -/
def bc_DELETE_GLOBAL_L2198_spec : Prop :=
  Op.ofNat? (Op.DELETE_GLOBAL.toNat) = some Op.DELETE_GLOBAL ∧
  (∀ a : Nat, numPopped Op.DELETE_GLOBAL a = 0 ∧ numPushed Op.DELETE_GLOBAL a = 0)

theorem bc_DELETE_GLOBAL_L2198_thm : bc_DELETE_GLOBAL_L2198_spec := by
  unfold bc_DELETE_GLOBAL_L2198_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2212-2212` (`opcode:LOAD_LOCALS`). -/
def bc_LOAD_LOCALS_L2212_spec : Prop :=
  Op.ofNat? (Op.LOAD_LOCALS.toNat) = some Op.LOAD_LOCALS ∧
  (∀ a : Nat, numPopped Op.LOAD_LOCALS a = 0 ∧ numPushed Op.LOAD_LOCALS a = 1)

theorem bc_LOAD_LOCALS_L2212_thm : bc_LOAD_LOCALS_L2212_spec := by
  unfold bc_LOAD_LOCALS_L2212_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2222-2222` (`opcode:LOAD_FROM_DICT_OR_GLOBALS`). -/
def bc_LOAD_FROM_DICT_OR_GLOBALS_L2222_spec : Prop :=
  Op.ofNat? (Op.LOAD_FROM_DICT_OR_GLOBALS.toNat) = some Op.LOAD_FROM_DICT_OR_GLOBALS ∧
  (∀ a : Nat, numPopped Op.LOAD_FROM_DICT_OR_GLOBALS a = 1 ∧ numPushed Op.LOAD_FROM_DICT_OR_GLOBALS a = 1)

theorem bc_LOAD_FROM_DICT_OR_GLOBALS_L2222_thm : bc_LOAD_FROM_DICT_OR_GLOBALS_L2222_spec := by
  unfold bc_LOAD_FROM_DICT_OR_GLOBALS_L2222_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2244-2244` (`opcode:LOAD_NAME`). -/
def bc_LOAD_NAME_L2244_spec : Prop :=
  Op.ofNat? (Op.LOAD_NAME.toNat) = some Op.LOAD_NAME ∧
  (∀ a : Nat, numPopped Op.LOAD_NAME a = 0 ∧ numPushed Op.LOAD_NAME a = 1)

theorem bc_LOAD_NAME_L2244_thm : bc_LOAD_NAME_L2244_spec := by
  unfold bc_LOAD_NAME_L2244_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2342-2342` (`opcode:LOAD_GLOBAL_MODULE`). -/
def bc_LOAD_GLOBAL_MODULE_L2342_spec : Prop :=
  Op.ofNat? (Op.LOAD_GLOBAL_MODULE.toNat) = some Op.LOAD_GLOBAL_MODULE

theorem bc_LOAD_GLOBAL_MODULE_L2342_thm : bc_LOAD_GLOBAL_MODULE_L2342_spec := by
  unfold bc_LOAD_GLOBAL_MODULE_L2342_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2348-2348` (`opcode:LOAD_GLOBAL_BUILTIN`). -/
def bc_LOAD_GLOBAL_BUILTIN_L2348_spec : Prop :=
  Op.ofNat? (Op.LOAD_GLOBAL_BUILTIN.toNat) = some Op.LOAD_GLOBAL_BUILTIN

theorem bc_LOAD_GLOBAL_BUILTIN_L2348_thm : bc_LOAD_GLOBAL_BUILTIN_L2348_spec := by
  unfold bc_LOAD_GLOBAL_BUILTIN_L2348_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2393-2393` (`opcode:LOAD_FROM_DICT_OR_DEREF`). -/
def bc_LOAD_FROM_DICT_OR_DEREF_L2393_spec : Prop :=
  Op.ofNat? (Op.LOAD_FROM_DICT_OR_DEREF.toNat) = some Op.LOAD_FROM_DICT_OR_DEREF ∧
  (∀ a : Nat, numPopped Op.LOAD_FROM_DICT_OR_DEREF a = 1 ∧ numPushed Op.LOAD_FROM_DICT_OR_DEREF a = 1)

theorem bc_LOAD_FROM_DICT_OR_DEREF_L2393_thm : bc_LOAD_FROM_DICT_OR_DEREF_L2393_spec := by
  unfold bc_LOAD_FROM_DICT_OR_DEREF_L2393_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2438-2438` (`opcode:COPY_FREE_VARS`). -/
def bc_COPY_FREE_VARS_L2438_spec : Prop :=
  Op.ofNat? (Op.COPY_FREE_VARS.toNat) = some Op.COPY_FREE_VARS ∧
  (∀ a : Nat, numPopped Op.COPY_FREE_VARS a = 0 ∧ numPushed Op.COPY_FREE_VARS a = 0)

theorem bc_COPY_FREE_VARS_L2438_thm : bc_COPY_FREE_VARS_L2438_spec := by
  unfold bc_COPY_FREE_VARS_L2438_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2459-2459` (`opcode:BUILD_INTERPOLATION`). -/
def bc_BUILD_INTERPOLATION_L2459_spec : Prop :=
  Op.ofNat? (Op.BUILD_INTERPOLATION.toNat) = some Op.BUILD_INTERPOLATION

theorem bc_BUILD_INTERPOLATION_L2459_thm : bc_BUILD_INTERPOLATION_L2459_spec := by
  unfold bc_BUILD_INTERPOLATION_L2459_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2483-2483` (`opcode:BUILD_TEMPLATE`). -/
def bc_BUILD_TEMPLATE_L2483_spec : Prop :=
  Op.ofNat? (Op.BUILD_TEMPLATE.toNat) = some Op.BUILD_TEMPLATE ∧
  (∀ a : Nat, numPopped Op.BUILD_TEMPLATE a = 2 ∧ numPushed Op.BUILD_TEMPLATE a = 1)

theorem bc_BUILD_TEMPLATE_L2483_thm : bc_BUILD_TEMPLATE_L2483_spec := by
  unfold bc_BUILD_TEMPLATE_L2483_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2583-2583` (`opcode:SETUP_ANNOTATIONS`). -/
def bc_SETUP_ANNOTATIONS_L2583_spec : Prop :=
  Op.ofNat? (Op.SETUP_ANNOTATIONS.toNat) = some Op.SETUP_ANNOTATIONS ∧
  (∀ a : Nat, numPopped Op.SETUP_ANNOTATIONS a = 0 ∧ numPushed Op.SETUP_ANNOTATIONS a = 0)

theorem bc_SETUP_ANNOTATIONS_L2583_thm : bc_SETUP_ANNOTATIONS_L2583_spec := by
  unfold bc_SETUP_ANNOTATIONS_L2583_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2669-2669` (`opcode:INSTRUMENTED_LOAD_SUPER_ATTR`). -/
def bc_INSTRUMENTED_LOAD_SUPER_ATTR_L2669_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_LOAD_SUPER_ATTR.toNat) = some Op.INSTRUMENTED_LOAD_SUPER_ATTR

theorem bc_INSTRUMENTED_LOAD_SUPER_ATTR_L2669_thm : bc_INSTRUMENTED_LOAD_SUPER_ATTR_L2669_spec := by
  unfold bc_INSTRUMENTED_LOAD_SUPER_ATTR_L2669_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2740-2740` (`opcode:LOAD_SUPER_ATTR`). -/
def bc_LOAD_SUPER_ATTR_L2740_spec : Prop :=
  Op.ofNat? (Op.LOAD_SUPER_ATTR.toNat) = some Op.LOAD_SUPER_ATTR

theorem bc_LOAD_SUPER_ATTR_L2740_thm : bc_LOAD_SUPER_ATTR_L2740_spec := by
  unfold bc_LOAD_SUPER_ATTR_L2740_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2745-2745` (`opcode:LOAD_SUPER_ATTR_ATTR`). -/
def bc_LOAD_SUPER_ATTR_ATTR_L2745_spec : Prop :=
  Op.ofNat? (Op.LOAD_SUPER_ATTR_ATTR.toNat) = some Op.LOAD_SUPER_ATTR_ATTR ∧
  (∀ a : Nat, numPopped Op.LOAD_SUPER_ATTR_ATTR a = 3 ∧ numPushed Op.LOAD_SUPER_ATTR_ATTR a = 1)

theorem bc_LOAD_SUPER_ATTR_ATTR_L2745_thm : bc_LOAD_SUPER_ATTR_ATTR_L2745_spec := by
  unfold bc_LOAD_SUPER_ATTR_ATTR_L2745_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2761-2761` (`opcode:LOAD_SUPER_ATTR_METHOD`). -/
def bc_LOAD_SUPER_ATTR_METHOD_L2761_spec : Prop :=
  Op.ofNat? (Op.LOAD_SUPER_ATTR_METHOD.toNat) = some Op.LOAD_SUPER_ATTR_METHOD ∧
  (∀ a : Nat, numPopped Op.LOAD_SUPER_ATTR_METHOD a = 3 ∧ numPushed Op.LOAD_SUPER_ATTR_METHOD a = 2)

theorem bc_LOAD_SUPER_ATTR_METHOD_L2761_thm : bc_LOAD_SUPER_ATTR_METHOD_L2761_spec := by
  unfold bc_LOAD_SUPER_ATTR_METHOD_L2761_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2908-2908` (`opcode:LOAD_ATTR_INSTANCE_VALUE`). -/
def bc_LOAD_ATTR_INSTANCE_VALUE_L2908_spec : Prop :=
  Op.ofNat? (Op.LOAD_ATTR_INSTANCE_VALUE.toNat) = some Op.LOAD_ATTR_INSTANCE_VALUE

theorem bc_LOAD_ATTR_INSTANCE_VALUE_L2908_thm : bc_LOAD_ATTR_INSTANCE_VALUE_L2908_spec := by
  unfold bc_LOAD_ATTR_INSTANCE_VALUE_L2908_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:2990-2990` (`opcode:LOAD_ATTR_WITH_HINT`). -/
def bc_LOAD_ATTR_WITH_HINT_L2990_spec : Prop :=
  Op.ofNat? (Op.LOAD_ATTR_WITH_HINT.toNat) = some Op.LOAD_ATTR_WITH_HINT

theorem bc_LOAD_ATTR_WITH_HINT_L2990_thm : bc_LOAD_ATTR_WITH_HINT_L2990_spec := by
  unfold bc_LOAD_ATTR_WITH_HINT_L2990_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:3142-3142` (`opcode:STORE_ATTR_INSTANCE_VALUE`). -/
def bc_STORE_ATTR_INSTANCE_VALUE_L3142_spec : Prop :=
  Op.ofNat? (Op.STORE_ATTR_INSTANCE_VALUE.toNat) = some Op.STORE_ATTR_INSTANCE_VALUE ∧
  (∀ a : Nat, numPopped Op.STORE_ATTR_INSTANCE_VALUE a = 2 ∧ numPushed Op.STORE_ATTR_INSTANCE_VALUE a = 0)

theorem bc_STORE_ATTR_INSTANCE_VALUE_L3142_thm : bc_STORE_ATTR_INSTANCE_VALUE_L3142_spec := by
  unfold bc_STORE_ATTR_INSTANCE_VALUE_L3142_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:3186-3186` (`opcode:STORE_ATTR_WITH_HINT`). -/
def bc_STORE_ATTR_WITH_HINT_L3186_spec : Prop :=
  Op.ofNat? (Op.STORE_ATTR_WITH_HINT.toNat) = some Op.STORE_ATTR_WITH_HINT ∧
  (∀ a : Nat, numPopped Op.STORE_ATTR_WITH_HINT a = 2 ∧ numPushed Op.STORE_ATTR_WITH_HINT a = 0)

theorem bc_STORE_ATTR_WITH_HINT_L3186_thm : bc_STORE_ATTR_WITH_HINT_L3186_spec := by
  unfold bc_STORE_ATTR_WITH_HINT_L3186_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:3378-3378` (`opcode:CONTAINS_OP_SET`). -/
def bc_CONTAINS_OP_SET_L3378_spec : Prop :=
  Op.ofNat? (Op.CONTAINS_OP_SET.toNat) = some Op.CONTAINS_OP_SET ∧
  (∀ a : Nat, numPopped Op.CONTAINS_OP_SET a = 2 ∧ numPushed Op.CONTAINS_OP_SET a = 1)

theorem bc_CONTAINS_OP_SET_L3378_thm : bc_CONTAINS_OP_SET_L3378_spec := by
  unfold bc_CONTAINS_OP_SET_L3378_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:3397-3397` (`opcode:CONTAINS_OP_DICT`). -/
def bc_CONTAINS_OP_DICT_L3397_spec : Prop :=
  Op.ofNat? (Op.CONTAINS_OP_DICT.toNat) = some Op.CONTAINS_OP_DICT ∧
  (∀ a : Nat, numPopped Op.CONTAINS_OP_DICT a = 2 ∧ numPushed Op.CONTAINS_OP_DICT a = 1)

theorem bc_CONTAINS_OP_DICT_L3397_thm : bc_CONTAINS_OP_DICT_L3397_spec := by
  unfold bc_CONTAINS_OP_DICT_L3397_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:3550-3550` (`opcode:JUMP_BACKWARD_NO_JIT`). -/
def bc_JUMP_BACKWARD_NO_JIT_L3550_spec : Prop :=
  Op.ofNat? (Op.JUMP_BACKWARD_NO_JIT.toNat) = some Op.JUMP_BACKWARD_NO_JIT ∧
  (∀ a : Nat, numPopped Op.JUMP_BACKWARD_NO_JIT a = 0 ∧ numPushed Op.JUMP_BACKWARD_NO_JIT a = 0)

theorem bc_JUMP_BACKWARD_NO_JIT_L3550_thm : bc_JUMP_BACKWARD_NO_JIT_L3550_spec := by
  unfold bc_JUMP_BACKWARD_NO_JIT_L3550_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:3555-3555` (`opcode:JUMP_BACKWARD_JIT`). -/
def bc_JUMP_BACKWARD_JIT_L3555_spec : Prop :=
  Op.ofNat? (Op.JUMP_BACKWARD_JIT.toNat) = some Op.JUMP_BACKWARD_JIT ∧
  (∀ a : Nat, numPopped Op.JUMP_BACKWARD_JIT a = 0 ∧ numPushed Op.JUMP_BACKWARD_JIT a = 0)

theorem bc_JUMP_BACKWARD_JIT_L3555_thm : bc_JUMP_BACKWARD_JIT_L3555_spec := by
  unfold bc_JUMP_BACKWARD_JIT_L3555_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:3579-3579` (`opcode:ENTER_EXECUTOR`). -/
def bc_ENTER_EXECUTOR_L3579_spec : Prop :=
  Op.ofNat? (Op.ENTER_EXECUTOR.toNat) = some Op.ENTER_EXECUTOR ∧
  (∀ a : Nat, numPopped Op.ENTER_EXECUTOR a = 0 ∧ numPushed Op.ENTER_EXECUTOR a = 0)

theorem bc_ENTER_EXECUTOR_L3579_thm : bc_ENTER_EXECUTOR_L3579_spec := by
  unfold bc_ENTER_EXECUTOR_L3579_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:3890-3890` (`opcode:FOR_ITER_VIRTUAL`). -/
def bc_FOR_ITER_VIRTUAL_L3890_spec : Prop :=
  Op.ofNat? (Op.FOR_ITER_VIRTUAL.toNat) = some Op.FOR_ITER_VIRTUAL ∧
  (∀ a : Nat, numPopped Op.FOR_ITER_VIRTUAL a = 2 ∧ numPushed Op.FOR_ITER_VIRTUAL a = 3)

theorem bc_FOR_ITER_VIRTUAL_L3890_thm : bc_FOR_ITER_VIRTUAL_L3890_spec := by
  unfold bc_FOR_ITER_VIRTUAL_L3890_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:3913-3913` (`opcode:INSTRUMENTED_FOR_ITER`). -/
def bc_INSTRUMENTED_FOR_ITER_L3913_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_FOR_ITER.toNat) = some Op.INSTRUMENTED_FOR_ITER ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_FOR_ITER a = 2 ∧ numPushed Op.INSTRUMENTED_FOR_ITER a = 3)

theorem bc_INSTRUMENTED_FOR_ITER_L3913_thm : bc_INSTRUMENTED_FOR_ITER_L3913_spec := by
  unfold bc_INSTRUMENTED_FOR_ITER_L3913_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:4118-4118` (`opcode:FOR_ITER_GEN`). -/
def bc_FOR_ITER_GEN_L4118_spec : Prop :=
  Op.ofNat? (Op.FOR_ITER_GEN.toNat) = some Op.FOR_ITER_GEN ∧
  (∀ a : Nat, numPopped Op.FOR_ITER_GEN a = 2 ∧ numPushed Op.FOR_ITER_GEN a = 2)

theorem bc_FOR_ITER_GEN_L4118_thm : bc_FOR_ITER_GEN_L4118_spec := by
  unfold bc_FOR_ITER_GEN_L4118_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:4253-4253` (`opcode:LOAD_ATTR_METHOD_WITH_VALUES`). -/
def bc_LOAD_ATTR_METHOD_WITH_VALUES_L4253_spec : Prop :=
  Op.ofNat? (Op.LOAD_ATTR_METHOD_WITH_VALUES.toNat) = some Op.LOAD_ATTR_METHOD_WITH_VALUES ∧
  (∀ a : Nat, numPopped Op.LOAD_ATTR_METHOD_WITH_VALUES a = 1 ∧ numPushed Op.LOAD_ATTR_METHOD_WITH_VALUES a = 2)

theorem bc_LOAD_ATTR_METHOD_WITH_VALUES_L4253_thm : bc_LOAD_ATTR_METHOD_WITH_VALUES_L4253_spec := by
  unfold bc_LOAD_ATTR_METHOD_WITH_VALUES_L4253_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:4287-4287` (`opcode:LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES`). -/
def bc_LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4287_spec : Prop :=
  Op.ofNat? (Op.LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES.toNat) = some Op.LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES ∧
  (∀ a : Nat, numPopped Op.LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES a = 1 ∧ numPushed Op.LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES a = 1)

theorem bc_LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4287_thm : bc_LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4287_spec := by
  unfold bc_LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4287_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:4458-4458` (`opcode:INSTRUMENTED_CALL`). -/
def bc_INSTRUMENTED_CALL_L4458_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_CALL.toNat) = some Op.INSTRUMENTED_CALL

theorem bc_INSTRUMENTED_CALL_L4458_thm : bc_INSTRUMENTED_CALL_L4458_spec := by
  unfold bc_INSTRUMENTED_CALL_L4458_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:4569-4569` (`opcode:CALL_NON_PY_GENERAL`). -/
def bc_CALL_NON_PY_GENERAL_L4569_spec : Prop :=
  Op.ofNat? (Op.CALL_NON_PY_GENERAL.toNat) = some Op.CALL_NON_PY_GENERAL

theorem bc_CALL_NON_PY_GENERAL_L4569_thm : bc_CALL_NON_PY_GENERAL_L4569_spec := by
  unfold bc_CALL_NON_PY_GENERAL_L4569_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:4825-4825` (`opcode:EXIT_INIT_CHECK`). -/
def bc_EXIT_INIT_CHECK_L4825_spec : Prop :=
  Op.ofNat? (Op.EXIT_INIT_CHECK.toNat) = some Op.EXIT_INIT_CHECK ∧
  (∀ a : Nat, numPopped Op.EXIT_INIT_CHECK a = 1 ∧ numPushed Op.EXIT_INIT_CHECK a = 0)

theorem bc_EXIT_INIT_CHECK_L4825_thm : bc_EXIT_INIT_CHECK_L4825_spec := by
  unfold bc_EXIT_INIT_CHECK_L4825_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:5571-5571` (`opcode:INSTRUMENTED_CALL_KW`). -/
def bc_INSTRUMENTED_CALL_KW_L5571_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_CALL_KW.toNat) = some Op.INSTRUMENTED_CALL_KW

theorem bc_INSTRUMENTED_CALL_KW_L5571_thm : bc_INSTRUMENTED_CALL_KW_L5571_spec := by
  unfold bc_INSTRUMENTED_CALL_KW_L5571_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:5608-5608` (`opcode:CALL_KW_NON_PY`). -/
def bc_CALL_KW_NON_PY_L5608_spec : Prop :=
  Op.ofNat? (Op.CALL_KW_NON_PY.toNat) = some Op.CALL_KW_NON_PY

theorem bc_CALL_KW_NON_PY_L5608_thm : bc_CALL_KW_NON_PY_L5608_spec := by
  unfold bc_CALL_KW_NON_PY_L5608_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:5794-5794` (`opcode:CALL_EX_NON_PY_GENERAL`). -/
def bc_CALL_EX_NON_PY_GENERAL_L5794_spec : Prop :=
  Op.ofNat? (Op.CALL_EX_NON_PY_GENERAL.toNat) = some Op.CALL_EX_NON_PY_GENERAL ∧
  (∀ a : Nat, numPopped Op.CALL_EX_NON_PY_GENERAL a = 4 ∧ numPushed Op.CALL_EX_NON_PY_GENERAL a = 1)

theorem bc_CALL_EX_NON_PY_GENERAL_L5794_thm : bc_CALL_EX_NON_PY_GENERAL_L5794_spec := by
  unfold bc_CALL_EX_NON_PY_GENERAL_L5794_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:5801-5801` (`opcode:INSTRUMENTED_CALL_FUNCTION_EX`). -/
def bc_INSTRUMENTED_CALL_FUNCTION_EX_L5801_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_CALL_FUNCTION_EX.toNat) = some Op.INSTRUMENTED_CALL_FUNCTION_EX ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_CALL_FUNCTION_EX a = 4 ∧ numPushed Op.INSTRUMENTED_CALL_FUNCTION_EX a = 1)

theorem bc_INSTRUMENTED_CALL_FUNCTION_EX_L5801_thm : bc_INSTRUMENTED_CALL_FUNCTION_EX_L5801_spec := by
  unfold bc_INSTRUMENTED_CALL_FUNCTION_EX_L5801_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:5824-5824` (`opcode:MAKE_FUNCTION`). -/
def bc_MAKE_FUNCTION_L5824_spec : Prop :=
  Op.ofNat? (Op.MAKE_FUNCTION.toNat) = some Op.MAKE_FUNCTION ∧
  (∀ a : Nat, numPopped Op.MAKE_FUNCTION a = 1 ∧ numPushed Op.MAKE_FUNCTION a = 1)

theorem bc_MAKE_FUNCTION_L5824_thm : bc_MAKE_FUNCTION_L5824_spec := by
  unfold bc_MAKE_FUNCTION_L5824_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:5826-5826` (`opcode:SET_FUNCTION_ATTRIBUTE`). -/
def bc_SET_FUNCTION_ATTRIBUTE_L5826_spec : Prop :=
  Op.ofNat? (Op.SET_FUNCTION_ATTRIBUTE.toNat) = some Op.SET_FUNCTION_ATTRIBUTE ∧
  (∀ a : Nat, numPopped Op.SET_FUNCTION_ATTRIBUTE a = 2 ∧ numPushed Op.SET_FUNCTION_ATTRIBUTE a = 1)

theorem bc_SET_FUNCTION_ATTRIBUTE_L5826_thm : bc_SET_FUNCTION_ATTRIBUTE_L5826_spec := by
  unfold bc_SET_FUNCTION_ATTRIBUTE_L5826_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:5949-5949` (`opcode:INSTRUMENTED_LINE`). -/
def bc_INSTRUMENTED_LINE_L5949_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_LINE.toNat) = some Op.INSTRUMENTED_LINE ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_LINE a = 0 ∧ numPushed Op.INSTRUMENTED_LINE a = 0)

theorem bc_INSTRUMENTED_LINE_L5949_thm : bc_INSTRUMENTED_LINE_L5949_spec := by
  unfold bc_INSTRUMENTED_LINE_L5949_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:5979-5979` (`opcode:INSTRUMENTED_INSTRUCTION`). -/
def bc_INSTRUMENTED_INSTRUCTION_L5979_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_INSTRUCTION.toNat) = some Op.INSTRUMENTED_INSTRUCTION ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_INSTRUCTION a = 0 ∧ numPushed Op.INSTRUMENTED_INSTRUCTION a = 0)

theorem bc_INSTRUMENTED_INSTRUCTION_L5979_thm : bc_INSTRUMENTED_INSTRUCTION_L5979_spec := by
  unfold bc_INSTRUMENTED_INSTRUCTION_L5979_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:5992-5992` (`opcode:INSTRUMENTED_JUMP_FORWARD`). -/
def bc_INSTRUMENTED_JUMP_FORWARD_L5992_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_JUMP_FORWARD.toNat) = some Op.INSTRUMENTED_JUMP_FORWARD ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_JUMP_FORWARD a = 0 ∧ numPushed Op.INSTRUMENTED_JUMP_FORWARD a = 0)

theorem bc_INSTRUMENTED_JUMP_FORWARD_L5992_thm : bc_INSTRUMENTED_JUMP_FORWARD_L5992_spec := by
  unfold bc_INSTRUMENTED_JUMP_FORWARD_L5992_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:6000-6000` (`opcode:INSTRUMENTED_NOT_TAKEN`). -/
def bc_INSTRUMENTED_NOT_TAKEN_L6000_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_NOT_TAKEN.toNat) = some Op.INSTRUMENTED_NOT_TAKEN ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_NOT_TAKEN a = 0 ∧ numPushed Op.INSTRUMENTED_NOT_TAKEN a = 0)

theorem bc_INSTRUMENTED_NOT_TAKEN_L6000_thm : bc_INSTRUMENTED_NOT_TAKEN_L6000_spec := by
  unfold bc_INSTRUMENTED_NOT_TAKEN_L6000_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:6005-6005` (`opcode:INSTRUMENTED_JUMP_BACKWARD`). -/
def bc_INSTRUMENTED_JUMP_BACKWARD_L6005_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_JUMP_BACKWARD.toNat) = some Op.INSTRUMENTED_JUMP_BACKWARD ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_JUMP_BACKWARD a = 0 ∧ numPushed Op.INSTRUMENTED_JUMP_BACKWARD a = 0)

theorem bc_INSTRUMENTED_JUMP_BACKWARD_L6005_thm : bc_INSTRUMENTED_JUMP_BACKWARD_L6005_spec := by
  unfold bc_INSTRUMENTED_JUMP_BACKWARD_L6005_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:6010-6010` (`opcode:INSTRUMENTED_POP_JUMP_IF_TRUE`). -/
def bc_INSTRUMENTED_POP_JUMP_IF_TRUE_L6010_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_POP_JUMP_IF_TRUE.toNat) = some Op.INSTRUMENTED_POP_JUMP_IF_TRUE ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_POP_JUMP_IF_TRUE a = 1 ∧ numPushed Op.INSTRUMENTED_POP_JUMP_IF_TRUE a = 0)

theorem bc_INSTRUMENTED_POP_JUMP_IF_TRUE_L6010_thm : bc_INSTRUMENTED_POP_JUMP_IF_TRUE_L6010_spec := by
  unfold bc_INSTRUMENTED_POP_JUMP_IF_TRUE_L6010_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:6020-6020` (`opcode:INSTRUMENTED_POP_JUMP_IF_FALSE`). -/
def bc_INSTRUMENTED_POP_JUMP_IF_FALSE_L6020_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_POP_JUMP_IF_FALSE.toNat) = some Op.INSTRUMENTED_POP_JUMP_IF_FALSE ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_POP_JUMP_IF_FALSE a = 1 ∧ numPushed Op.INSTRUMENTED_POP_JUMP_IF_FALSE a = 0)

theorem bc_INSTRUMENTED_POP_JUMP_IF_FALSE_L6020_thm : bc_INSTRUMENTED_POP_JUMP_IF_FALSE_L6020_spec := by
  unfold bc_INSTRUMENTED_POP_JUMP_IF_FALSE_L6020_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:6030-6030` (`opcode:INSTRUMENTED_POP_JUMP_IF_NONE`). -/
def bc_INSTRUMENTED_POP_JUMP_IF_NONE_L6030_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_POP_JUMP_IF_NONE.toNat) = some Op.INSTRUMENTED_POP_JUMP_IF_NONE ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_POP_JUMP_IF_NONE a = 1 ∧ numPushed Op.INSTRUMENTED_POP_JUMP_IF_NONE a = 0)

theorem bc_INSTRUMENTED_POP_JUMP_IF_NONE_L6030_thm : bc_INSTRUMENTED_POP_JUMP_IF_NONE_L6030_spec := by
  unfold bc_INSTRUMENTED_POP_JUMP_IF_NONE_L6030_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:6042-6042` (`opcode:INSTRUMENTED_POP_JUMP_IF_NOT_NONE`). -/
def bc_INSTRUMENTED_POP_JUMP_IF_NOT_NONE_L6042_spec : Prop :=
  Op.ofNat? (Op.INSTRUMENTED_POP_JUMP_IF_NOT_NONE.toNat) = some Op.INSTRUMENTED_POP_JUMP_IF_NOT_NONE ∧
  (∀ a : Nat, numPopped Op.INSTRUMENTED_POP_JUMP_IF_NOT_NONE a = 1 ∧ numPushed Op.INSTRUMENTED_POP_JUMP_IF_NOT_NONE a = 0)

theorem bc_INSTRUMENTED_POP_JUMP_IF_NOT_NONE_L6042_thm : bc_INSTRUMENTED_POP_JUMP_IF_NOT_NONE_L6042_spec := by
  unfold bc_INSTRUMENTED_POP_JUMP_IF_NOT_NONE_L6042_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:6054-6054` (`opcode:EXTENDED_ARG`). -/
def bc_EXTENDED_ARG_L6054_spec : Prop :=
  Op.ofNat? (Op.EXTENDED_ARG.toNat) = some Op.EXTENDED_ARG ∧
  (∀ a : Nat, numPopped Op.EXTENDED_ARG a = 0 ∧ numPushed Op.EXTENDED_ARG a = 0)

theorem bc_EXTENDED_ARG_L6054_thm : bc_EXTENDED_ARG_L6054_spec := by
  unfold bc_EXTENDED_ARG_L6054_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:6062-6062` (`opcode:CACHE`). -/
def bc_CACHE_L6062_spec : Prop :=
  Op.ofNat? (Op.CACHE.toNat) = some Op.CACHE ∧
  (∀ a : Nat, numPopped Op.CACHE a = 0 ∧ numPushed Op.CACHE a = 0)

theorem bc_CACHE_L6062_thm : bc_CACHE_L6062_spec := by
  unfold bc_CACHE_L6062_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:6067-6067` (`opcode:RESERVED`). -/
def bc_RESERVED_L6067_spec : Prop :=
  Op.ofNat? (Op.RESERVED.toNat) = some Op.RESERVED ∧
  (∀ a : Nat, numPopped Op.RESERVED a = 0 ∧ numPushed Op.RESERVED a = 0)

theorem bc_RESERVED_L6067_thm : bc_RESERVED_L6067_spec := by
  unfold bc_RESERVED_L6067_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `Python/bytecodes.c:6604-6604` (`opcode:TRACE_RECORD`). -/
def bc_TRACE_RECORD_L6604_spec : Prop :=
  Op.ofNat? (Op.TRACE_RECORD.toNat) = some Op.TRACE_RECORD ∧
  (∀ a : Nat, numPopped Op.TRACE_RECORD a = 0 ∧ numPushed Op.TRACE_RECORD a = 0)

theorem bc_TRACE_RECORD_L6604_thm : bc_TRACE_RECORD_L6604_spec := by
  unfold bc_TRACE_RECORD_L6604_spec
  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)

def entries : List Entry := [
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-RESUME-L260"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_RESUME"]
    statement := "opcode:INSTRUMENTED_RESUME: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:260-260"
    status := .proven
    prop := ``bc_INSTRUMENTED_RESUME_L260_spec
    thm := some ``bc_INSTRUMENTED_RESUME_L260_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-END-FOR-L409"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_END_FOR"]
    statement := "opcode:INSTRUMENTED_END_FOR: decode∘encode=id, pops=3, pushes=2 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:409-409"
    status := .proven
    prop := ``bc_INSTRUMENTED_END_FOR_L409_spec
    thm := some ``bc_INSTRUMENTED_END_FOR_L409_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-POP-ITER-L421"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_POP_ITER"]
    statement := "opcode:INSTRUMENTED_POP_ITER: decode∘encode=id, pops=2, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:421-421"
    status := .proven
    prop := ``bc_INSTRUMENTED_POP_ITER_L421_spec
    thm := some ``bc_INSTRUMENTED_POP_ITER_L421_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-END-SEND-L436"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_END_SEND"]
    statement := "opcode:INSTRUMENTED_END_SEND: decode∘encode=id, pops=3, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:436-436"
    status := .proven
    prop := ``bc_INSTRUMENTED_END_SEND_L436_spec
    thm := some ``bc_INSTRUMENTED_END_SEND_L436_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-TO-BOOL-ALWAYS-TRUE-L597"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:TO_BOOL_ALWAYS_TRUE"]
    statement := "opcode:TO_BOOL_ALWAYS_TRUE: decode∘encode=id, pops=1, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:597-597"
    status := .proven
    prop := ``bc_TO_BOOL_ALWAYS_TRUE_L597_spec
    thm := some ``bc_TO_BOOL_ALWAYS_TRUE_L597_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-EXTEND-L1066"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:BINARY_OP_EXTEND"]
    statement := "opcode:BINARY_OP_EXTEND: decode∘encode=id, pops=2, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:1066-1066"
    status := .proven
    prop := ``bc_BINARY_OP_EXTEND_L1066_spec
    thm := some ``bc_BINARY_OP_EXTEND_L1066_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-INPLACE-ADD-UNICODE-L1069"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:BINARY_OP_INPLACE_ADD_UNICODE"]
    statement := "opcode:BINARY_OP_INPLACE_ADD_UNICODE: decode∘encode=id, pops=2, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:1069-1069"
    status := .proven
    prop := ``bc_BINARY_OP_INPLACE_ADD_UNICODE_L1069_spec
    thm := some ``bc_BINARY_OP_INPLACE_ADD_UNICODE_L1069_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-SLICE-L1108"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:BINARY_SLICE"]
    statement := "opcode:BINARY_SLICE: decode∘encode=id, pops=3, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:1108-1108"
    status := .proven
    prop := ``bc_BINARY_SLICE_L1108_spec
    thm := some ``bc_BINARY_SLICE_L1108_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-STORE-SLICE-L1132"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:STORE_SLICE"]
    statement := "opcode:STORE_SLICE: decode∘encode=id, pops=4, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:1132-1132"
    status := .proven
    prop := ``bc_STORE_SLICE_L1132_spec
    thm := some ``bc_STORE_SLICE_L1132_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-SUBSCR-LIST-SLICE-L1164"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:BINARY_OP_SUBSCR_LIST_SLICE"]
    statement := "opcode:BINARY_OP_SUBSCR_LIST_SLICE: decode∘encode=id, pops=2, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:1164-1164"
    status := .proven
    prop := ``bc_BINARY_OP_SUBSCR_LIST_SLICE_L1164_spec
    thm := some ``bc_BINARY_OP_SUBSCR_LIST_SLICE_L1164_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-SUBSCR-DICT-L1307"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:BINARY_OP_SUBSCR_DICT"]
    statement := "opcode:BINARY_OP_SUBSCR_DICT: decode∘encode=id, pops=2, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:1307-1307"
    status := .proven
    prop := ``bc_BINARY_OP_SUBSCR_DICT_L1307_spec
    thm := some ``bc_BINARY_OP_SUBSCR_DICT_L1307_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-SUBSCR-GETITEM-L1366"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:BINARY_OP_SUBSCR_GETITEM"]
    statement := "opcode:BINARY_OP_SUBSCR_GETITEM: decode∘encode=id, pops=2, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:1366-1366"
    status := .proven
    prop := ``bc_BINARY_OP_SUBSCR_GETITEM_L1366_spec
    thm := some ``bc_BINARY_OP_SUBSCR_GETITEM_L1366_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-STORE-SUBSCR-DICT-L1454"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:STORE_SUBSCR_DICT"]
    statement := "opcode:STORE_SUBSCR_DICT: decode∘encode=id, pops=3, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:1454-1454"
    status := .proven
    prop := ``bc_STORE_SUBSCR_DICT_L1454_spec
    thm := some ``bc_STORE_SUBSCR_DICT_L1454_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INTERPRETER-EXIT-L1544"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INTERPRETER_EXIT"]
    statement := "opcode:INTERPRETER_EXIT: decode∘encode=id, pops=1, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:1544-1544"
    status := .proven
    prop := ``bc_INTERPRETER_EXIT_L1544_spec
    thm := some ``bc_INTERPRETER_EXIT_L1544_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-RETURN-VALUE-L1602"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_RETURN_VALUE"]
    statement := "opcode:INSTRUMENTED_RETURN_VALUE: decode∘encode=id, pops=1, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:1602-1602"
    status := .proven
    prop := ``bc_INSTRUMENTED_RETURN_VALUE_L1602_spec
    thm := some ``bc_INSTRUMENTED_RETURN_VALUE_L1602_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SEND-VIRTUAL-L1795"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:SEND_VIRTUAL"]
    statement := "opcode:SEND_VIRTUAL: decode∘encode=id, pops=3, pushes=3 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:1795-1795"
    status := .proven
    prop := ``bc_SEND_VIRTUAL_L1795_spec
    thm := some ``bc_SEND_VIRTUAL_L1795_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-YIELD-VALUE-L1906"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_YIELD_VALUE"]
    statement := "opcode:INSTRUMENTED_YIELD_VALUE: decode∘encode=id, pops=1, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:1906-1906"
    status := .proven
    prop := ``bc_INSTRUMENTED_YIELD_VALUE_L1906_spec
    thm := some ``bc_INSTRUMENTED_YIELD_VALUE_L1906_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-END-ASYNC-FOR-L1954"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_END_ASYNC_FOR"]
    statement := "opcode:INSTRUMENTED_END_ASYNC_FOR: decode∘encode=id, pops=2, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:1954-1954"
    status := .proven
    prop := ``bc_INSTRUMENTED_END_ASYNC_FOR_L1954_spec
    thm := some ``bc_INSTRUMENTED_END_ASYNC_FOR_L1954_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-COMMON-CONSTANT-L1980"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:LOAD_COMMON_CONSTANT"]
    statement := "opcode:LOAD_COMMON_CONSTANT: decode∘encode=id, pops=0, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:1980-1980"
    status := .proven
    prop := ``bc_LOAD_COMMON_CONSTANT_L1980_spec
    thm := some ``bc_LOAD_COMMON_CONSTANT_L1980_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-BUILD-CLASS-L1986"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:LOAD_BUILD_CLASS"]
    statement := "opcode:LOAD_BUILD_CLASS: decode∘encode=id, pops=0, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:1986-1986"
    status := .proven
    prop := ``bc_LOAD_BUILD_CLASS_L1986_spec
    thm := some ``bc_LOAD_BUILD_CLASS_L1986_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-STORE-NAME-L1998"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:STORE_NAME"]
    statement := "opcode:STORE_NAME: decode∘encode=id, pops=1, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:1998-1998"
    status := .proven
    prop := ``bc_STORE_NAME_L1998_spec
    thm := some ``bc_STORE_NAME_L1998_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-DELETE-NAME-L2018"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:DELETE_NAME"]
    statement := "opcode:DELETE_NAME: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2018-2018"
    status := .proven
    prop := ``bc_DELETE_NAME_L2018_spec
    thm := some ``bc_DELETE_NAME_L2018_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-DELETE-GLOBAL-L2198"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:DELETE_GLOBAL"]
    statement := "opcode:DELETE_GLOBAL: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2198-2198"
    status := .proven
    prop := ``bc_DELETE_GLOBAL_L2198_spec
    thm := some ``bc_DELETE_GLOBAL_L2198_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-LOCALS-L2212"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:LOAD_LOCALS"]
    statement := "opcode:LOAD_LOCALS: decode∘encode=id, pops=0, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2212-2212"
    status := .proven
    prop := ``bc_LOAD_LOCALS_L2212_spec
    thm := some ``bc_LOAD_LOCALS_L2212_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-FROM-DICT-OR-GLOBALS-L2222"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:LOAD_FROM_DICT_OR_GLOBALS"]
    statement := "opcode:LOAD_FROM_DICT_OR_GLOBALS: decode∘encode=id, pops=1, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2222-2222"
    status := .proven
    prop := ``bc_LOAD_FROM_DICT_OR_GLOBALS_L2222_spec
    thm := some ``bc_LOAD_FROM_DICT_OR_GLOBALS_L2222_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-NAME-L2244"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:LOAD_NAME"]
    statement := "opcode:LOAD_NAME: decode∘encode=id, pops=0, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2244-2244"
    status := .proven
    prop := ``bc_LOAD_NAME_L2244_spec
    thm := some ``bc_LOAD_NAME_L2244_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-GLOBAL-MODULE-L2342"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:LOAD_GLOBAL_MODULE"]
    statement := "opcode:LOAD_GLOBAL_MODULE: decode∘encode=id (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2342-2342"
    status := .proven
    prop := ``bc_LOAD_GLOBAL_MODULE_L2342_spec
    thm := some ``bc_LOAD_GLOBAL_MODULE_L2342_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-GLOBAL-BUILTIN-L2348"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:LOAD_GLOBAL_BUILTIN"]
    statement := "opcode:LOAD_GLOBAL_BUILTIN: decode∘encode=id (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2348-2348"
    status := .proven
    prop := ``bc_LOAD_GLOBAL_BUILTIN_L2348_spec
    thm := some ``bc_LOAD_GLOBAL_BUILTIN_L2348_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-FROM-DICT-OR-DEREF-L2393"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:LOAD_FROM_DICT_OR_DEREF"]
    statement := "opcode:LOAD_FROM_DICT_OR_DEREF: decode∘encode=id, pops=1, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2393-2393"
    status := .proven
    prop := ``bc_LOAD_FROM_DICT_OR_DEREF_L2393_spec
    thm := some ``bc_LOAD_FROM_DICT_OR_DEREF_L2393_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-COPY-FREE-VARS-L2438"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:COPY_FREE_VARS"]
    statement := "opcode:COPY_FREE_VARS: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2438-2438"
    status := .proven
    prop := ``bc_COPY_FREE_VARS_L2438_spec
    thm := some ``bc_COPY_FREE_VARS_L2438_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BUILD-INTERPOLATION-L2459"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:BUILD_INTERPOLATION"]
    statement := "opcode:BUILD_INTERPOLATION: decode∘encode=id (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2459-2459"
    status := .proven
    prop := ``bc_BUILD_INTERPOLATION_L2459_spec
    thm := some ``bc_BUILD_INTERPOLATION_L2459_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BUILD-TEMPLATE-L2483"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:BUILD_TEMPLATE"]
    statement := "opcode:BUILD_TEMPLATE: decode∘encode=id, pops=2, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2483-2483"
    status := .proven
    prop := ``bc_BUILD_TEMPLATE_L2483_spec
    thm := some ``bc_BUILD_TEMPLATE_L2483_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SETUP-ANNOTATIONS-L2583"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:SETUP_ANNOTATIONS"]
    statement := "opcode:SETUP_ANNOTATIONS: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2583-2583"
    status := .proven
    prop := ``bc_SETUP_ANNOTATIONS_L2583_spec
    thm := some ``bc_SETUP_ANNOTATIONS_L2583_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-LOAD-SUPER-ATTR-L2669"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_LOAD_SUPER_ATTR"]
    statement := "opcode:INSTRUMENTED_LOAD_SUPER_ATTR: decode∘encode=id (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2669-2669"
    status := .proven
    prop := ``bc_INSTRUMENTED_LOAD_SUPER_ATTR_L2669_spec
    thm := some ``bc_INSTRUMENTED_LOAD_SUPER_ATTR_L2669_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-SUPER-ATTR-L2740"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:LOAD_SUPER_ATTR"]
    statement := "opcode:LOAD_SUPER_ATTR: decode∘encode=id (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2740-2740"
    status := .proven
    prop := ``bc_LOAD_SUPER_ATTR_L2740_spec
    thm := some ``bc_LOAD_SUPER_ATTR_L2740_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-SUPER-ATTR-ATTR-L2745"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:LOAD_SUPER_ATTR_ATTR"]
    statement := "opcode:LOAD_SUPER_ATTR_ATTR: decode∘encode=id, pops=3, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2745-2745"
    status := .proven
    prop := ``bc_LOAD_SUPER_ATTR_ATTR_L2745_spec
    thm := some ``bc_LOAD_SUPER_ATTR_ATTR_L2745_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-SUPER-ATTR-METHOD-L2761"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:LOAD_SUPER_ATTR_METHOD"]
    statement := "opcode:LOAD_SUPER_ATTR_METHOD: decode∘encode=id, pops=3, pushes=2 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2761-2761"
    status := .proven
    prop := ``bc_LOAD_SUPER_ATTR_METHOD_L2761_spec
    thm := some ``bc_LOAD_SUPER_ATTR_METHOD_L2761_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-ATTR-INSTANCE-VALUE-L2908"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:LOAD_ATTR_INSTANCE_VALUE"]
    statement := "opcode:LOAD_ATTR_INSTANCE_VALUE: decode∘encode=id (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2908-2908"
    status := .proven
    prop := ``bc_LOAD_ATTR_INSTANCE_VALUE_L2908_spec
    thm := some ``bc_LOAD_ATTR_INSTANCE_VALUE_L2908_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-ATTR-WITH-HINT-L2990"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:LOAD_ATTR_WITH_HINT"]
    statement := "opcode:LOAD_ATTR_WITH_HINT: decode∘encode=id (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:2990-2990"
    status := .proven
    prop := ``bc_LOAD_ATTR_WITH_HINT_L2990_spec
    thm := some ``bc_LOAD_ATTR_WITH_HINT_L2990_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-STORE-ATTR-INSTANCE-VALUE-L3142"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:STORE_ATTR_INSTANCE_VALUE"]
    statement := "opcode:STORE_ATTR_INSTANCE_VALUE: decode∘encode=id, pops=2, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:3142-3142"
    status := .proven
    prop := ``bc_STORE_ATTR_INSTANCE_VALUE_L3142_spec
    thm := some ``bc_STORE_ATTR_INSTANCE_VALUE_L3142_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-STORE-ATTR-WITH-HINT-L3186"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:STORE_ATTR_WITH_HINT"]
    statement := "opcode:STORE_ATTR_WITH_HINT: decode∘encode=id, pops=2, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:3186-3186"
    status := .proven
    prop := ``bc_STORE_ATTR_WITH_HINT_L3186_spec
    thm := some ``bc_STORE_ATTR_WITH_HINT_L3186_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CONTAINS-OP-SET-L3378"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:CONTAINS_OP_SET"]
    statement := "opcode:CONTAINS_OP_SET: decode∘encode=id, pops=2, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:3378-3378"
    status := .proven
    prop := ``bc_CONTAINS_OP_SET_L3378_spec
    thm := some ``bc_CONTAINS_OP_SET_L3378_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CONTAINS-OP-DICT-L3397"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:CONTAINS_OP_DICT"]
    statement := "opcode:CONTAINS_OP_DICT: decode∘encode=id, pops=2, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:3397-3397"
    status := .proven
    prop := ``bc_CONTAINS_OP_DICT_L3397_spec
    thm := some ``bc_CONTAINS_OP_DICT_L3397_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-JUMP-BACKWARD-NO-JIT-L3550"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:JUMP_BACKWARD_NO_JIT"]
    statement := "opcode:JUMP_BACKWARD_NO_JIT: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:3550-3550"
    status := .proven
    prop := ``bc_JUMP_BACKWARD_NO_JIT_L3550_spec
    thm := some ``bc_JUMP_BACKWARD_NO_JIT_L3550_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-JUMP-BACKWARD-JIT-L3555"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:JUMP_BACKWARD_JIT"]
    statement := "opcode:JUMP_BACKWARD_JIT: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:3555-3555"
    status := .proven
    prop := ``bc_JUMP_BACKWARD_JIT_L3555_spec
    thm := some ``bc_JUMP_BACKWARD_JIT_L3555_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-ENTER-EXECUTOR-L3579"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:ENTER_EXECUTOR"]
    statement := "opcode:ENTER_EXECUTOR: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:3579-3579"
    status := .proven
    prop := ``bc_ENTER_EXECUTOR_L3579_spec
    thm := some ``bc_ENTER_EXECUTOR_L3579_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-FOR-ITER-VIRTUAL-L3890"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:FOR_ITER_VIRTUAL"]
    statement := "opcode:FOR_ITER_VIRTUAL: decode∘encode=id, pops=2, pushes=3 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:3890-3890"
    status := .proven
    prop := ``bc_FOR_ITER_VIRTUAL_L3890_spec
    thm := some ``bc_FOR_ITER_VIRTUAL_L3890_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-FOR-ITER-L3913"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_FOR_ITER"]
    statement := "opcode:INSTRUMENTED_FOR_ITER: decode∘encode=id, pops=2, pushes=3 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:3913-3913"
    status := .proven
    prop := ``bc_INSTRUMENTED_FOR_ITER_L3913_spec
    thm := some ``bc_INSTRUMENTED_FOR_ITER_L3913_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-FOR-ITER-GEN-L4118"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:FOR_ITER_GEN"]
    statement := "opcode:FOR_ITER_GEN: decode∘encode=id, pops=2, pushes=2 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:4118-4118"
    status := .proven
    prop := ``bc_FOR_ITER_GEN_L4118_spec
    thm := some ``bc_FOR_ITER_GEN_L4118_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-ATTR-METHOD-WITH-VALUES-L4253"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:LOAD_ATTR_METHOD_WITH_VALUES"]
    statement := "opcode:LOAD_ATTR_METHOD_WITH_VALUES: decode∘encode=id, pops=1, pushes=2 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:4253-4253"
    status := .proven
    prop := ``bc_LOAD_ATTR_METHOD_WITH_VALUES_L4253_spec
    thm := some ``bc_LOAD_ATTR_METHOD_WITH_VALUES_L4253_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-ATTR-NONDESCRIPTOR-WITH-VALUES-L4287"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES"]
    statement := "opcode:LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES: decode∘encode=id, pops=1, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:4287-4287"
    status := .proven
    prop := ``bc_LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4287_spec
    thm := some ``bc_LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4287_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-CALL-L4458"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_CALL"]
    statement := "opcode:INSTRUMENTED_CALL: decode∘encode=id (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:4458-4458"
    status := .proven
    prop := ``bc_INSTRUMENTED_CALL_L4458_spec
    thm := some ``bc_INSTRUMENTED_CALL_L4458_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CALL-NON-PY-GENERAL-L4569"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:CALL_NON_PY_GENERAL"]
    statement := "opcode:CALL_NON_PY_GENERAL: decode∘encode=id (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:4569-4569"
    status := .proven
    prop := ``bc_CALL_NON_PY_GENERAL_L4569_spec
    thm := some ``bc_CALL_NON_PY_GENERAL_L4569_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-EXIT-INIT-CHECK-L4825"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:EXIT_INIT_CHECK"]
    statement := "opcode:EXIT_INIT_CHECK: decode∘encode=id, pops=1, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:4825-4825"
    status := .proven
    prop := ``bc_EXIT_INIT_CHECK_L4825_spec
    thm := some ``bc_EXIT_INIT_CHECK_L4825_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-CALL-KW-L5571"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_CALL_KW"]
    statement := "opcode:INSTRUMENTED_CALL_KW: decode∘encode=id (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:5571-5571"
    status := .proven
    prop := ``bc_INSTRUMENTED_CALL_KW_L5571_spec
    thm := some ``bc_INSTRUMENTED_CALL_KW_L5571_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CALL-KW-NON-PY-L5608"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:CALL_KW_NON_PY"]
    statement := "opcode:CALL_KW_NON_PY: decode∘encode=id (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:5608-5608"
    status := .proven
    prop := ``bc_CALL_KW_NON_PY_L5608_spec
    thm := some ``bc_CALL_KW_NON_PY_L5608_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CALL-EX-NON-PY-GENERAL-L5794"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:CALL_EX_NON_PY_GENERAL"]
    statement := "opcode:CALL_EX_NON_PY_GENERAL: decode∘encode=id, pops=4, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:5794-5794"
    status := .proven
    prop := ``bc_CALL_EX_NON_PY_GENERAL_L5794_spec
    thm := some ``bc_CALL_EX_NON_PY_GENERAL_L5794_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-CALL-FUNCTION-EX-L5801"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_CALL_FUNCTION_EX"]
    statement := "opcode:INSTRUMENTED_CALL_FUNCTION_EX: decode∘encode=id, pops=4, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:5801-5801"
    status := .proven
    prop := ``bc_INSTRUMENTED_CALL_FUNCTION_EX_L5801_spec
    thm := some ``bc_INSTRUMENTED_CALL_FUNCTION_EX_L5801_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-MAKE-FUNCTION-L5824"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:MAKE_FUNCTION"]
    statement := "opcode:MAKE_FUNCTION: decode∘encode=id, pops=1, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:5824-5824"
    status := .proven
    prop := ``bc_MAKE_FUNCTION_L5824_spec
    thm := some ``bc_MAKE_FUNCTION_L5824_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SET-FUNCTION-ATTRIBUTE-L5826"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:SET_FUNCTION_ATTRIBUTE"]
    statement := "opcode:SET_FUNCTION_ATTRIBUTE: decode∘encode=id, pops=2, pushes=1 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:5826-5826"
    status := .proven
    prop := ``bc_SET_FUNCTION_ATTRIBUTE_L5826_spec
    thm := some ``bc_SET_FUNCTION_ATTRIBUTE_L5826_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-LINE-L5949"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_LINE"]
    statement := "opcode:INSTRUMENTED_LINE: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:5949-5949"
    status := .proven
    prop := ``bc_INSTRUMENTED_LINE_L5949_spec
    thm := some ``bc_INSTRUMENTED_LINE_L5949_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-INSTRUCTION-L5979"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_INSTRUCTION"]
    statement := "opcode:INSTRUMENTED_INSTRUCTION: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:5979-5979"
    status := .proven
    prop := ``bc_INSTRUMENTED_INSTRUCTION_L5979_spec
    thm := some ``bc_INSTRUMENTED_INSTRUCTION_L5979_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-JUMP-FORWARD-L5992"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_JUMP_FORWARD"]
    statement := "opcode:INSTRUMENTED_JUMP_FORWARD: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:5992-5992"
    status := .proven
    prop := ``bc_INSTRUMENTED_JUMP_FORWARD_L5992_spec
    thm := some ``bc_INSTRUMENTED_JUMP_FORWARD_L5992_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-NOT-TAKEN-L6000"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_NOT_TAKEN"]
    statement := "opcode:INSTRUMENTED_NOT_TAKEN: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:6000-6000"
    status := .proven
    prop := ``bc_INSTRUMENTED_NOT_TAKEN_L6000_spec
    thm := some ``bc_INSTRUMENTED_NOT_TAKEN_L6000_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-JUMP-BACKWARD-L6005"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_JUMP_BACKWARD"]
    statement := "opcode:INSTRUMENTED_JUMP_BACKWARD: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:6005-6005"
    status := .proven
    prop := ``bc_INSTRUMENTED_JUMP_BACKWARD_L6005_spec
    thm := some ``bc_INSTRUMENTED_JUMP_BACKWARD_L6005_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-POP-JUMP-IF-TRUE-L6010"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_POP_JUMP_IF_TRUE"]
    statement := "opcode:INSTRUMENTED_POP_JUMP_IF_TRUE: decode∘encode=id, pops=1, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:6010-6010"
    status := .proven
    prop := ``bc_INSTRUMENTED_POP_JUMP_IF_TRUE_L6010_spec
    thm := some ``bc_INSTRUMENTED_POP_JUMP_IF_TRUE_L6010_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-POP-JUMP-IF-FALSE-L6020"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_POP_JUMP_IF_FALSE"]
    statement := "opcode:INSTRUMENTED_POP_JUMP_IF_FALSE: decode∘encode=id, pops=1, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:6020-6020"
    status := .proven
    prop := ``bc_INSTRUMENTED_POP_JUMP_IF_FALSE_L6020_spec
    thm := some ``bc_INSTRUMENTED_POP_JUMP_IF_FALSE_L6020_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-POP-JUMP-IF-NONE-L6030"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_POP_JUMP_IF_NONE"]
    statement := "opcode:INSTRUMENTED_POP_JUMP_IF_NONE: decode∘encode=id, pops=1, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:6030-6030"
    status := .proven
    prop := ``bc_INSTRUMENTED_POP_JUMP_IF_NONE_L6030_spec
    thm := some ``bc_INSTRUMENTED_POP_JUMP_IF_NONE_L6030_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-INSTRUMENTED-POP-JUMP-IF-NOT-NONE-L6042"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:INSTRUMENTED_POP_JUMP_IF_NOT_NONE"]
    statement := "opcode:INSTRUMENTED_POP_JUMP_IF_NOT_NONE: decode∘encode=id, pops=1, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:6042-6042"
    status := .proven
    prop := ``bc_INSTRUMENTED_POP_JUMP_IF_NOT_NONE_L6042_spec
    thm := some ``bc_INSTRUMENTED_POP_JUMP_IF_NOT_NONE_L6042_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-EXTENDED-ARG-L6054"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:EXTENDED_ARG"]
    statement := "opcode:EXTENDED_ARG: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:6054-6054"
    status := .proven
    prop := ``bc_EXTENDED_ARG_L6054_spec
    thm := some ``bc_EXTENDED_ARG_L6054_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CACHE-L6062"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:CACHE"]
    statement := "opcode:CACHE: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:6062-6062"
    status := .proven
    prop := ``bc_CACHE_L6062_spec
    thm := some ``bc_CACHE_L6062_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-RESERVED-L6067"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:RESERVED"]
    statement := "opcode:RESERVED: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:6067-6067"
    status := .proven
    prop := ``bc_RESERVED_L6067_spec
    thm := some ``bc_RESERVED_L6067_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-TRACE-RECORD-L6604"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:TRACE_RECORD"]
    statement := "opcode:TRACE_RECORD: decode∘encode=id, pops=0, pushes=0 (verified against PyLean.Bytecode.Opcode)"
    source := "Python/bytecodes.c:6604-6604"
    status := .proven
    prop := ``bc_TRACE_RECORD_L6604_spec
    thm := some ``bc_TRACE_RECORD_L6604_thm }
]

end PyLean.CWP.BytecodesBridge
