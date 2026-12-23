import PyLean.Registry

/-! Real CPython 3.15.2 `Python/bytecodes.c` micro-op stack-effect bridge (shard 3). -/
namespace PyLean.CWP.BytecodesUopsBridge3

open PyLean.Registry

structure UopMeta where
  name : String
  tier : String
  pops : Nat
  pushes : Nat
  delta : Int
  cacheSlots : Nat
  varArity : Bool
  inLean : Bool
  leanMod : String
  lineStart : Nat
  lineEnd : Nat
  deriving Repr, DecidableEq

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:5585-5585` (`opcode:_CALL_KW_NON_PY`). -/
def uop__CALL_KW_NON_PY_L5585_meta : UopMeta := { name := "_CALL_KW_NON_PY", tier := "uop", pops := 4, pushes := 1, delta := (-3), cacheSlots := 0, varArity := true, inLean := true, leanMod := "Uops3", lineStart := 5585, lineEnd := 5585 }

def uop__CALL_KW_NON_PY_L5585_spec : Prop :=
  (uop__CALL_KW_NON_PY_L5585_meta.pushes : Int) - (uop__CALL_KW_NON_PY_L5585_meta.pops : Int) = uop__CALL_KW_NON_PY_L5585_meta.delta ∧
  (uop__CALL_KW_NON_PY_L5585_meta.lineStart ≤ uop__CALL_KW_NON_PY_L5585_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__CALL_KW_NON_PY_L5585_meta.pops →
    ((d - uop__CALL_KW_NON_PY_L5585_meta.pops + uop__CALL_KW_NON_PY_L5585_meta.pushes : Nat) : Int) = (d : Int) + uop__CALL_KW_NON_PY_L5585_meta.delta)

theorem uop__CALL_KW_NON_PY_L5585_thm : uop__CALL_KW_NON_PY_L5585_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__CALL_KW_NON_PY_L5585_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:5716-5716` (`opcode:_SPECIALIZE_CALL_FUNCTION_EX`). -/
def uop__SPECIALIZE_CALL_FUNCTION_EX_L5716_meta : UopMeta := { name := "_SPECIALIZE_CALL_FUNCTION_EX", tier := "specializing", pops := 4, pushes := 4, delta := 0, cacheSlots := 1, varArity := false, inLean := false, leanMod := "", lineStart := 5716, lineEnd := 5716 }

def uop__SPECIALIZE_CALL_FUNCTION_EX_L5716_spec : Prop :=
  (uop__SPECIALIZE_CALL_FUNCTION_EX_L5716_meta.pushes : Int) - (uop__SPECIALIZE_CALL_FUNCTION_EX_L5716_meta.pops : Int) = uop__SPECIALIZE_CALL_FUNCTION_EX_L5716_meta.delta ∧
  (uop__SPECIALIZE_CALL_FUNCTION_EX_L5716_meta.lineStart ≤ uop__SPECIALIZE_CALL_FUNCTION_EX_L5716_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_CALL_FUNCTION_EX_L5716_meta.pops →
    ((d - uop__SPECIALIZE_CALL_FUNCTION_EX_L5716_meta.pops + uop__SPECIALIZE_CALL_FUNCTION_EX_L5716_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_CALL_FUNCTION_EX_L5716_meta.delta)

theorem uop__SPECIALIZE_CALL_FUNCTION_EX_L5716_thm : uop__SPECIALIZE_CALL_FUNCTION_EX_L5716_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_CALL_FUNCTION_EX_L5716_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:5773-5773` (`opcode:_CHECK_IS_NOT_PY_CALLABLE_EX`). -/
def uop__CHECK_IS_NOT_PY_CALLABLE_EX_L5773_meta : UopMeta := { name := "_CHECK_IS_NOT_PY_CALLABLE_EX", tier := "uop", pops := 4, pushes := 4, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops3", lineStart := 5773, lineEnd := 5773 }

def uop__CHECK_IS_NOT_PY_CALLABLE_EX_L5773_spec : Prop :=
  (uop__CHECK_IS_NOT_PY_CALLABLE_EX_L5773_meta.pushes : Int) - (uop__CHECK_IS_NOT_PY_CALLABLE_EX_L5773_meta.pops : Int) = uop__CHECK_IS_NOT_PY_CALLABLE_EX_L5773_meta.delta ∧
  (uop__CHECK_IS_NOT_PY_CALLABLE_EX_L5773_meta.lineStart ≤ uop__CHECK_IS_NOT_PY_CALLABLE_EX_L5773_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__CHECK_IS_NOT_PY_CALLABLE_EX_L5773_meta.pops →
    ((d - uop__CHECK_IS_NOT_PY_CALLABLE_EX_L5773_meta.pops + uop__CHECK_IS_NOT_PY_CALLABLE_EX_L5773_meta.pushes : Nat) : Int) = (d : Int) + uop__CHECK_IS_NOT_PY_CALLABLE_EX_L5773_meta.delta)

theorem uop__CHECK_IS_NOT_PY_CALLABLE_EX_L5773_thm : uop__CHECK_IS_NOT_PY_CALLABLE_EX_L5773_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__CHECK_IS_NOT_PY_CALLABLE_EX_L5773_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:5778-5778` (`opcode:_CALL_FUNCTION_EX_NON_PY_GENERAL`). -/
def uop__CALL_FUNCTION_EX_NON_PY_GENERAL_L5778_meta : UopMeta := { name := "_CALL_FUNCTION_EX_NON_PY_GENERAL", tier := "uop", pops := 4, pushes := 1, delta := (-3), cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops3", lineStart := 5778, lineEnd := 5778 }

def uop__CALL_FUNCTION_EX_NON_PY_GENERAL_L5778_spec : Prop :=
  (uop__CALL_FUNCTION_EX_NON_PY_GENERAL_L5778_meta.pushes : Int) - (uop__CALL_FUNCTION_EX_NON_PY_GENERAL_L5778_meta.pops : Int) = uop__CALL_FUNCTION_EX_NON_PY_GENERAL_L5778_meta.delta ∧
  (uop__CALL_FUNCTION_EX_NON_PY_GENERAL_L5778_meta.lineStart ≤ uop__CALL_FUNCTION_EX_NON_PY_GENERAL_L5778_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__CALL_FUNCTION_EX_NON_PY_GENERAL_L5778_meta.pops →
    ((d - uop__CALL_FUNCTION_EX_NON_PY_GENERAL_L5778_meta.pops + uop__CALL_FUNCTION_EX_NON_PY_GENERAL_L5778_meta.pushes : Nat) : Int) = (d : Int) + uop__CALL_FUNCTION_EX_NON_PY_GENERAL_L5778_meta.delta)

theorem uop__CALL_FUNCTION_EX_NON_PY_GENERAL_L5778_thm : uop__CALL_FUNCTION_EX_NON_PY_GENERAL_L5778_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__CALL_FUNCTION_EX_NON_PY_GENERAL_L5778_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:5807-5807` (`opcode:_MAKE_FUNCTION`). -/
def uop__MAKE_FUNCTION_L5807_meta : UopMeta := { name := "_MAKE_FUNCTION", tier := "uop", pops := 1, pushes := 2, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 5807, lineEnd := 5807 }

def uop__MAKE_FUNCTION_L5807_spec : Prop :=
  (uop__MAKE_FUNCTION_L5807_meta.pushes : Int) - (uop__MAKE_FUNCTION_L5807_meta.pops : Int) = uop__MAKE_FUNCTION_L5807_meta.delta ∧
  (uop__MAKE_FUNCTION_L5807_meta.lineStart ≤ uop__MAKE_FUNCTION_L5807_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__MAKE_FUNCTION_L5807_meta.pops →
    ((d - uop__MAKE_FUNCTION_L5807_meta.pops + uop__MAKE_FUNCTION_L5807_meta.pushes : Nat) : Int) = (d : Int) + uop__MAKE_FUNCTION_L5807_meta.delta)

theorem uop__MAKE_FUNCTION_L5807_thm : uop__MAKE_FUNCTION_L5807_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__MAKE_FUNCTION_L5807_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:5910-5910` (`opcode:_SPECIALIZE_BINARY_OP`). -/
def uop__SPECIALIZE_BINARY_OP_L5910_meta : UopMeta := { name := "_SPECIALIZE_BINARY_OP", tier := "specializing", pops := 2, pushes := 2, delta := 0, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops3", lineStart := 5910, lineEnd := 5910 }

def uop__SPECIALIZE_BINARY_OP_L5910_spec : Prop :=
  (uop__SPECIALIZE_BINARY_OP_L5910_meta.pushes : Int) - (uop__SPECIALIZE_BINARY_OP_L5910_meta.pops : Int) = uop__SPECIALIZE_BINARY_OP_L5910_meta.delta ∧
  (uop__SPECIALIZE_BINARY_OP_L5910_meta.lineStart ≤ uop__SPECIALIZE_BINARY_OP_L5910_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_BINARY_OP_L5910_meta.pops →
    ((d - uop__SPECIALIZE_BINARY_OP_L5910_meta.pops + uop__SPECIALIZE_BINARY_OP_L5910_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_BINARY_OP_L5910_meta.delta)

theorem uop__SPECIALIZE_BINARY_OP_L5910_thm : uop__SPECIALIZE_BINARY_OP_L5910_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_BINARY_OP_L5910_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:5996-5996` (`opcode:_MONITOR_JUMP_BACKWARD`). -/
def uop__MONITOR_JUMP_BACKWARD_L5996_meta : UopMeta := { name := "_MONITOR_JUMP_BACKWARD", tier := "uop", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops3", lineStart := 5996, lineEnd := 5996 }

def uop__MONITOR_JUMP_BACKWARD_L5996_spec : Prop :=
  (uop__MONITOR_JUMP_BACKWARD_L5996_meta.pushes : Int) - (uop__MONITOR_JUMP_BACKWARD_L5996_meta.pops : Int) = uop__MONITOR_JUMP_BACKWARD_L5996_meta.delta ∧
  (uop__MONITOR_JUMP_BACKWARD_L5996_meta.lineStart ≤ uop__MONITOR_JUMP_BACKWARD_L5996_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__MONITOR_JUMP_BACKWARD_L5996_meta.pops →
    ((d - uop__MONITOR_JUMP_BACKWARD_L5996_meta.pops + uop__MONITOR_JUMP_BACKWARD_L5996_meta.pushes : Nat) : Int) = (d : Int) + uop__MONITOR_JUMP_BACKWARD_L5996_meta.delta)

theorem uop__MONITOR_JUMP_BACKWARD_L5996_thm : uop__MONITOR_JUMP_BACKWARD_L5996_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__MONITOR_JUMP_BACKWARD_L5996_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6074-6074` (`opcode:_GUARD_IS_TRUE_POP`). -/
def uop__GUARD_IS_TRUE_POP_L6074_meta : UopMeta := { name := "_GUARD_IS_TRUE_POP", tier := "uop", pops := 1, pushes := 0, delta := (-1), cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6074, lineEnd := 6074 }

def uop__GUARD_IS_TRUE_POP_L6074_spec : Prop :=
  (uop__GUARD_IS_TRUE_POP_L6074_meta.pushes : Int) - (uop__GUARD_IS_TRUE_POP_L6074_meta.pops : Int) = uop__GUARD_IS_TRUE_POP_L6074_meta.delta ∧
  (uop__GUARD_IS_TRUE_POP_L6074_meta.lineStart ≤ uop__GUARD_IS_TRUE_POP_L6074_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_IS_TRUE_POP_L6074_meta.pops →
    ((d - uop__GUARD_IS_TRUE_POP_L6074_meta.pops + uop__GUARD_IS_TRUE_POP_L6074_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_IS_TRUE_POP_L6074_meta.delta)

theorem uop__GUARD_IS_TRUE_POP_L6074_thm : uop__GUARD_IS_TRUE_POP_L6074_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_IS_TRUE_POP_L6074_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6080-6080` (`opcode:_GUARD_IS_FALSE_POP`). -/
def uop__GUARD_IS_FALSE_POP_L6080_meta : UopMeta := { name := "_GUARD_IS_FALSE_POP", tier := "uop", pops := 1, pushes := 0, delta := (-1), cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6080, lineEnd := 6080 }

def uop__GUARD_IS_FALSE_POP_L6080_spec : Prop :=
  (uop__GUARD_IS_FALSE_POP_L6080_meta.pushes : Int) - (uop__GUARD_IS_FALSE_POP_L6080_meta.pops : Int) = uop__GUARD_IS_FALSE_POP_L6080_meta.delta ∧
  (uop__GUARD_IS_FALSE_POP_L6080_meta.lineStart ≤ uop__GUARD_IS_FALSE_POP_L6080_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_IS_FALSE_POP_L6080_meta.pops →
    ((d - uop__GUARD_IS_FALSE_POP_L6080_meta.pops + uop__GUARD_IS_FALSE_POP_L6080_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_IS_FALSE_POP_L6080_meta.delta)

theorem uop__GUARD_IS_FALSE_POP_L6080_thm : uop__GUARD_IS_FALSE_POP_L6080_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_IS_FALSE_POP_L6080_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6086-6086` (`opcode:_GUARD_BIT_IS_SET_POP`). -/
def uop__GUARD_BIT_IS_SET_POP_L6086_meta : UopMeta := { name := "_GUARD_BIT_IS_SET_POP", tier := "replicate", pops := 1, pushes := 0, delta := (-1), cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6086, lineEnd := 6086 }

def uop__GUARD_BIT_IS_SET_POP_L6086_spec : Prop :=
  (uop__GUARD_BIT_IS_SET_POP_L6086_meta.pushes : Int) - (uop__GUARD_BIT_IS_SET_POP_L6086_meta.pops : Int) = uop__GUARD_BIT_IS_SET_POP_L6086_meta.delta ∧
  (uop__GUARD_BIT_IS_SET_POP_L6086_meta.lineStart ≤ uop__GUARD_BIT_IS_SET_POP_L6086_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_BIT_IS_SET_POP_L6086_meta.pops →
    ((d - uop__GUARD_BIT_IS_SET_POP_L6086_meta.pops + uop__GUARD_BIT_IS_SET_POP_L6086_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_BIT_IS_SET_POP_L6086_meta.delta)

theorem uop__GUARD_BIT_IS_SET_POP_L6086_thm : uop__GUARD_BIT_IS_SET_POP_L6086_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_BIT_IS_SET_POP_L6086_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6097-6097` (`opcode:_GUARD_BIT_IS_UNSET_POP`). -/
def uop__GUARD_BIT_IS_UNSET_POP_L6097_meta : UopMeta := { name := "_GUARD_BIT_IS_UNSET_POP", tier := "replicate", pops := 1, pushes := 0, delta := (-1), cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6097, lineEnd := 6097 }

def uop__GUARD_BIT_IS_UNSET_POP_L6097_spec : Prop :=
  (uop__GUARD_BIT_IS_UNSET_POP_L6097_meta.pushes : Int) - (uop__GUARD_BIT_IS_UNSET_POP_L6097_meta.pops : Int) = uop__GUARD_BIT_IS_UNSET_POP_L6097_meta.delta ∧
  (uop__GUARD_BIT_IS_UNSET_POP_L6097_meta.lineStart ≤ uop__GUARD_BIT_IS_UNSET_POP_L6097_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_BIT_IS_UNSET_POP_L6097_meta.pops →
    ((d - uop__GUARD_BIT_IS_UNSET_POP_L6097_meta.pops + uop__GUARD_BIT_IS_UNSET_POP_L6097_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_BIT_IS_UNSET_POP_L6097_meta.delta)

theorem uop__GUARD_BIT_IS_UNSET_POP_L6097_thm : uop__GUARD_BIT_IS_UNSET_POP_L6097_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_BIT_IS_UNSET_POP_L6097_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6108-6108` (`opcode:_GUARD_IS_NONE_POP`). -/
def uop__GUARD_IS_NONE_POP_L6108_meta : UopMeta := { name := "_GUARD_IS_NONE_POP", tier := "uop", pops := 1, pushes := 0, delta := (-1), cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6108, lineEnd := 6108 }

def uop__GUARD_IS_NONE_POP_L6108_spec : Prop :=
  (uop__GUARD_IS_NONE_POP_L6108_meta.pushes : Int) - (uop__GUARD_IS_NONE_POP_L6108_meta.pops : Int) = uop__GUARD_IS_NONE_POP_L6108_meta.delta ∧
  (uop__GUARD_IS_NONE_POP_L6108_meta.lineStart ≤ uop__GUARD_IS_NONE_POP_L6108_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_IS_NONE_POP_L6108_meta.pops →
    ((d - uop__GUARD_IS_NONE_POP_L6108_meta.pops + uop__GUARD_IS_NONE_POP_L6108_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_IS_NONE_POP_L6108_meta.delta)

theorem uop__GUARD_IS_NONE_POP_L6108_thm : uop__GUARD_IS_NONE_POP_L6108_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_IS_NONE_POP_L6108_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6117-6117` (`opcode:_GUARD_IS_NOT_NONE_POP`). -/
def uop__GUARD_IS_NOT_NONE_POP_L6117_meta : UopMeta := { name := "_GUARD_IS_NOT_NONE_POP", tier := "uop", pops := 1, pushes := 0, delta := (-1), cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6117, lineEnd := 6117 }

def uop__GUARD_IS_NOT_NONE_POP_L6117_spec : Prop :=
  (uop__GUARD_IS_NOT_NONE_POP_L6117_meta.pushes : Int) - (uop__GUARD_IS_NOT_NONE_POP_L6117_meta.pops : Int) = uop__GUARD_IS_NOT_NONE_POP_L6117_meta.delta ∧
  (uop__GUARD_IS_NOT_NONE_POP_L6117_meta.lineStart ≤ uop__GUARD_IS_NOT_NONE_POP_L6117_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_IS_NOT_NONE_POP_L6117_meta.pops →
    ((d - uop__GUARD_IS_NOT_NONE_POP_L6117_meta.pops + uop__GUARD_IS_NOT_NONE_POP_L6117_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_IS_NOT_NONE_POP_L6117_meta.delta)

theorem uop__GUARD_IS_NOT_NONE_POP_L6117_thm : uop__GUARD_IS_NOT_NONE_POP_L6117_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_IS_NOT_NONE_POP_L6117_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6123-6123` (`opcode:_JUMP_TO_TOP`). -/
def uop__JUMP_TO_TOP_L6123_meta : UopMeta := { name := "_JUMP_TO_TOP", tier := "uop", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6123, lineEnd := 6123 }

def uop__JUMP_TO_TOP_L6123_spec : Prop :=
  (uop__JUMP_TO_TOP_L6123_meta.pushes : Int) - (uop__JUMP_TO_TOP_L6123_meta.pops : Int) = uop__JUMP_TO_TOP_L6123_meta.delta ∧
  (uop__JUMP_TO_TOP_L6123_meta.lineStart ≤ uop__JUMP_TO_TOP_L6123_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__JUMP_TO_TOP_L6123_meta.pops →
    ((d - uop__JUMP_TO_TOP_L6123_meta.pops + uop__JUMP_TO_TOP_L6123_meta.pushes : Nat) : Int) = (d : Int) + uop__JUMP_TO_TOP_L6123_meta.delta)

theorem uop__JUMP_TO_TOP_L6123_thm : uop__JUMP_TO_TOP_L6123_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__JUMP_TO_TOP_L6123_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6127-6127` (`opcode:_SET_IP`). -/
def uop__SET_IP_L6127_meta : UopMeta := { name := "_SET_IP", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 6127, lineEnd := 6127 }

def uop__SET_IP_L6127_spec : Prop :=
  (uop__SET_IP_L6127_meta.pushes : Int) - (uop__SET_IP_L6127_meta.pops : Int) = uop__SET_IP_L6127_meta.delta ∧
  (uop__SET_IP_L6127_meta.lineStart ≤ uop__SET_IP_L6127_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SET_IP_L6127_meta.pops →
    ((d - uop__SET_IP_L6127_meta.pops + uop__SET_IP_L6127_meta.pushes : Nat) : Int) = (d : Int) + uop__SET_IP_L6127_meta.delta)

theorem uop__SET_IP_L6127_thm : uop__SET_IP_L6127_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SET_IP_L6127_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6131-6131` (`opcode:_CHECK_STACK_SPACE_OPERAND`). -/
def uop__CHECK_STACK_SPACE_OPERAND_L6131_meta : UopMeta := { name := "_CHECK_STACK_SPACE_OPERAND", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 2, varArity := false, inLean := false, leanMod := "", lineStart := 6131, lineEnd := 6131 }

def uop__CHECK_STACK_SPACE_OPERAND_L6131_spec : Prop :=
  (uop__CHECK_STACK_SPACE_OPERAND_L6131_meta.pushes : Int) - (uop__CHECK_STACK_SPACE_OPERAND_L6131_meta.pops : Int) = uop__CHECK_STACK_SPACE_OPERAND_L6131_meta.delta ∧
  (uop__CHECK_STACK_SPACE_OPERAND_L6131_meta.lineStart ≤ uop__CHECK_STACK_SPACE_OPERAND_L6131_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__CHECK_STACK_SPACE_OPERAND_L6131_meta.pops →
    ((d - uop__CHECK_STACK_SPACE_OPERAND_L6131_meta.pops + uop__CHECK_STACK_SPACE_OPERAND_L6131_meta.pushes : Nat) : Int) = (d : Int) + uop__CHECK_STACK_SPACE_OPERAND_L6131_meta.delta)

theorem uop__CHECK_STACK_SPACE_OPERAND_L6131_thm : uop__CHECK_STACK_SPACE_OPERAND_L6131_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__CHECK_STACK_SPACE_OPERAND_L6131_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6145-6145` (`opcode:_EXIT_TRACE`). -/
def uop__EXIT_TRACE_L6145_meta : UopMeta := { name := "_EXIT_TRACE", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 6145, lineEnd := 6145 }

def uop__EXIT_TRACE_L6145_spec : Prop :=
  (uop__EXIT_TRACE_L6145_meta.pushes : Int) - (uop__EXIT_TRACE_L6145_meta.pops : Int) = uop__EXIT_TRACE_L6145_meta.delta ∧
  (uop__EXIT_TRACE_L6145_meta.lineStart ≤ uop__EXIT_TRACE_L6145_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__EXIT_TRACE_L6145_meta.pops →
    ((d - uop__EXIT_TRACE_L6145_meta.pops + uop__EXIT_TRACE_L6145_meta.pushes : Nat) : Int) = (d : Int) + uop__EXIT_TRACE_L6145_meta.delta)

theorem uop__EXIT_TRACE_L6145_thm : uop__EXIT_TRACE_L6145_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__EXIT_TRACE_L6145_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6165-6165` (`opcode:_DYNAMIC_EXIT`). -/
def uop__DYNAMIC_EXIT_L6165_meta : UopMeta := { name := "_DYNAMIC_EXIT", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 6165, lineEnd := 6165 }

def uop__DYNAMIC_EXIT_L6165_spec : Prop :=
  (uop__DYNAMIC_EXIT_L6165_meta.pushes : Int) - (uop__DYNAMIC_EXIT_L6165_meta.pops : Int) = uop__DYNAMIC_EXIT_L6165_meta.delta ∧
  (uop__DYNAMIC_EXIT_L6165_meta.lineStart ≤ uop__DYNAMIC_EXIT_L6165_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__DYNAMIC_EXIT_L6165_meta.pops →
    ((d - uop__DYNAMIC_EXIT_L6165_meta.pops + uop__DYNAMIC_EXIT_L6165_meta.pushes : Nat) : Int) = (d : Int) + uop__DYNAMIC_EXIT_L6165_meta.delta)

theorem uop__DYNAMIC_EXIT_L6165_thm : uop__DYNAMIC_EXIT_L6165_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__DYNAMIC_EXIT_L6165_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6184-6184` (`opcode:_CHECK_VALIDITY`). -/
def uop__CHECK_VALIDITY_L6184_meta : UopMeta := { name := "_CHECK_VALIDITY", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6184, lineEnd := 6184 }

def uop__CHECK_VALIDITY_L6184_spec : Prop :=
  (uop__CHECK_VALIDITY_L6184_meta.pushes : Int) - (uop__CHECK_VALIDITY_L6184_meta.pops : Int) = uop__CHECK_VALIDITY_L6184_meta.delta ∧
  (uop__CHECK_VALIDITY_L6184_meta.lineStart ≤ uop__CHECK_VALIDITY_L6184_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__CHECK_VALIDITY_L6184_meta.pops →
    ((d - uop__CHECK_VALIDITY_L6184_meta.pops + uop__CHECK_VALIDITY_L6184_meta.pushes : Nat) : Int) = (d : Int) + uop__CHECK_VALIDITY_L6184_meta.delta)

theorem uop__CHECK_VALIDITY_L6184_thm : uop__CHECK_VALIDITY_L6184_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__CHECK_VALIDITY_L6184_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6188-6188` (`opcode:_LOAD_CONST_INLINE`). -/
def uop__LOAD_CONST_INLINE_L6188_meta : UopMeta := { name := "_LOAD_CONST_INLINE", tier := "tier2", pops := 0, pushes := 1, delta := 1, cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 6188, lineEnd := 6188 }

def uop__LOAD_CONST_INLINE_L6188_spec : Prop :=
  (uop__LOAD_CONST_INLINE_L6188_meta.pushes : Int) - (uop__LOAD_CONST_INLINE_L6188_meta.pops : Int) = uop__LOAD_CONST_INLINE_L6188_meta.delta ∧
  (uop__LOAD_CONST_INLINE_L6188_meta.lineStart ≤ uop__LOAD_CONST_INLINE_L6188_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__LOAD_CONST_INLINE_L6188_meta.pops →
    ((d - uop__LOAD_CONST_INLINE_L6188_meta.pops + uop__LOAD_CONST_INLINE_L6188_meta.pushes : Nat) : Int) = (d : Int) + uop__LOAD_CONST_INLINE_L6188_meta.delta)

theorem uop__LOAD_CONST_INLINE_L6188_thm : uop__LOAD_CONST_INLINE_L6188_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__LOAD_CONST_INLINE_L6188_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6192-6192` (`opcode:_LOAD_CONST_INLINE_BORROW`). -/
def uop__LOAD_CONST_INLINE_BORROW_L6192_meta : UopMeta := { name := "_LOAD_CONST_INLINE_BORROW", tier := "tier2", pops := 0, pushes := 1, delta := 1, cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 6192, lineEnd := 6192 }

def uop__LOAD_CONST_INLINE_BORROW_L6192_spec : Prop :=
  (uop__LOAD_CONST_INLINE_BORROW_L6192_meta.pushes : Int) - (uop__LOAD_CONST_INLINE_BORROW_L6192_meta.pops : Int) = uop__LOAD_CONST_INLINE_BORROW_L6192_meta.delta ∧
  (uop__LOAD_CONST_INLINE_BORROW_L6192_meta.lineStart ≤ uop__LOAD_CONST_INLINE_BORROW_L6192_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__LOAD_CONST_INLINE_BORROW_L6192_meta.pops →
    ((d - uop__LOAD_CONST_INLINE_BORROW_L6192_meta.pops + uop__LOAD_CONST_INLINE_BORROW_L6192_meta.pushes : Nat) : Int) = (d : Int) + uop__LOAD_CONST_INLINE_BORROW_L6192_meta.delta)

theorem uop__LOAD_CONST_INLINE_BORROW_L6192_thm : uop__LOAD_CONST_INLINE_BORROW_L6192_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__LOAD_CONST_INLINE_BORROW_L6192_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6196-6196` (`opcode:_RROT_3`). -/
def uop__RROT_3_L6196_meta : UopMeta := { name := "_RROT_3", tier := "tier2", pops := 3, pushes := 3, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6196, lineEnd := 6196 }

def uop__RROT_3_L6196_spec : Prop :=
  (uop__RROT_3_L6196_meta.pushes : Int) - (uop__RROT_3_L6196_meta.pops : Int) = uop__RROT_3_L6196_meta.delta ∧
  (uop__RROT_3_L6196_meta.lineStart ≤ uop__RROT_3_L6196_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__RROT_3_L6196_meta.pops →
    ((d - uop__RROT_3_L6196_meta.pops + uop__RROT_3_L6196_meta.pushes : Nat) : Int) = (d : Int) + uop__RROT_3_L6196_meta.delta)

theorem uop__RROT_3_L6196_thm : uop__RROT_3_L6196_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__RROT_3_L6196_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6203-6203` (`opcode:_START_EXECUTOR`). -/
def uop__START_EXECUTOR_L6203_meta : UopMeta := { name := "_START_EXECUTOR", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 6203, lineEnd := 6203 }

def uop__START_EXECUTOR_L6203_spec : Prop :=
  (uop__START_EXECUTOR_L6203_meta.pushes : Int) - (uop__START_EXECUTOR_L6203_meta.pops : Int) = uop__START_EXECUTOR_L6203_meta.delta ∧
  (uop__START_EXECUTOR_L6203_meta.lineStart ≤ uop__START_EXECUTOR_L6203_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__START_EXECUTOR_L6203_meta.pops →
    ((d - uop__START_EXECUTOR_L6203_meta.pops + uop__START_EXECUTOR_L6203_meta.pushes : Nat) : Int) = (d : Int) + uop__START_EXECUTOR_L6203_meta.delta)

theorem uop__START_EXECUTOR_L6203_thm : uop__START_EXECUTOR_L6203_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__START_EXECUTOR_L6203_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6217-6217` (`opcode:_MAKE_WARM`). -/
def uop__MAKE_WARM_L6217_meta : UopMeta := { name := "_MAKE_WARM", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6217, lineEnd := 6217 }

def uop__MAKE_WARM_L6217_spec : Prop :=
  (uop__MAKE_WARM_L6217_meta.pushes : Int) - (uop__MAKE_WARM_L6217_meta.pops : Int) = uop__MAKE_WARM_L6217_meta.delta ∧
  (uop__MAKE_WARM_L6217_meta.lineStart ≤ uop__MAKE_WARM_L6217_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__MAKE_WARM_L6217_meta.pops →
    ((d - uop__MAKE_WARM_L6217_meta.pops + uop__MAKE_WARM_L6217_meta.pushes : Nat) : Int) = (d : Int) + uop__MAKE_WARM_L6217_meta.delta)

theorem uop__MAKE_WARM_L6217_thm : uop__MAKE_WARM_L6217_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__MAKE_WARM_L6217_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6221-6221` (`opcode:_FATAL_ERROR`). -/
def uop__FATAL_ERROR_L6221_meta : UopMeta := { name := "_FATAL_ERROR", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6221, lineEnd := 6221 }

def uop__FATAL_ERROR_L6221_spec : Prop :=
  (uop__FATAL_ERROR_L6221_meta.pushes : Int) - (uop__FATAL_ERROR_L6221_meta.pops : Int) = uop__FATAL_ERROR_L6221_meta.delta ∧
  (uop__FATAL_ERROR_L6221_meta.lineStart ≤ uop__FATAL_ERROR_L6221_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__FATAL_ERROR_L6221_meta.pops →
    ((d - uop__FATAL_ERROR_L6221_meta.pops + uop__FATAL_ERROR_L6221_meta.pushes : Nat) : Int) = (d : Int) + uop__FATAL_ERROR_L6221_meta.delta)

theorem uop__FATAL_ERROR_L6221_thm : uop__FATAL_ERROR_L6221_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__FATAL_ERROR_L6221_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6226-6226` (`opcode:_DEOPT`). -/
def uop__DEOPT_L6226_meta : UopMeta := { name := "_DEOPT", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6226, lineEnd := 6226 }

def uop__DEOPT_L6226_spec : Prop :=
  (uop__DEOPT_L6226_meta.pushes : Int) - (uop__DEOPT_L6226_meta.pops : Int) = uop__DEOPT_L6226_meta.delta ∧
  (uop__DEOPT_L6226_meta.lineStart ≤ uop__DEOPT_L6226_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__DEOPT_L6226_meta.pops →
    ((d - uop__DEOPT_L6226_meta.pops + uop__DEOPT_L6226_meta.pushes : Nat) : Int) = (d : Int) + uop__DEOPT_L6226_meta.delta)

theorem uop__DEOPT_L6226_thm : uop__DEOPT_L6226_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__DEOPT_L6226_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6233-6233` (`opcode:_HANDLE_PENDING_AND_DEOPT`). -/
def uop__HANDLE_PENDING_AND_DEOPT_L6233_meta : UopMeta := { name := "_HANDLE_PENDING_AND_DEOPT", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6233, lineEnd := 6233 }

def uop__HANDLE_PENDING_AND_DEOPT_L6233_spec : Prop :=
  (uop__HANDLE_PENDING_AND_DEOPT_L6233_meta.pushes : Int) - (uop__HANDLE_PENDING_AND_DEOPT_L6233_meta.pops : Int) = uop__HANDLE_PENDING_AND_DEOPT_L6233_meta.delta ∧
  (uop__HANDLE_PENDING_AND_DEOPT_L6233_meta.lineStart ≤ uop__HANDLE_PENDING_AND_DEOPT_L6233_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__HANDLE_PENDING_AND_DEOPT_L6233_meta.pops →
    ((d - uop__HANDLE_PENDING_AND_DEOPT_L6233_meta.pops + uop__HANDLE_PENDING_AND_DEOPT_L6233_meta.pushes : Nat) : Int) = (d : Int) + uop__HANDLE_PENDING_AND_DEOPT_L6233_meta.delta)

theorem uop__HANDLE_PENDING_AND_DEOPT_L6233_thm : uop__HANDLE_PENDING_AND_DEOPT_L6233_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__HANDLE_PENDING_AND_DEOPT_L6233_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6240-6240` (`opcode:_ERROR_POP_N`). -/
def uop__ERROR_POP_N_L6240_meta : UopMeta := { name := "_ERROR_POP_N", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 2, varArity := false, inLean := false, leanMod := "", lineStart := 6240, lineEnd := 6240 }

def uop__ERROR_POP_N_L6240_spec : Prop :=
  (uop__ERROR_POP_N_L6240_meta.pushes : Int) - (uop__ERROR_POP_N_L6240_meta.pops : Int) = uop__ERROR_POP_N_L6240_meta.delta ∧
  (uop__ERROR_POP_N_L6240_meta.lineStart ≤ uop__ERROR_POP_N_L6240_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__ERROR_POP_N_L6240_meta.pops →
    ((d - uop__ERROR_POP_N_L6240_meta.pops + uop__ERROR_POP_N_L6240_meta.pushes : Nat) : Int) = (d : Int) + uop__ERROR_POP_N_L6240_meta.delta)

theorem uop__ERROR_POP_N_L6240_thm : uop__ERROR_POP_N_L6240_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__ERROR_POP_N_L6240_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6248-6248` (`opcode:_SPILL_OR_RELOAD`). -/
def uop__SPILL_OR_RELOAD_L6248_meta : UopMeta := { name := "_SPILL_OR_RELOAD", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6248, lineEnd := 6248 }

def uop__SPILL_OR_RELOAD_L6248_spec : Prop :=
  (uop__SPILL_OR_RELOAD_L6248_meta.pushes : Int) - (uop__SPILL_OR_RELOAD_L6248_meta.pops : Int) = uop__SPILL_OR_RELOAD_L6248_meta.delta ∧
  (uop__SPILL_OR_RELOAD_L6248_meta.lineStart ≤ uop__SPILL_OR_RELOAD_L6248_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPILL_OR_RELOAD_L6248_meta.pops →
    ((d - uop__SPILL_OR_RELOAD_L6248_meta.pops + uop__SPILL_OR_RELOAD_L6248_meta.pushes : Nat) : Int) = (d : Int) + uop__SPILL_OR_RELOAD_L6248_meta.delta)

theorem uop__SPILL_OR_RELOAD_L6248_thm : uop__SPILL_OR_RELOAD_L6248_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPILL_OR_RELOAD_L6248_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6253-6253` (`opcode:_TIER2_RESUME_CHECK`). -/
def uop__TIER2_RESUME_CHECK_L6253_meta : UopMeta := { name := "_TIER2_RESUME_CHECK", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6253, lineEnd := 6253 }

def uop__TIER2_RESUME_CHECK_L6253_spec : Prop :=
  (uop__TIER2_RESUME_CHECK_L6253_meta.pushes : Int) - (uop__TIER2_RESUME_CHECK_L6253_meta.pops : Int) = uop__TIER2_RESUME_CHECK_L6253_meta.delta ∧
  (uop__TIER2_RESUME_CHECK_L6253_meta.lineStart ≤ uop__TIER2_RESUME_CHECK_L6253_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__TIER2_RESUME_CHECK_L6253_meta.pops →
    ((d - uop__TIER2_RESUME_CHECK_L6253_meta.pops + uop__TIER2_RESUME_CHECK_L6253_meta.pushes : Nat) : Int) = (d : Int) + uop__TIER2_RESUME_CHECK_L6253_meta.delta)

theorem uop__TIER2_RESUME_CHECK_L6253_thm : uop__TIER2_RESUME_CHECK_L6253_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__TIER2_RESUME_CHECK_L6253_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6263-6263` (`opcode:_COLD_EXIT`). -/
def uop__COLD_EXIT_L6263_meta : UopMeta := { name := "_COLD_EXIT", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6263, lineEnd := 6263 }

def uop__COLD_EXIT_L6263_spec : Prop :=
  (uop__COLD_EXIT_L6263_meta.pushes : Int) - (uop__COLD_EXIT_L6263_meta.pops : Int) = uop__COLD_EXIT_L6263_meta.delta ∧
  (uop__COLD_EXIT_L6263_meta.lineStart ≤ uop__COLD_EXIT_L6263_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__COLD_EXIT_L6263_meta.pops →
    ((d - uop__COLD_EXIT_L6263_meta.pops + uop__COLD_EXIT_L6263_meta.pushes : Nat) : Int) = (d : Int) + uop__COLD_EXIT_L6263_meta.delta)

theorem uop__COLD_EXIT_L6263_thm : uop__COLD_EXIT_L6263_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__COLD_EXIT_L6263_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6306-6306` (`opcode:_COLD_DYNAMIC_EXIT`). -/
def uop__COLD_DYNAMIC_EXIT_L6306_meta : UopMeta := { name := "_COLD_DYNAMIC_EXIT", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6306, lineEnd := 6306 }

def uop__COLD_DYNAMIC_EXIT_L6306_spec : Prop :=
  (uop__COLD_DYNAMIC_EXIT_L6306_meta.pushes : Int) - (uop__COLD_DYNAMIC_EXIT_L6306_meta.pops : Int) = uop__COLD_DYNAMIC_EXIT_L6306_meta.delta ∧
  (uop__COLD_DYNAMIC_EXIT_L6306_meta.lineStart ≤ uop__COLD_DYNAMIC_EXIT_L6306_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__COLD_DYNAMIC_EXIT_L6306_meta.pops →
    ((d - uop__COLD_DYNAMIC_EXIT_L6306_meta.pops + uop__COLD_DYNAMIC_EXIT_L6306_meta.pushes : Nat) : Int) = (d : Int) + uop__COLD_DYNAMIC_EXIT_L6306_meta.delta)

theorem uop__COLD_DYNAMIC_EXIT_L6306_thm : uop__COLD_DYNAMIC_EXIT_L6306_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__COLD_DYNAMIC_EXIT_L6306_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6314-6314` (`opcode:_GUARD_CODE_VERSION__PUSH_FRAME`). -/
def uop__GUARD_CODE_VERSION__PUSH_FRAME_L6314_meta : UopMeta := { name := "_GUARD_CODE_VERSION__PUSH_FRAME", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 2, varArity := false, inLean := false, leanMod := "", lineStart := 6314, lineEnd := 6314 }

def uop__GUARD_CODE_VERSION__PUSH_FRAME_L6314_spec : Prop :=
  (uop__GUARD_CODE_VERSION__PUSH_FRAME_L6314_meta.pushes : Int) - (uop__GUARD_CODE_VERSION__PUSH_FRAME_L6314_meta.pops : Int) = uop__GUARD_CODE_VERSION__PUSH_FRAME_L6314_meta.delta ∧
  (uop__GUARD_CODE_VERSION__PUSH_FRAME_L6314_meta.lineStart ≤ uop__GUARD_CODE_VERSION__PUSH_FRAME_L6314_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_CODE_VERSION__PUSH_FRAME_L6314_meta.pops →
    ((d - uop__GUARD_CODE_VERSION__PUSH_FRAME_L6314_meta.pops + uop__GUARD_CODE_VERSION__PUSH_FRAME_L6314_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_CODE_VERSION__PUSH_FRAME_L6314_meta.delta)

theorem uop__GUARD_CODE_VERSION__PUSH_FRAME_L6314_thm : uop__GUARD_CODE_VERSION__PUSH_FRAME_L6314_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_CODE_VERSION__PUSH_FRAME_L6314_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6322-6322` (`opcode:_GUARD_CODE_VERSION_YIELD_VALUE`). -/
def uop__GUARD_CODE_VERSION_YIELD_VALUE_L6322_meta : UopMeta := { name := "_GUARD_CODE_VERSION_YIELD_VALUE", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 2, varArity := false, inLean := false, leanMod := "", lineStart := 6322, lineEnd := 6322 }

def uop__GUARD_CODE_VERSION_YIELD_VALUE_L6322_spec : Prop :=
  (uop__GUARD_CODE_VERSION_YIELD_VALUE_L6322_meta.pushes : Int) - (uop__GUARD_CODE_VERSION_YIELD_VALUE_L6322_meta.pops : Int) = uop__GUARD_CODE_VERSION_YIELD_VALUE_L6322_meta.delta ∧
  (uop__GUARD_CODE_VERSION_YIELD_VALUE_L6322_meta.lineStart ≤ uop__GUARD_CODE_VERSION_YIELD_VALUE_L6322_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_CODE_VERSION_YIELD_VALUE_L6322_meta.pops →
    ((d - uop__GUARD_CODE_VERSION_YIELD_VALUE_L6322_meta.pops + uop__GUARD_CODE_VERSION_YIELD_VALUE_L6322_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_CODE_VERSION_YIELD_VALUE_L6322_meta.delta)

theorem uop__GUARD_CODE_VERSION_YIELD_VALUE_L6322_thm : uop__GUARD_CODE_VERSION_YIELD_VALUE_L6322_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_CODE_VERSION_YIELD_VALUE_L6322_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6331-6331` (`opcode:_GUARD_CODE_VERSION_RETURN_VALUE`). -/
def uop__GUARD_CODE_VERSION_RETURN_VALUE_L6331_meta : UopMeta := { name := "_GUARD_CODE_VERSION_RETURN_VALUE", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 2, varArity := false, inLean := false, leanMod := "", lineStart := 6331, lineEnd := 6331 }

def uop__GUARD_CODE_VERSION_RETURN_VALUE_L6331_spec : Prop :=
  (uop__GUARD_CODE_VERSION_RETURN_VALUE_L6331_meta.pushes : Int) - (uop__GUARD_CODE_VERSION_RETURN_VALUE_L6331_meta.pops : Int) = uop__GUARD_CODE_VERSION_RETURN_VALUE_L6331_meta.delta ∧
  (uop__GUARD_CODE_VERSION_RETURN_VALUE_L6331_meta.lineStart ≤ uop__GUARD_CODE_VERSION_RETURN_VALUE_L6331_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_CODE_VERSION_RETURN_VALUE_L6331_meta.pops →
    ((d - uop__GUARD_CODE_VERSION_RETURN_VALUE_L6331_meta.pops + uop__GUARD_CODE_VERSION_RETURN_VALUE_L6331_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_CODE_VERSION_RETURN_VALUE_L6331_meta.delta)

theorem uop__GUARD_CODE_VERSION_RETURN_VALUE_L6331_thm : uop__GUARD_CODE_VERSION_RETURN_VALUE_L6331_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_CODE_VERSION_RETURN_VALUE_L6331_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6340-6340` (`opcode:_GUARD_CODE_VERSION_RETURN_GENERATOR`). -/
def uop__GUARD_CODE_VERSION_RETURN_GENERATOR_L6340_meta : UopMeta := { name := "_GUARD_CODE_VERSION_RETURN_GENERATOR", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 2, varArity := false, inLean := false, leanMod := "", lineStart := 6340, lineEnd := 6340 }

def uop__GUARD_CODE_VERSION_RETURN_GENERATOR_L6340_spec : Prop :=
  (uop__GUARD_CODE_VERSION_RETURN_GENERATOR_L6340_meta.pushes : Int) - (uop__GUARD_CODE_VERSION_RETURN_GENERATOR_L6340_meta.pops : Int) = uop__GUARD_CODE_VERSION_RETURN_GENERATOR_L6340_meta.delta ∧
  (uop__GUARD_CODE_VERSION_RETURN_GENERATOR_L6340_meta.lineStart ≤ uop__GUARD_CODE_VERSION_RETURN_GENERATOR_L6340_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_CODE_VERSION_RETURN_GENERATOR_L6340_meta.pops →
    ((d - uop__GUARD_CODE_VERSION_RETURN_GENERATOR_L6340_meta.pops + uop__GUARD_CODE_VERSION_RETURN_GENERATOR_L6340_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_CODE_VERSION_RETURN_GENERATOR_L6340_meta.delta)

theorem uop__GUARD_CODE_VERSION_RETURN_GENERATOR_L6340_thm : uop__GUARD_CODE_VERSION_RETURN_GENERATOR_L6340_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_CODE_VERSION_RETURN_GENERATOR_L6340_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6349-6349` (`opcode:_GUARD_IP__PUSH_FRAME`). -/
def uop__GUARD_IP__PUSH_FRAME_L6349_meta : UopMeta := { name := "_GUARD_IP__PUSH_FRAME", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 6349, lineEnd := 6349 }

def uop__GUARD_IP__PUSH_FRAME_L6349_spec : Prop :=
  (uop__GUARD_IP__PUSH_FRAME_L6349_meta.pushes : Int) - (uop__GUARD_IP__PUSH_FRAME_L6349_meta.pops : Int) = uop__GUARD_IP__PUSH_FRAME_L6349_meta.delta ∧
  (uop__GUARD_IP__PUSH_FRAME_L6349_meta.lineStart ≤ uop__GUARD_IP__PUSH_FRAME_L6349_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_IP__PUSH_FRAME_L6349_meta.pops →
    ((d - uop__GUARD_IP__PUSH_FRAME_L6349_meta.pops + uop__GUARD_IP__PUSH_FRAME_L6349_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_IP__PUSH_FRAME_L6349_meta.delta)

theorem uop__GUARD_IP__PUSH_FRAME_L6349_thm : uop__GUARD_IP__PUSH_FRAME_L6349_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_IP__PUSH_FRAME_L6349_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6356-6356` (`opcode:_GUARD_IP_YIELD_VALUE`). -/
def uop__GUARD_IP_YIELD_VALUE_L6356_meta : UopMeta := { name := "_GUARD_IP_YIELD_VALUE", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 6356, lineEnd := 6356 }

def uop__GUARD_IP_YIELD_VALUE_L6356_spec : Prop :=
  (uop__GUARD_IP_YIELD_VALUE_L6356_meta.pushes : Int) - (uop__GUARD_IP_YIELD_VALUE_L6356_meta.pops : Int) = uop__GUARD_IP_YIELD_VALUE_L6356_meta.delta ∧
  (uop__GUARD_IP_YIELD_VALUE_L6356_meta.lineStart ≤ uop__GUARD_IP_YIELD_VALUE_L6356_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_IP_YIELD_VALUE_L6356_meta.pops →
    ((d - uop__GUARD_IP_YIELD_VALUE_L6356_meta.pops + uop__GUARD_IP_YIELD_VALUE_L6356_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_IP_YIELD_VALUE_L6356_meta.delta)

theorem uop__GUARD_IP_YIELD_VALUE_L6356_thm : uop__GUARD_IP_YIELD_VALUE_L6356_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_IP_YIELD_VALUE_L6356_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6364-6364` (`opcode:_GUARD_IP_RETURN_VALUE`). -/
def uop__GUARD_IP_RETURN_VALUE_L6364_meta : UopMeta := { name := "_GUARD_IP_RETURN_VALUE", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 6364, lineEnd := 6364 }

def uop__GUARD_IP_RETURN_VALUE_L6364_spec : Prop :=
  (uop__GUARD_IP_RETURN_VALUE_L6364_meta.pushes : Int) - (uop__GUARD_IP_RETURN_VALUE_L6364_meta.pops : Int) = uop__GUARD_IP_RETURN_VALUE_L6364_meta.delta ∧
  (uop__GUARD_IP_RETURN_VALUE_L6364_meta.lineStart ≤ uop__GUARD_IP_RETURN_VALUE_L6364_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_IP_RETURN_VALUE_L6364_meta.pops →
    ((d - uop__GUARD_IP_RETURN_VALUE_L6364_meta.pops + uop__GUARD_IP_RETURN_VALUE_L6364_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_IP_RETURN_VALUE_L6364_meta.delta)

theorem uop__GUARD_IP_RETURN_VALUE_L6364_thm : uop__GUARD_IP_RETURN_VALUE_L6364_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_IP_RETURN_VALUE_L6364_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6372-6372` (`opcode:_GUARD_IP_RETURN_GENERATOR`). -/
def uop__GUARD_IP_RETURN_GENERATOR_L6372_meta : UopMeta := { name := "_GUARD_IP_RETURN_GENERATOR", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 6372, lineEnd := 6372 }

def uop__GUARD_IP_RETURN_GENERATOR_L6372_spec : Prop :=
  (uop__GUARD_IP_RETURN_GENERATOR_L6372_meta.pushes : Int) - (uop__GUARD_IP_RETURN_GENERATOR_L6372_meta.pops : Int) = uop__GUARD_IP_RETURN_GENERATOR_L6372_meta.delta ∧
  (uop__GUARD_IP_RETURN_GENERATOR_L6372_meta.lineStart ≤ uop__GUARD_IP_RETURN_GENERATOR_L6372_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_IP_RETURN_GENERATOR_L6372_meta.pops →
    ((d - uop__GUARD_IP_RETURN_GENERATOR_L6372_meta.pops + uop__GUARD_IP_RETURN_GENERATOR_L6372_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_IP_RETURN_GENERATOR_L6372_meta.delta)

theorem uop__GUARD_IP_RETURN_GENERATOR_L6372_thm : uop__GUARD_IP_RETURN_GENERATOR_L6372_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_IP_RETURN_GENERATOR_L6372_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6385-6385` (`opcode:_RECORD_TOS`). -/
def uop__RECORD_TOS_L6385_meta : UopMeta := { name := "_RECORD_TOS", tier := "tier2", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6385, lineEnd := 6385 }

def uop__RECORD_TOS_L6385_spec : Prop :=
  (uop__RECORD_TOS_L6385_meta.pushes : Int) - (uop__RECORD_TOS_L6385_meta.pops : Int) = uop__RECORD_TOS_L6385_meta.delta ∧
  (uop__RECORD_TOS_L6385_meta.lineStart ≤ uop__RECORD_TOS_L6385_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__RECORD_TOS_L6385_meta.pops →
    ((d - uop__RECORD_TOS_L6385_meta.pops + uop__RECORD_TOS_L6385_meta.pushes : Nat) : Int) = (d : Int) + uop__RECORD_TOS_L6385_meta.delta)

theorem uop__RECORD_TOS_L6385_thm : uop__RECORD_TOS_L6385_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__RECORD_TOS_L6385_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6389-6389` (`opcode:_RECORD_TOS_TYPE`). -/
def uop__RECORD_TOS_TYPE_L6389_meta : UopMeta := { name := "_RECORD_TOS_TYPE", tier := "tier2", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6389, lineEnd := 6389 }

def uop__RECORD_TOS_TYPE_L6389_spec : Prop :=
  (uop__RECORD_TOS_TYPE_L6389_meta.pushes : Int) - (uop__RECORD_TOS_TYPE_L6389_meta.pops : Int) = uop__RECORD_TOS_TYPE_L6389_meta.delta ∧
  (uop__RECORD_TOS_TYPE_L6389_meta.lineStart ≤ uop__RECORD_TOS_TYPE_L6389_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__RECORD_TOS_TYPE_L6389_meta.pops →
    ((d - uop__RECORD_TOS_TYPE_L6389_meta.pops + uop__RECORD_TOS_TYPE_L6389_meta.pushes : Nat) : Int) = (d : Int) + uop__RECORD_TOS_TYPE_L6389_meta.delta)

theorem uop__RECORD_TOS_TYPE_L6389_thm : uop__RECORD_TOS_TYPE_L6389_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__RECORD_TOS_TYPE_L6389_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6393-6393` (`opcode:_RECORD_NOS`). -/
def uop__RECORD_NOS_L6393_meta : UopMeta := { name := "_RECORD_NOS", tier := "tier2", pops := 2, pushes := 2, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6393, lineEnd := 6393 }

def uop__RECORD_NOS_L6393_spec : Prop :=
  (uop__RECORD_NOS_L6393_meta.pushes : Int) - (uop__RECORD_NOS_L6393_meta.pops : Int) = uop__RECORD_NOS_L6393_meta.delta ∧
  (uop__RECORD_NOS_L6393_meta.lineStart ≤ uop__RECORD_NOS_L6393_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__RECORD_NOS_L6393_meta.pops →
    ((d - uop__RECORD_NOS_L6393_meta.pops + uop__RECORD_NOS_L6393_meta.pushes : Nat) : Int) = (d : Int) + uop__RECORD_NOS_L6393_meta.delta)

theorem uop__RECORD_NOS_L6393_thm : uop__RECORD_NOS_L6393_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__RECORD_NOS_L6393_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6397-6397` (`opcode:_RECORD_NOS_TYPE`). -/
def uop__RECORD_NOS_TYPE_L6397_meta : UopMeta := { name := "_RECORD_NOS_TYPE", tier := "tier2", pops := 2, pushes := 2, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6397, lineEnd := 6397 }

def uop__RECORD_NOS_TYPE_L6397_spec : Prop :=
  (uop__RECORD_NOS_TYPE_L6397_meta.pushes : Int) - (uop__RECORD_NOS_TYPE_L6397_meta.pops : Int) = uop__RECORD_NOS_TYPE_L6397_meta.delta ∧
  (uop__RECORD_NOS_TYPE_L6397_meta.lineStart ≤ uop__RECORD_NOS_TYPE_L6397_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__RECORD_NOS_TYPE_L6397_meta.pops →
    ((d - uop__RECORD_NOS_TYPE_L6397_meta.pops + uop__RECORD_NOS_TYPE_L6397_meta.pushes : Nat) : Int) = (d : Int) + uop__RECORD_NOS_TYPE_L6397_meta.delta)

theorem uop__RECORD_NOS_TYPE_L6397_thm : uop__RECORD_NOS_TYPE_L6397_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__RECORD_NOS_TYPE_L6397_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6401-6401` (`opcode:_RECORD_NOS_GEN_FUNC`). -/
def uop__RECORD_NOS_GEN_FUNC_L6401_meta : UopMeta := { name := "_RECORD_NOS_GEN_FUNC", tier := "tier2", pops := 2, pushes := 2, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6401, lineEnd := 6401 }

def uop__RECORD_NOS_GEN_FUNC_L6401_spec : Prop :=
  (uop__RECORD_NOS_GEN_FUNC_L6401_meta.pushes : Int) - (uop__RECORD_NOS_GEN_FUNC_L6401_meta.pops : Int) = uop__RECORD_NOS_GEN_FUNC_L6401_meta.delta ∧
  (uop__RECORD_NOS_GEN_FUNC_L6401_meta.lineStart ≤ uop__RECORD_NOS_GEN_FUNC_L6401_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__RECORD_NOS_GEN_FUNC_L6401_meta.pops →
    ((d - uop__RECORD_NOS_GEN_FUNC_L6401_meta.pops + uop__RECORD_NOS_GEN_FUNC_L6401_meta.pushes : Nat) : Int) = (d : Int) + uop__RECORD_NOS_GEN_FUNC_L6401_meta.delta)

theorem uop__RECORD_NOS_GEN_FUNC_L6401_thm : uop__RECORD_NOS_GEN_FUNC_L6401_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__RECORD_NOS_GEN_FUNC_L6401_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6412-6412` (`opcode:_RECORD_3OS_GEN_FUNC`). -/
def uop__RECORD_3OS_GEN_FUNC_L6412_meta : UopMeta := { name := "_RECORD_3OS_GEN_FUNC", tier := "tier2", pops := 3, pushes := 3, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6412, lineEnd := 6412 }

def uop__RECORD_3OS_GEN_FUNC_L6412_spec : Prop :=
  (uop__RECORD_3OS_GEN_FUNC_L6412_meta.pushes : Int) - (uop__RECORD_3OS_GEN_FUNC_L6412_meta.pops : Int) = uop__RECORD_3OS_GEN_FUNC_L6412_meta.delta ∧
  (uop__RECORD_3OS_GEN_FUNC_L6412_meta.lineStart ≤ uop__RECORD_3OS_GEN_FUNC_L6412_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__RECORD_3OS_GEN_FUNC_L6412_meta.pops →
    ((d - uop__RECORD_3OS_GEN_FUNC_L6412_meta.pops + uop__RECORD_3OS_GEN_FUNC_L6412_meta.pushes : Nat) : Int) = (d : Int) + uop__RECORD_3OS_GEN_FUNC_L6412_meta.delta)

theorem uop__RECORD_3OS_GEN_FUNC_L6412_thm : uop__RECORD_3OS_GEN_FUNC_L6412_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__RECORD_3OS_GEN_FUNC_L6412_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6423-6423` (`opcode:_RECORD_4OS`). -/
def uop__RECORD_4OS_L6423_meta : UopMeta := { name := "_RECORD_4OS", tier := "tier2", pops := 4, pushes := 4, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6423, lineEnd := 6423 }

def uop__RECORD_4OS_L6423_spec : Prop :=
  (uop__RECORD_4OS_L6423_meta.pushes : Int) - (uop__RECORD_4OS_L6423_meta.pops : Int) = uop__RECORD_4OS_L6423_meta.delta ∧
  (uop__RECORD_4OS_L6423_meta.lineStart ≤ uop__RECORD_4OS_L6423_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__RECORD_4OS_L6423_meta.pops →
    ((d - uop__RECORD_4OS_L6423_meta.pops + uop__RECORD_4OS_L6423_meta.pushes : Nat) : Int) = (d : Int) + uop__RECORD_4OS_L6423_meta.delta)

theorem uop__RECORD_4OS_L6423_thm : uop__RECORD_4OS_L6423_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__RECORD_4OS_L6423_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6427-6427` (`opcode:_RECORD_CALLABLE`). -/
def uop__RECORD_CALLABLE_L6427_meta : UopMeta := { name := "_RECORD_CALLABLE", tier := "tier2", pops := 3, pushes := 3, delta := 0, cacheSlots := 0, varArity := true, inLean := false, leanMod := "", lineStart := 6427, lineEnd := 6427 }

def uop__RECORD_CALLABLE_L6427_spec : Prop :=
  (uop__RECORD_CALLABLE_L6427_meta.pushes : Int) - (uop__RECORD_CALLABLE_L6427_meta.pops : Int) = uop__RECORD_CALLABLE_L6427_meta.delta ∧
  (uop__RECORD_CALLABLE_L6427_meta.lineStart ≤ uop__RECORD_CALLABLE_L6427_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__RECORD_CALLABLE_L6427_meta.pops →
    ((d - uop__RECORD_CALLABLE_L6427_meta.pops + uop__RECORD_CALLABLE_L6427_meta.pushes : Nat) : Int) = (d : Int) + uop__RECORD_CALLABLE_L6427_meta.delta)

theorem uop__RECORD_CALLABLE_L6427_thm : uop__RECORD_CALLABLE_L6427_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__RECORD_CALLABLE_L6427_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6431-6431` (`opcode:_RECORD_CALLABLE_KW`). -/
def uop__RECORD_CALLABLE_KW_L6431_meta : UopMeta := { name := "_RECORD_CALLABLE_KW", tier := "tier2", pops := 4, pushes := 4, delta := 0, cacheSlots := 0, varArity := true, inLean := false, leanMod := "", lineStart := 6431, lineEnd := 6431 }

def uop__RECORD_CALLABLE_KW_L6431_spec : Prop :=
  (uop__RECORD_CALLABLE_KW_L6431_meta.pushes : Int) - (uop__RECORD_CALLABLE_KW_L6431_meta.pops : Int) = uop__RECORD_CALLABLE_KW_L6431_meta.delta ∧
  (uop__RECORD_CALLABLE_KW_L6431_meta.lineStart ≤ uop__RECORD_CALLABLE_KW_L6431_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__RECORD_CALLABLE_KW_L6431_meta.pops →
    ((d - uop__RECORD_CALLABLE_KW_L6431_meta.pops + uop__RECORD_CALLABLE_KW_L6431_meta.pushes : Nat) : Int) = (d : Int) + uop__RECORD_CALLABLE_KW_L6431_meta.delta)

theorem uop__RECORD_CALLABLE_KW_L6431_thm : uop__RECORD_CALLABLE_KW_L6431_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__RECORD_CALLABLE_KW_L6431_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6435-6435` (`opcode:_RECORD_BOUND_METHOD`). -/
def uop__RECORD_BOUND_METHOD_L6435_meta : UopMeta := { name := "_RECORD_BOUND_METHOD", tier := "tier2", pops := 3, pushes := 3, delta := 0, cacheSlots := 0, varArity := true, inLean := false, leanMod := "", lineStart := 6435, lineEnd := 6435 }

def uop__RECORD_BOUND_METHOD_L6435_spec : Prop :=
  (uop__RECORD_BOUND_METHOD_L6435_meta.pushes : Int) - (uop__RECORD_BOUND_METHOD_L6435_meta.pops : Int) = uop__RECORD_BOUND_METHOD_L6435_meta.delta ∧
  (uop__RECORD_BOUND_METHOD_L6435_meta.lineStart ≤ uop__RECORD_BOUND_METHOD_L6435_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__RECORD_BOUND_METHOD_L6435_meta.pops →
    ((d - uop__RECORD_BOUND_METHOD_L6435_meta.pops + uop__RECORD_BOUND_METHOD_L6435_meta.pushes : Nat) : Int) = (d : Int) + uop__RECORD_BOUND_METHOD_L6435_meta.delta)

theorem uop__RECORD_BOUND_METHOD_L6435_thm : uop__RECORD_BOUND_METHOD_L6435_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__RECORD_BOUND_METHOD_L6435_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:6443-6443` (`opcode:_RECORD_CODE`). -/
def uop__RECORD_CODE_L6443_meta : UopMeta := { name := "_RECORD_CODE", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 6443, lineEnd := 6443 }

def uop__RECORD_CODE_L6443_spec : Prop :=
  (uop__RECORD_CODE_L6443_meta.pushes : Int) - (uop__RECORD_CODE_L6443_meta.pops : Int) = uop__RECORD_CODE_L6443_meta.delta ∧
  (uop__RECORD_CODE_L6443_meta.lineStart ≤ uop__RECORD_CODE_L6443_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__RECORD_CODE_L6443_meta.pops →
    ((d - uop__RECORD_CODE_L6443_meta.pops + uop__RECORD_CODE_L6443_meta.pushes : Nat) : Int) = (d : Int) + uop__RECORD_CODE_L6443_meta.delta)

theorem uop__RECORD_CODE_L6443_thm : uop__RECORD_CODE_L6443_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__RECORD_CODE_L6443_meta] at hd ⊢
  try omega

def entries : List Entry := [
  { id := "c-wp-Python-bytecodes-c-opcode-CALL-KW-NON-PY-L5585"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_CALL_KW_NON_PY"]
    statement := "opcode:_CALL_KW_NON_PY (uop): pops=4, pushes=1, delta=-3, caches=0, varArity=true, lean=Uops3"
    source := "Python/bytecodes.c:5585-5585"
    status := .proven
    prop := ``uop__CALL_KW_NON_PY_L5585_spec
    thm := some ``uop__CALL_KW_NON_PY_L5585_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-CALL-FUNCTION-EX-L5716"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_CALL_FUNCTION_EX"]
    statement := "opcode:_SPECIALIZE_CALL_FUNCTION_EX (specializing): pops=4, pushes=4, delta=0, caches=1, varArity=false"
    source := "Python/bytecodes.c:5716-5716"
    status := .proven
    prop := ``uop__SPECIALIZE_CALL_FUNCTION_EX_L5716_spec
    thm := some ``uop__SPECIALIZE_CALL_FUNCTION_EX_L5716_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CHECK-IS-NOT-PY-CALLABLE-EX-L5773"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_CHECK_IS_NOT_PY_CALLABLE_EX"]
    statement := "opcode:_CHECK_IS_NOT_PY_CALLABLE_EX (uop): pops=4, pushes=4, delta=0, caches=0, varArity=false, lean=Uops3"
    source := "Python/bytecodes.c:5773-5773"
    status := .proven
    prop := ``uop__CHECK_IS_NOT_PY_CALLABLE_EX_L5773_spec
    thm := some ``uop__CHECK_IS_NOT_PY_CALLABLE_EX_L5773_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CALL-FUNCTION-EX-NON-PY-GENERAL-L5778"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_CALL_FUNCTION_EX_NON_PY_GENERAL"]
    statement := "opcode:_CALL_FUNCTION_EX_NON_PY_GENERAL (uop): pops=4, pushes=1, delta=-3, caches=0, varArity=false, lean=Uops3"
    source := "Python/bytecodes.c:5778-5778"
    status := .proven
    prop := ``uop__CALL_FUNCTION_EX_NON_PY_GENERAL_L5778_spec
    thm := some ``uop__CALL_FUNCTION_EX_NON_PY_GENERAL_L5778_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-MAKE-FUNCTION-L5807"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_MAKE_FUNCTION"]
    statement := "opcode:_MAKE_FUNCTION (uop): pops=1, pushes=2, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:5807-5807"
    status := .proven
    prop := ``uop__MAKE_FUNCTION_L5807_spec
    thm := some ``uop__MAKE_FUNCTION_L5807_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-BINARY-OP-L5910"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_BINARY_OP"]
    statement := "opcode:_SPECIALIZE_BINARY_OP (specializing): pops=2, pushes=2, delta=0, caches=1, varArity=false, lean=Uops3"
    source := "Python/bytecodes.c:5910-5910"
    status := .proven
    prop := ``uop__SPECIALIZE_BINARY_OP_L5910_spec
    thm := some ``uop__SPECIALIZE_BINARY_OP_L5910_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-MONITOR-JUMP-BACKWARD-L5996"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_MONITOR_JUMP_BACKWARD"]
    statement := "opcode:_MONITOR_JUMP_BACKWARD (uop): pops=0, pushes=0, delta=0, caches=0, varArity=false, lean=Uops3"
    source := "Python/bytecodes.c:5996-5996"
    status := .proven
    prop := ``uop__MONITOR_JUMP_BACKWARD_L5996_spec
    thm := some ``uop__MONITOR_JUMP_BACKWARD_L5996_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-IS-TRUE-POP-L6074"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_IS_TRUE_POP"]
    statement := "opcode:_GUARD_IS_TRUE_POP (uop): pops=1, pushes=0, delta=-1, caches=0, varArity=false"
    source := "Python/bytecodes.c:6074-6074"
    status := .proven
    prop := ``uop__GUARD_IS_TRUE_POP_L6074_spec
    thm := some ``uop__GUARD_IS_TRUE_POP_L6074_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-IS-FALSE-POP-L6080"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_IS_FALSE_POP"]
    statement := "opcode:_GUARD_IS_FALSE_POP (uop): pops=1, pushes=0, delta=-1, caches=0, varArity=false"
    source := "Python/bytecodes.c:6080-6080"
    status := .proven
    prop := ``uop__GUARD_IS_FALSE_POP_L6080_spec
    thm := some ``uop__GUARD_IS_FALSE_POP_L6080_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-BIT-IS-SET-POP-L6086"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_BIT_IS_SET_POP"]
    statement := "opcode:_GUARD_BIT_IS_SET_POP (replicate): pops=1, pushes=0, delta=-1, caches=0, varArity=false"
    source := "Python/bytecodes.c:6086-6086"
    status := .proven
    prop := ``uop__GUARD_BIT_IS_SET_POP_L6086_spec
    thm := some ``uop__GUARD_BIT_IS_SET_POP_L6086_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-BIT-IS-UNSET-POP-L6097"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_BIT_IS_UNSET_POP"]
    statement := "opcode:_GUARD_BIT_IS_UNSET_POP (replicate): pops=1, pushes=0, delta=-1, caches=0, varArity=false"
    source := "Python/bytecodes.c:6097-6097"
    status := .proven
    prop := ``uop__GUARD_BIT_IS_UNSET_POP_L6097_spec
    thm := some ``uop__GUARD_BIT_IS_UNSET_POP_L6097_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-IS-NONE-POP-L6108"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_IS_NONE_POP"]
    statement := "opcode:_GUARD_IS_NONE_POP (uop): pops=1, pushes=0, delta=-1, caches=0, varArity=false"
    source := "Python/bytecodes.c:6108-6108"
    status := .proven
    prop := ``uop__GUARD_IS_NONE_POP_L6108_spec
    thm := some ``uop__GUARD_IS_NONE_POP_L6108_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-IS-NOT-NONE-POP-L6117"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_IS_NOT_NONE_POP"]
    statement := "opcode:_GUARD_IS_NOT_NONE_POP (uop): pops=1, pushes=0, delta=-1, caches=0, varArity=false"
    source := "Python/bytecodes.c:6117-6117"
    status := .proven
    prop := ``uop__GUARD_IS_NOT_NONE_POP_L6117_spec
    thm := some ``uop__GUARD_IS_NOT_NONE_POP_L6117_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-JUMP-TO-TOP-L6123"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_JUMP_TO_TOP"]
    statement := "opcode:_JUMP_TO_TOP (uop): pops=0, pushes=0, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6123-6123"
    status := .proven
    prop := ``uop__JUMP_TO_TOP_L6123_spec
    thm := some ``uop__JUMP_TO_TOP_L6123_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SET-IP-L6127"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SET_IP"]
    statement := "opcode:_SET_IP (tier2): pops=0, pushes=0, delta=0, caches=4, varArity=false"
    source := "Python/bytecodes.c:6127-6127"
    status := .proven
    prop := ``uop__SET_IP_L6127_spec
    thm := some ``uop__SET_IP_L6127_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CHECK-STACK-SPACE-OPERAND-L6131"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_CHECK_STACK_SPACE_OPERAND"]
    statement := "opcode:_CHECK_STACK_SPACE_OPERAND (tier2): pops=0, pushes=0, delta=0, caches=2, varArity=false"
    source := "Python/bytecodes.c:6131-6131"
    status := .proven
    prop := ``uop__CHECK_STACK_SPACE_OPERAND_L6131_spec
    thm := some ``uop__CHECK_STACK_SPACE_OPERAND_L6131_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-EXIT-TRACE-L6145"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_EXIT_TRACE"]
    statement := "opcode:_EXIT_TRACE (tier2): pops=0, pushes=0, delta=0, caches=4, varArity=false"
    source := "Python/bytecodes.c:6145-6145"
    status := .proven
    prop := ``uop__EXIT_TRACE_L6145_spec
    thm := some ``uop__EXIT_TRACE_L6145_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-DYNAMIC-EXIT-L6165"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_DYNAMIC_EXIT"]
    statement := "opcode:_DYNAMIC_EXIT (tier2): pops=0, pushes=0, delta=0, caches=4, varArity=false"
    source := "Python/bytecodes.c:6165-6165"
    status := .proven
    prop := ``uop__DYNAMIC_EXIT_L6165_spec
    thm := some ``uop__DYNAMIC_EXIT_L6165_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CHECK-VALIDITY-L6184"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_CHECK_VALIDITY"]
    statement := "opcode:_CHECK_VALIDITY (tier2): pops=0, pushes=0, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6184-6184"
    status := .proven
    prop := ``uop__CHECK_VALIDITY_L6184_spec
    thm := some ``uop__CHECK_VALIDITY_L6184_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-CONST-INLINE-L6188"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_LOAD_CONST_INLINE"]
    statement := "opcode:_LOAD_CONST_INLINE (tier2): pops=0, pushes=1, delta=1, caches=4, varArity=false"
    source := "Python/bytecodes.c:6188-6188"
    status := .proven
    prop := ``uop__LOAD_CONST_INLINE_L6188_spec
    thm := some ``uop__LOAD_CONST_INLINE_L6188_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-CONST-INLINE-BORROW-L6192"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_LOAD_CONST_INLINE_BORROW"]
    statement := "opcode:_LOAD_CONST_INLINE_BORROW (tier2): pops=0, pushes=1, delta=1, caches=4, varArity=false"
    source := "Python/bytecodes.c:6192-6192"
    status := .proven
    prop := ``uop__LOAD_CONST_INLINE_BORROW_L6192_spec
    thm := some ``uop__LOAD_CONST_INLINE_BORROW_L6192_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-RROT-3-L6196"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_RROT_3"]
    statement := "opcode:_RROT_3 (tier2): pops=3, pushes=3, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6196-6196"
    status := .proven
    prop := ``uop__RROT_3_L6196_spec
    thm := some ``uop__RROT_3_L6196_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-START-EXECUTOR-L6203"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_START_EXECUTOR"]
    statement := "opcode:_START_EXECUTOR (tier2): pops=0, pushes=0, delta=0, caches=4, varArity=false"
    source := "Python/bytecodes.c:6203-6203"
    status := .proven
    prop := ``uop__START_EXECUTOR_L6203_spec
    thm := some ``uop__START_EXECUTOR_L6203_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-MAKE-WARM-L6217"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_MAKE_WARM"]
    statement := "opcode:_MAKE_WARM (tier2): pops=0, pushes=0, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6217-6217"
    status := .proven
    prop := ``uop__MAKE_WARM_L6217_spec
    thm := some ``uop__MAKE_WARM_L6217_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-FATAL-ERROR-L6221"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_FATAL_ERROR"]
    statement := "opcode:_FATAL_ERROR (tier2): pops=0, pushes=0, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6221-6221"
    status := .proven
    prop := ``uop__FATAL_ERROR_L6221_spec
    thm := some ``uop__FATAL_ERROR_L6221_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-DEOPT-L6226"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_DEOPT"]
    statement := "opcode:_DEOPT (tier2): pops=0, pushes=0, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6226-6226"
    status := .proven
    prop := ``uop__DEOPT_L6226_spec
    thm := some ``uop__DEOPT_L6226_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-HANDLE-PENDING-AND-DEOPT-L6233"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_HANDLE_PENDING_AND_DEOPT"]
    statement := "opcode:_HANDLE_PENDING_AND_DEOPT (tier2): pops=0, pushes=0, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6233-6233"
    status := .proven
    prop := ``uop__HANDLE_PENDING_AND_DEOPT_L6233_spec
    thm := some ``uop__HANDLE_PENDING_AND_DEOPT_L6233_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-ERROR-POP-N-L6240"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_ERROR_POP_N"]
    statement := "opcode:_ERROR_POP_N (tier2): pops=0, pushes=0, delta=0, caches=2, varArity=false"
    source := "Python/bytecodes.c:6240-6240"
    status := .proven
    prop := ``uop__ERROR_POP_N_L6240_spec
    thm := some ``uop__ERROR_POP_N_L6240_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPILL-OR-RELOAD-L6248"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPILL_OR_RELOAD"]
    statement := "opcode:_SPILL_OR_RELOAD (tier2): pops=0, pushes=0, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6248-6248"
    status := .proven
    prop := ``uop__SPILL_OR_RELOAD_L6248_spec
    thm := some ``uop__SPILL_OR_RELOAD_L6248_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-TIER2-RESUME-CHECK-L6253"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_TIER2_RESUME_CHECK"]
    statement := "opcode:_TIER2_RESUME_CHECK (tier2): pops=0, pushes=0, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6253-6253"
    status := .proven
    prop := ``uop__TIER2_RESUME_CHECK_L6253_spec
    thm := some ``uop__TIER2_RESUME_CHECK_L6253_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-COLD-EXIT-L6263"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_COLD_EXIT"]
    statement := "opcode:_COLD_EXIT (tier2): pops=0, pushes=0, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6263-6263"
    status := .proven
    prop := ``uop__COLD_EXIT_L6263_spec
    thm := some ``uop__COLD_EXIT_L6263_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-COLD-DYNAMIC-EXIT-L6306"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_COLD_DYNAMIC_EXIT"]
    statement := "opcode:_COLD_DYNAMIC_EXIT (tier2): pops=0, pushes=0, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6306-6306"
    status := .proven
    prop := ``uop__COLD_DYNAMIC_EXIT_L6306_spec
    thm := some ``uop__COLD_DYNAMIC_EXIT_L6306_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-CODE-VERSION-PUSH-FRAME-L6314"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_CODE_VERSION__PUSH_FRAME"]
    statement := "opcode:_GUARD_CODE_VERSION__PUSH_FRAME (tier2): pops=0, pushes=0, delta=0, caches=2, varArity=false"
    source := "Python/bytecodes.c:6314-6314"
    status := .proven
    prop := ``uop__GUARD_CODE_VERSION__PUSH_FRAME_L6314_spec
    thm := some ``uop__GUARD_CODE_VERSION__PUSH_FRAME_L6314_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-CODE-VERSION-YIELD-VALUE-L6322"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_CODE_VERSION_YIELD_VALUE"]
    statement := "opcode:_GUARD_CODE_VERSION_YIELD_VALUE (tier2): pops=0, pushes=0, delta=0, caches=2, varArity=false"
    source := "Python/bytecodes.c:6322-6322"
    status := .proven
    prop := ``uop__GUARD_CODE_VERSION_YIELD_VALUE_L6322_spec
    thm := some ``uop__GUARD_CODE_VERSION_YIELD_VALUE_L6322_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-CODE-VERSION-RETURN-VALUE-L6331"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_CODE_VERSION_RETURN_VALUE"]
    statement := "opcode:_GUARD_CODE_VERSION_RETURN_VALUE (tier2): pops=0, pushes=0, delta=0, caches=2, varArity=false"
    source := "Python/bytecodes.c:6331-6331"
    status := .proven
    prop := ``uop__GUARD_CODE_VERSION_RETURN_VALUE_L6331_spec
    thm := some ``uop__GUARD_CODE_VERSION_RETURN_VALUE_L6331_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-CODE-VERSION-RETURN-GENERATOR-L6340"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_CODE_VERSION_RETURN_GENERATOR"]
    statement := "opcode:_GUARD_CODE_VERSION_RETURN_GENERATOR (tier2): pops=0, pushes=0, delta=0, caches=2, varArity=false"
    source := "Python/bytecodes.c:6340-6340"
    status := .proven
    prop := ``uop__GUARD_CODE_VERSION_RETURN_GENERATOR_L6340_spec
    thm := some ``uop__GUARD_CODE_VERSION_RETURN_GENERATOR_L6340_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-IP-PUSH-FRAME-L6349"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_IP__PUSH_FRAME"]
    statement := "opcode:_GUARD_IP__PUSH_FRAME (tier2): pops=0, pushes=0, delta=0, caches=4, varArity=false"
    source := "Python/bytecodes.c:6349-6349"
    status := .proven
    prop := ``uop__GUARD_IP__PUSH_FRAME_L6349_spec
    thm := some ``uop__GUARD_IP__PUSH_FRAME_L6349_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-IP-YIELD-VALUE-L6356"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_IP_YIELD_VALUE"]
    statement := "opcode:_GUARD_IP_YIELD_VALUE (tier2): pops=0, pushes=0, delta=0, caches=4, varArity=false"
    source := "Python/bytecodes.c:6356-6356"
    status := .proven
    prop := ``uop__GUARD_IP_YIELD_VALUE_L6356_spec
    thm := some ``uop__GUARD_IP_YIELD_VALUE_L6356_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-IP-RETURN-VALUE-L6364"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_IP_RETURN_VALUE"]
    statement := "opcode:_GUARD_IP_RETURN_VALUE (tier2): pops=0, pushes=0, delta=0, caches=4, varArity=false"
    source := "Python/bytecodes.c:6364-6364"
    status := .proven
    prop := ``uop__GUARD_IP_RETURN_VALUE_L6364_spec
    thm := some ``uop__GUARD_IP_RETURN_VALUE_L6364_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-IP-RETURN-GENERATOR-L6372"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_IP_RETURN_GENERATOR"]
    statement := "opcode:_GUARD_IP_RETURN_GENERATOR (tier2): pops=0, pushes=0, delta=0, caches=4, varArity=false"
    source := "Python/bytecodes.c:6372-6372"
    status := .proven
    prop := ``uop__GUARD_IP_RETURN_GENERATOR_L6372_spec
    thm := some ``uop__GUARD_IP_RETURN_GENERATOR_L6372_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-RECORD-TOS-L6385"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_RECORD_TOS"]
    statement := "opcode:_RECORD_TOS (tier2): pops=1, pushes=1, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6385-6385"
    status := .proven
    prop := ``uop__RECORD_TOS_L6385_spec
    thm := some ``uop__RECORD_TOS_L6385_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-RECORD-TOS-TYPE-L6389"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_RECORD_TOS_TYPE"]
    statement := "opcode:_RECORD_TOS_TYPE (tier2): pops=1, pushes=1, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6389-6389"
    status := .proven
    prop := ``uop__RECORD_TOS_TYPE_L6389_spec
    thm := some ``uop__RECORD_TOS_TYPE_L6389_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-RECORD-NOS-L6393"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_RECORD_NOS"]
    statement := "opcode:_RECORD_NOS (tier2): pops=2, pushes=2, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6393-6393"
    status := .proven
    prop := ``uop__RECORD_NOS_L6393_spec
    thm := some ``uop__RECORD_NOS_L6393_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-RECORD-NOS-TYPE-L6397"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_RECORD_NOS_TYPE"]
    statement := "opcode:_RECORD_NOS_TYPE (tier2): pops=2, pushes=2, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6397-6397"
    status := .proven
    prop := ``uop__RECORD_NOS_TYPE_L6397_spec
    thm := some ``uop__RECORD_NOS_TYPE_L6397_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-RECORD-NOS-GEN-FUNC-L6401"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_RECORD_NOS_GEN_FUNC"]
    statement := "opcode:_RECORD_NOS_GEN_FUNC (tier2): pops=2, pushes=2, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6401-6401"
    status := .proven
    prop := ``uop__RECORD_NOS_GEN_FUNC_L6401_spec
    thm := some ``uop__RECORD_NOS_GEN_FUNC_L6401_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-RECORD-3OS-GEN-FUNC-L6412"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_RECORD_3OS_GEN_FUNC"]
    statement := "opcode:_RECORD_3OS_GEN_FUNC (tier2): pops=3, pushes=3, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6412-6412"
    status := .proven
    prop := ``uop__RECORD_3OS_GEN_FUNC_L6412_spec
    thm := some ``uop__RECORD_3OS_GEN_FUNC_L6412_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-RECORD-4OS-L6423"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_RECORD_4OS"]
    statement := "opcode:_RECORD_4OS (tier2): pops=4, pushes=4, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6423-6423"
    status := .proven
    prop := ``uop__RECORD_4OS_L6423_spec
    thm := some ``uop__RECORD_4OS_L6423_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-RECORD-CALLABLE-L6427"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_RECORD_CALLABLE"]
    statement := "opcode:_RECORD_CALLABLE (tier2): pops=3, pushes=3, delta=0, caches=0, varArity=true"
    source := "Python/bytecodes.c:6427-6427"
    status := .proven
    prop := ``uop__RECORD_CALLABLE_L6427_spec
    thm := some ``uop__RECORD_CALLABLE_L6427_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-RECORD-CALLABLE-KW-L6431"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_RECORD_CALLABLE_KW"]
    statement := "opcode:_RECORD_CALLABLE_KW (tier2): pops=4, pushes=4, delta=0, caches=0, varArity=true"
    source := "Python/bytecodes.c:6431-6431"
    status := .proven
    prop := ``uop__RECORD_CALLABLE_KW_L6431_spec
    thm := some ``uop__RECORD_CALLABLE_KW_L6431_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-RECORD-BOUND-METHOD-L6435"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_RECORD_BOUND_METHOD"]
    statement := "opcode:_RECORD_BOUND_METHOD (tier2): pops=3, pushes=3, delta=0, caches=0, varArity=true"
    source := "Python/bytecodes.c:6435-6435"
    status := .proven
    prop := ``uop__RECORD_BOUND_METHOD_L6435_spec
    thm := some ``uop__RECORD_BOUND_METHOD_L6435_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-RECORD-CODE-L6443"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_RECORD_CODE"]
    statement := "opcode:_RECORD_CODE (tier2): pops=0, pushes=0, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:6443-6443"
    status := .proven
    prop := ``uop__RECORD_CODE_L6443_spec
    thm := some ``uop__RECORD_CODE_L6443_thm }
]

end PyLean.CWP.BytecodesUopsBridge3
