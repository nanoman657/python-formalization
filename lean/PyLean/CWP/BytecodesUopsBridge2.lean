import PyLean.Registry

/-! Real CPython 3.15.2 `Python/bytecodes.c` micro-op stack-effect bridge (shard 2). -/
namespace PyLean.CWP.BytecodesUopsBridge2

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

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2080-2080` (`opcode:_UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE`). -/
def uop__UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE_L2080_meta : UopMeta := { name := "_UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE", tier := "uop", pops := 1, pushes := 2, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 2080, lineEnd := 2080 }

def uop__UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE_L2080_spec : Prop :=
  (uop__UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE_L2080_meta.pushes : Int) - (uop__UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE_L2080_meta.pops : Int) = uop__UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE_L2080_meta.delta ∧
  (uop__UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE_L2080_meta.lineStart ≤ uop__UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE_L2080_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE_L2080_meta.pops →
    ((d - uop__UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE_L2080_meta.pops + uop__UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE_L2080_meta.pushes : Nat) : Int) = (d : Int) + uop__UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE_L2080_meta.delta)

theorem uop__UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE_L2080_thm : uop__UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE_L2080_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE_L2080_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2089-2089` (`opcode:_UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE`). -/
def uop__UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE_L2089_meta : UopMeta := { name := "_UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE", tier := "uop", pops := 1, pushes := 3, delta := 2, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 2089, lineEnd := 2089 }

def uop__UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE_L2089_spec : Prop :=
  (uop__UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE_L2089_meta.pushes : Int) - (uop__UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE_L2089_meta.pops : Int) = uop__UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE_L2089_meta.delta ∧
  (uop__UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE_L2089_meta.lineStart ≤ uop__UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE_L2089_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE_L2089_meta.pops →
    ((d - uop__UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE_L2089_meta.pops + uop__UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE_L2089_meta.pushes : Nat) : Int) = (d : Int) + uop__UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE_L2089_meta.delta)

theorem uop__UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE_L2089_thm : uop__UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE_L2089_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE_L2089_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2114-2114` (`opcode:_UNPACK_SEQUENCE_UNIQUE_TUPLE`). -/
def uop__UNPACK_SEQUENCE_UNIQUE_TUPLE_L2114_meta : UopMeta := { name := "_UNPACK_SEQUENCE_UNIQUE_TUPLE", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := true, inLean := false, leanMod := "", lineStart := 2114, lineEnd := 2114 }

def uop__UNPACK_SEQUENCE_UNIQUE_TUPLE_L2114_spec : Prop :=
  (uop__UNPACK_SEQUENCE_UNIQUE_TUPLE_L2114_meta.pushes : Int) - (uop__UNPACK_SEQUENCE_UNIQUE_TUPLE_L2114_meta.pops : Int) = uop__UNPACK_SEQUENCE_UNIQUE_TUPLE_L2114_meta.delta ∧
  (uop__UNPACK_SEQUENCE_UNIQUE_TUPLE_L2114_meta.lineStart ≤ uop__UNPACK_SEQUENCE_UNIQUE_TUPLE_L2114_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__UNPACK_SEQUENCE_UNIQUE_TUPLE_L2114_meta.pops →
    ((d - uop__UNPACK_SEQUENCE_UNIQUE_TUPLE_L2114_meta.pops + uop__UNPACK_SEQUENCE_UNIQUE_TUPLE_L2114_meta.pushes : Nat) : Int) = (d : Int) + uop__UNPACK_SEQUENCE_UNIQUE_TUPLE_L2114_meta.delta)

theorem uop__UNPACK_SEQUENCE_UNIQUE_TUPLE_L2114_thm : uop__UNPACK_SEQUENCE_UNIQUE_TUPLE_L2114_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__UNPACK_SEQUENCE_UNIQUE_TUPLE_L2114_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2161-2161` (`opcode:_SPECIALIZE_STORE_ATTR`). -/
def uop__SPECIALIZE_STORE_ATTR_L2161_meta : UopMeta := { name := "_SPECIALIZE_STORE_ATTR", tier := "specializing", pops := 1, pushes := 1, delta := 0, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 2161, lineEnd := 2161 }

def uop__SPECIALIZE_STORE_ATTR_L2161_spec : Prop :=
  (uop__SPECIALIZE_STORE_ATTR_L2161_meta.pushes : Int) - (uop__SPECIALIZE_STORE_ATTR_L2161_meta.pops : Int) = uop__SPECIALIZE_STORE_ATTR_L2161_meta.delta ∧
  (uop__SPECIALIZE_STORE_ATTR_L2161_meta.lineStart ≤ uop__SPECIALIZE_STORE_ATTR_L2161_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_STORE_ATTR_L2161_meta.pops →
    ((d - uop__SPECIALIZE_STORE_ATTR_L2161_meta.pops + uop__SPECIALIZE_STORE_ATTR_L2161_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_STORE_ATTR_L2161_meta.delta)

theorem uop__SPECIALIZE_STORE_ATTR_L2161_thm : uop__SPECIALIZE_STORE_ATTR_L2161_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_STORE_ATTR_L2161_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2256-2256` (`opcode:_SPECIALIZE_LOAD_GLOBAL`). -/
def uop__SPECIALIZE_LOAD_GLOBAL_L2256_meta : UopMeta := { name := "_SPECIALIZE_LOAD_GLOBAL", tier := "specializing", pops := 0, pushes := 0, delta := 0, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 2256, lineEnd := 2256 }

def uop__SPECIALIZE_LOAD_GLOBAL_L2256_spec : Prop :=
  (uop__SPECIALIZE_LOAD_GLOBAL_L2256_meta.pushes : Int) - (uop__SPECIALIZE_LOAD_GLOBAL_L2256_meta.pops : Int) = uop__SPECIALIZE_LOAD_GLOBAL_L2256_meta.delta ∧
  (uop__SPECIALIZE_LOAD_GLOBAL_L2256_meta.lineStart ≤ uop__SPECIALIZE_LOAD_GLOBAL_L2256_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_LOAD_GLOBAL_L2256_meta.pops →
    ((d - uop__SPECIALIZE_LOAD_GLOBAL_L2256_meta.pops + uop__SPECIALIZE_LOAD_GLOBAL_L2256_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_LOAD_GLOBAL_L2256_meta.delta)

theorem uop__SPECIALIZE_LOAD_GLOBAL_L2256_thm : uop__SPECIALIZE_LOAD_GLOBAL_L2256_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_LOAD_GLOBAL_L2256_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2291-2291` (`opcode:_GUARD_GLOBALS_VERSION`). -/
def uop__GUARD_GLOBALS_VERSION_L2291_meta : UopMeta := { name := "_GUARD_GLOBALS_VERSION", tier := "uop", pops := 0, pushes := 0, delta := 0, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 2291, lineEnd := 2291 }

def uop__GUARD_GLOBALS_VERSION_L2291_spec : Prop :=
  (uop__GUARD_GLOBALS_VERSION_L2291_meta.pushes : Int) - (uop__GUARD_GLOBALS_VERSION_L2291_meta.pops : Int) = uop__GUARD_GLOBALS_VERSION_L2291_meta.delta ∧
  (uop__GUARD_GLOBALS_VERSION_L2291_meta.lineStart ≤ uop__GUARD_GLOBALS_VERSION_L2291_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_GLOBALS_VERSION_L2291_meta.pops →
    ((d - uop__GUARD_GLOBALS_VERSION_L2291_meta.pops + uop__GUARD_GLOBALS_VERSION_L2291_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_GLOBALS_VERSION_L2291_meta.delta)

theorem uop__GUARD_GLOBALS_VERSION_L2291_thm : uop__GUARD_GLOBALS_VERSION_L2291_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_GLOBALS_VERSION_L2291_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2299-2299` (`opcode:_LOAD_GLOBAL_MODULE`). -/
def uop__LOAD_GLOBAL_MODULE_L2299_meta : UopMeta := { name := "_LOAD_GLOBAL_MODULE", tier := "uop", pops := 0, pushes := 1, delta := 1, cacheSlots := 3, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 2299, lineEnd := 2299 }

def uop__LOAD_GLOBAL_MODULE_L2299_spec : Prop :=
  (uop__LOAD_GLOBAL_MODULE_L2299_meta.pushes : Int) - (uop__LOAD_GLOBAL_MODULE_L2299_meta.pops : Int) = uop__LOAD_GLOBAL_MODULE_L2299_meta.delta ∧
  (uop__LOAD_GLOBAL_MODULE_L2299_meta.lineStart ≤ uop__LOAD_GLOBAL_MODULE_L2299_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__LOAD_GLOBAL_MODULE_L2299_meta.pops →
    ((d - uop__LOAD_GLOBAL_MODULE_L2299_meta.pops + uop__LOAD_GLOBAL_MODULE_L2299_meta.pushes : Nat) : Int) = (d : Int) + uop__LOAD_GLOBAL_MODULE_L2299_meta.delta)

theorem uop__LOAD_GLOBAL_MODULE_L2299_thm : uop__LOAD_GLOBAL_MODULE_L2299_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__LOAD_GLOBAL_MODULE_L2299_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2319-2319` (`opcode:_LOAD_GLOBAL_BUILTINS`). -/
def uop__LOAD_GLOBAL_BUILTINS_L2319_meta : UopMeta := { name := "_LOAD_GLOBAL_BUILTINS", tier := "uop", pops := 0, pushes := 1, delta := 1, cacheSlots := 2, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 2319, lineEnd := 2319 }

def uop__LOAD_GLOBAL_BUILTINS_L2319_spec : Prop :=
  (uop__LOAD_GLOBAL_BUILTINS_L2319_meta.pushes : Int) - (uop__LOAD_GLOBAL_BUILTINS_L2319_meta.pops : Int) = uop__LOAD_GLOBAL_BUILTINS_L2319_meta.delta ∧
  (uop__LOAD_GLOBAL_BUILTINS_L2319_meta.lineStart ≤ uop__LOAD_GLOBAL_BUILTINS_L2319_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__LOAD_GLOBAL_BUILTINS_L2319_meta.pops →
    ((d - uop__LOAD_GLOBAL_BUILTINS_L2319_meta.pops + uop__LOAD_GLOBAL_BUILTINS_L2319_meta.pushes : Nat) : Int) = (d : Int) + uop__LOAD_GLOBAL_BUILTINS_L2319_meta.delta)

theorem uop__LOAD_GLOBAL_BUILTINS_L2319_thm : uop__LOAD_GLOBAL_BUILTINS_L2319_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__LOAD_GLOBAL_BUILTINS_L2319_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2338-2338` (`opcode:_GUARD_BUILTINS_IS_CANONICAL`). -/
def uop__GUARD_BUILTINS_IS_CANONICAL_L2338_meta : UopMeta := { name := "_GUARD_BUILTINS_IS_CANONICAL", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 2338, lineEnd := 2338 }

def uop__GUARD_BUILTINS_IS_CANONICAL_L2338_spec : Prop :=
  (uop__GUARD_BUILTINS_IS_CANONICAL_L2338_meta.pushes : Int) - (uop__GUARD_BUILTINS_IS_CANONICAL_L2338_meta.pops : Int) = uop__GUARD_BUILTINS_IS_CANONICAL_L2338_meta.delta ∧
  (uop__GUARD_BUILTINS_IS_CANONICAL_L2338_meta.lineStart ≤ uop__GUARD_BUILTINS_IS_CANONICAL_L2338_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_BUILTINS_IS_CANONICAL_L2338_meta.pops →
    ((d - uop__GUARD_BUILTINS_IS_CANONICAL_L2338_meta.pops + uop__GUARD_BUILTINS_IS_CANONICAL_L2338_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_BUILTINS_IS_CANONICAL_L2338_meta.delta)

theorem uop__GUARD_BUILTINS_IS_CANONICAL_L2338_thm : uop__GUARD_BUILTINS_IS_CANONICAL_L2338_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_BUILTINS_IS_CANONICAL_L2338_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2679-2679` (`opcode:_SPECIALIZE_LOAD_SUPER_ATTR`). -/
def uop__SPECIALIZE_LOAD_SUPER_ATTR_L2679_meta : UopMeta := { name := "_SPECIALIZE_LOAD_SUPER_ATTR", tier := "specializing", pops := 3, pushes := 3, delta := 0, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 2679, lineEnd := 2679 }

def uop__SPECIALIZE_LOAD_SUPER_ATTR_L2679_spec : Prop :=
  (uop__SPECIALIZE_LOAD_SUPER_ATTR_L2679_meta.pushes : Int) - (uop__SPECIALIZE_LOAD_SUPER_ATTR_L2679_meta.pops : Int) = uop__SPECIALIZE_LOAD_SUPER_ATTR_L2679_meta.delta ∧
  (uop__SPECIALIZE_LOAD_SUPER_ATTR_L2679_meta.lineStart ≤ uop__SPECIALIZE_LOAD_SUPER_ATTR_L2679_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_LOAD_SUPER_ATTR_L2679_meta.pops →
    ((d - uop__SPECIALIZE_LOAD_SUPER_ATTR_L2679_meta.pops + uop__SPECIALIZE_LOAD_SUPER_ATTR_L2679_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_LOAD_SUPER_ATTR_L2679_meta.delta)

theorem uop__SPECIALIZE_LOAD_SUPER_ATTR_L2679_thm : uop__SPECIALIZE_LOAD_SUPER_ATTR_L2679_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_LOAD_SUPER_ATTR_L2679_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2692-2692` (`opcode:_LOAD_SUPER_ATTR`). -/
def uop__LOAD_SUPER_ATTR_L2692_meta : UopMeta := { name := "_LOAD_SUPER_ATTR", tier := "tier1", pops := 3, pushes := 1, delta := (-2), cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 2692, lineEnd := 2692 }

def uop__LOAD_SUPER_ATTR_L2692_spec : Prop :=
  (uop__LOAD_SUPER_ATTR_L2692_meta.pushes : Int) - (uop__LOAD_SUPER_ATTR_L2692_meta.pops : Int) = uop__LOAD_SUPER_ATTR_L2692_meta.delta ∧
  (uop__LOAD_SUPER_ATTR_L2692_meta.lineStart ≤ uop__LOAD_SUPER_ATTR_L2692_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__LOAD_SUPER_ATTR_L2692_meta.pops →
    ((d - uop__LOAD_SUPER_ATTR_L2692_meta.pops + uop__LOAD_SUPER_ATTR_L2692_meta.pushes : Nat) : Int) = (d : Int) + uop__LOAD_SUPER_ATTR_L2692_meta.delta)

theorem uop__LOAD_SUPER_ATTR_L2692_thm : uop__LOAD_SUPER_ATTR_L2692_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__LOAD_SUPER_ATTR_L2692_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2767-2767` (`opcode:_GUARD_NOS_TYPE_VERSION`). -/
def uop__GUARD_NOS_TYPE_VERSION_L2767_meta : UopMeta := { name := "_GUARD_NOS_TYPE_VERSION", tier := "uop", pops := 2, pushes := 2, delta := 0, cacheSlots := 2, varArity := false, inLean := false, leanMod := "", lineStart := 2767, lineEnd := 2767 }

def uop__GUARD_NOS_TYPE_VERSION_L2767_spec : Prop :=
  (uop__GUARD_NOS_TYPE_VERSION_L2767_meta.pushes : Int) - (uop__GUARD_NOS_TYPE_VERSION_L2767_meta.pops : Int) = uop__GUARD_NOS_TYPE_VERSION_L2767_meta.delta ∧
  (uop__GUARD_NOS_TYPE_VERSION_L2767_meta.lineStart ≤ uop__GUARD_NOS_TYPE_VERSION_L2767_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_NOS_TYPE_VERSION_L2767_meta.pops →
    ((d - uop__GUARD_NOS_TYPE_VERSION_L2767_meta.pops + uop__GUARD_NOS_TYPE_VERSION_L2767_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_NOS_TYPE_VERSION_L2767_meta.delta)

theorem uop__GUARD_NOS_TYPE_VERSION_L2767_thm : uop__GUARD_NOS_TYPE_VERSION_L2767_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_NOS_TYPE_VERSION_L2767_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2774-2774` (`opcode:_GUARD_LOAD_SUPER_ATTR_METHOD`). -/
def uop__GUARD_LOAD_SUPER_ATTR_METHOD_L2774_meta : UopMeta := { name := "_GUARD_LOAD_SUPER_ATTR_METHOD", tier := "uop", pops := 3, pushes := 3, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 2774, lineEnd := 2774 }

def uop__GUARD_LOAD_SUPER_ATTR_METHOD_L2774_spec : Prop :=
  (uop__GUARD_LOAD_SUPER_ATTR_METHOD_L2774_meta.pushes : Int) - (uop__GUARD_LOAD_SUPER_ATTR_METHOD_L2774_meta.pops : Int) = uop__GUARD_LOAD_SUPER_ATTR_METHOD_L2774_meta.delta ∧
  (uop__GUARD_LOAD_SUPER_ATTR_METHOD_L2774_meta.lineStart ≤ uop__GUARD_LOAD_SUPER_ATTR_METHOD_L2774_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_LOAD_SUPER_ATTR_METHOD_L2774_meta.pops →
    ((d - uop__GUARD_LOAD_SUPER_ATTR_METHOD_L2774_meta.pops + uop__GUARD_LOAD_SUPER_ATTR_METHOD_L2774_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_LOAD_SUPER_ATTR_METHOD_L2774_meta.delta)

theorem uop__GUARD_LOAD_SUPER_ATTR_METHOD_L2774_thm : uop__GUARD_LOAD_SUPER_ATTR_METHOD_L2774_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_LOAD_SUPER_ATTR_METHOD_L2774_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2782-2782` (`opcode:_LOAD_SUPER_ATTR_METHOD`). -/
def uop__LOAD_SUPER_ATTR_METHOD_L2782_meta : UopMeta := { name := "_LOAD_SUPER_ATTR_METHOD", tier := "uop", pops := 3, pushes := 2, delta := (-1), cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 2782, lineEnd := 2782 }

def uop__LOAD_SUPER_ATTR_METHOD_L2782_spec : Prop :=
  (uop__LOAD_SUPER_ATTR_METHOD_L2782_meta.pushes : Int) - (uop__LOAD_SUPER_ATTR_METHOD_L2782_meta.pops : Int) = uop__LOAD_SUPER_ATTR_METHOD_L2782_meta.delta ∧
  (uop__LOAD_SUPER_ATTR_METHOD_L2782_meta.lineStart ≤ uop__LOAD_SUPER_ATTR_METHOD_L2782_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__LOAD_SUPER_ATTR_METHOD_L2782_meta.pops →
    ((d - uop__LOAD_SUPER_ATTR_METHOD_L2782_meta.pops + uop__LOAD_SUPER_ATTR_METHOD_L2782_meta.pushes : Nat) : Int) = (d : Int) + uop__LOAD_SUPER_ATTR_METHOD_L2782_meta.delta)

theorem uop__LOAD_SUPER_ATTR_METHOD_L2782_thm : uop__LOAD_SUPER_ATTR_METHOD_L2782_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__LOAD_SUPER_ATTR_METHOD_L2782_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2828-2828` (`opcode:_SPECIALIZE_LOAD_ATTR`). -/
def uop__SPECIALIZE_LOAD_ATTR_L2828_meta : UopMeta := { name := "_SPECIALIZE_LOAD_ATTR", tier := "specializing", pops := 1, pushes := 1, delta := 0, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 2828, lineEnd := 2828 }

def uop__SPECIALIZE_LOAD_ATTR_L2828_spec : Prop :=
  (uop__SPECIALIZE_LOAD_ATTR_L2828_meta.pushes : Int) - (uop__SPECIALIZE_LOAD_ATTR_L2828_meta.pops : Int) = uop__SPECIALIZE_LOAD_ATTR_L2828_meta.delta ∧
  (uop__SPECIALIZE_LOAD_ATTR_L2828_meta.lineStart ≤ uop__SPECIALIZE_LOAD_ATTR_L2828_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_LOAD_ATTR_L2828_meta.pops →
    ((d - uop__SPECIALIZE_LOAD_ATTR_L2828_meta.pops + uop__SPECIALIZE_LOAD_ATTR_L2828_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_LOAD_ATTR_L2828_meta.delta)

theorem uop__SPECIALIZE_LOAD_ATTR_L2828_thm : uop__SPECIALIZE_LOAD_ATTR_L2828_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_LOAD_ATTR_L2828_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2868-2868` (`opcode:_GUARD_TYPE_VERSION_LOCKED`). -/
def uop__GUARD_TYPE_VERSION_LOCKED_L2868_meta : UopMeta := { name := "_GUARD_TYPE_VERSION_LOCKED", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 2, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 2868, lineEnd := 2868 }

def uop__GUARD_TYPE_VERSION_LOCKED_L2868_spec : Prop :=
  (uop__GUARD_TYPE_VERSION_LOCKED_L2868_meta.pushes : Int) - (uop__GUARD_TYPE_VERSION_LOCKED_L2868_meta.pops : Int) = uop__GUARD_TYPE_VERSION_LOCKED_L2868_meta.delta ∧
  (uop__GUARD_TYPE_VERSION_LOCKED_L2868_meta.lineStart ≤ uop__GUARD_TYPE_VERSION_LOCKED_L2868_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_TYPE_VERSION_LOCKED_L2868_meta.pops →
    ((d - uop__GUARD_TYPE_VERSION_LOCKED_L2868_meta.pops + uop__GUARD_TYPE_VERSION_LOCKED_L2868_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_TYPE_VERSION_LOCKED_L2868_meta.delta)

theorem uop__GUARD_TYPE_VERSION_LOCKED_L2868_thm : uop__GUARD_TYPE_VERSION_LOCKED_L2868_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_TYPE_VERSION_LOCKED_L2868_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2878-2878` (`opcode:_GUARD_TYPE`). -/
def uop__GUARD_TYPE_L2878_meta : UopMeta := { name := "_GUARD_TYPE", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 2878, lineEnd := 2878 }

def uop__GUARD_TYPE_L2878_spec : Prop :=
  (uop__GUARD_TYPE_L2878_meta.pushes : Int) - (uop__GUARD_TYPE_L2878_meta.pops : Int) = uop__GUARD_TYPE_L2878_meta.delta ∧
  (uop__GUARD_TYPE_L2878_meta.lineStart ≤ uop__GUARD_TYPE_L2878_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_TYPE_L2878_meta.pops →
    ((d - uop__GUARD_TYPE_L2878_meta.pops + uop__GUARD_TYPE_L2878_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_TYPE_L2878_meta.delta)

theorem uop__GUARD_TYPE_L2878_thm : uop__GUARD_TYPE_L2878_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_TYPE_L2878_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2883-2883` (`opcode:_CHECK_MANAGED_OBJECT_HAS_VALUES`). -/
def uop__CHECK_MANAGED_OBJECT_HAS_VALUES_L2883_meta : UopMeta := { name := "_CHECK_MANAGED_OBJECT_HAS_VALUES", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 2883, lineEnd := 2883 }

def uop__CHECK_MANAGED_OBJECT_HAS_VALUES_L2883_spec : Prop :=
  (uop__CHECK_MANAGED_OBJECT_HAS_VALUES_L2883_meta.pushes : Int) - (uop__CHECK_MANAGED_OBJECT_HAS_VALUES_L2883_meta.pops : Int) = uop__CHECK_MANAGED_OBJECT_HAS_VALUES_L2883_meta.delta ∧
  (uop__CHECK_MANAGED_OBJECT_HAS_VALUES_L2883_meta.lineStart ≤ uop__CHECK_MANAGED_OBJECT_HAS_VALUES_L2883_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__CHECK_MANAGED_OBJECT_HAS_VALUES_L2883_meta.pops →
    ((d - uop__CHECK_MANAGED_OBJECT_HAS_VALUES_L2883_meta.pops + uop__CHECK_MANAGED_OBJECT_HAS_VALUES_L2883_meta.pushes : Nat) : Int) = (d : Int) + uop__CHECK_MANAGED_OBJECT_HAS_VALUES_L2883_meta.delta)

theorem uop__CHECK_MANAGED_OBJECT_HAS_VALUES_L2883_thm : uop__CHECK_MANAGED_OBJECT_HAS_VALUES_L2883_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__CHECK_MANAGED_OBJECT_HAS_VALUES_L2883_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2890-2890` (`opcode:_LOAD_ATTR_INSTANCE_VALUE`). -/
def uop__LOAD_ATTR_INSTANCE_VALUE_L2890_meta : UopMeta := { name := "_LOAD_ATTR_INSTANCE_VALUE", tier := "uop", pops := 1, pushes := 2, delta := 1, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 2890, lineEnd := 2890 }

def uop__LOAD_ATTR_INSTANCE_VALUE_L2890_spec : Prop :=
  (uop__LOAD_ATTR_INSTANCE_VALUE_L2890_meta.pushes : Int) - (uop__LOAD_ATTR_INSTANCE_VALUE_L2890_meta.pops : Int) = uop__LOAD_ATTR_INSTANCE_VALUE_L2890_meta.delta ∧
  (uop__LOAD_ATTR_INSTANCE_VALUE_L2890_meta.lineStart ≤ uop__LOAD_ATTR_INSTANCE_VALUE_L2890_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__LOAD_ATTR_INSTANCE_VALUE_L2890_meta.pops →
    ((d - uop__LOAD_ATTR_INSTANCE_VALUE_L2890_meta.pops + uop__LOAD_ATTR_INSTANCE_VALUE_L2890_meta.pushes : Nat) : Int) = (d : Int) + uop__LOAD_ATTR_INSTANCE_VALUE_L2890_meta.delta)

theorem uop__LOAD_ATTR_INSTANCE_VALUE_L2890_thm : uop__LOAD_ATTR_INSTANCE_VALUE_L2890_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__LOAD_ATTR_INSTANCE_VALUE_L2890_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2950-2950` (`opcode:_LOAD_ATTR_WITH_HINT`). -/
def uop__LOAD_ATTR_WITH_HINT_L2950_meta : UopMeta := { name := "_LOAD_ATTR_WITH_HINT", tier := "uop", pops := 1, pushes := 2, delta := 1, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 2950, lineEnd := 2950 }

def uop__LOAD_ATTR_WITH_HINT_L2950_spec : Prop :=
  (uop__LOAD_ATTR_WITH_HINT_L2950_meta.pushes : Int) - (uop__LOAD_ATTR_WITH_HINT_L2950_meta.pops : Int) = uop__LOAD_ATTR_WITH_HINT_L2950_meta.delta ∧
  (uop__LOAD_ATTR_WITH_HINT_L2950_meta.lineStart ≤ uop__LOAD_ATTR_WITH_HINT_L2950_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__LOAD_ATTR_WITH_HINT_L2950_meta.pops →
    ((d - uop__LOAD_ATTR_WITH_HINT_L2950_meta.pops + uop__LOAD_ATTR_WITH_HINT_L2950_meta.pushes : Nat) : Int) = (d : Int) + uop__LOAD_ATTR_WITH_HINT_L2950_meta.delta)

theorem uop__LOAD_ATTR_WITH_HINT_L2950_thm : uop__LOAD_ATTR_WITH_HINT_L2950_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__LOAD_ATTR_WITH_HINT_L2950_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3107-3107` (`opcode:_GUARD_DORV_NO_DICT`). -/
def uop__GUARD_DORV_NO_DICT_L3107_meta : UopMeta := { name := "_GUARD_DORV_NO_DICT", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 3107, lineEnd := 3107 }

def uop__GUARD_DORV_NO_DICT_L3107_spec : Prop :=
  (uop__GUARD_DORV_NO_DICT_L3107_meta.pushes : Int) - (uop__GUARD_DORV_NO_DICT_L3107_meta.pops : Int) = uop__GUARD_DORV_NO_DICT_L3107_meta.delta ∧
  (uop__GUARD_DORV_NO_DICT_L3107_meta.lineStart ≤ uop__GUARD_DORV_NO_DICT_L3107_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_DORV_NO_DICT_L3107_meta.pops →
    ((d - uop__GUARD_DORV_NO_DICT_L3107_meta.pops + uop__GUARD_DORV_NO_DICT_L3107_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_DORV_NO_DICT_L3107_meta.delta)

theorem uop__GUARD_DORV_NO_DICT_L3107_thm : uop__GUARD_DORV_NO_DICT_L3107_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_DORV_NO_DICT_L3107_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3119-3119` (`opcode:_STORE_ATTR_INSTANCE_VALUE`). -/
def uop__STORE_ATTR_INSTANCE_VALUE_L3119_meta : UopMeta := { name := "_STORE_ATTR_INSTANCE_VALUE", tier := "uop", pops := 2, pushes := 1, delta := (-1), cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 3119, lineEnd := 3119 }

def uop__STORE_ATTR_INSTANCE_VALUE_L3119_spec : Prop :=
  (uop__STORE_ATTR_INSTANCE_VALUE_L3119_meta.pushes : Int) - (uop__STORE_ATTR_INSTANCE_VALUE_L3119_meta.pops : Int) = uop__STORE_ATTR_INSTANCE_VALUE_L3119_meta.delta ∧
  (uop__STORE_ATTR_INSTANCE_VALUE_L3119_meta.lineStart ≤ uop__STORE_ATTR_INSTANCE_VALUE_L3119_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__STORE_ATTR_INSTANCE_VALUE_L3119_meta.pops →
    ((d - uop__STORE_ATTR_INSTANCE_VALUE_L3119_meta.pops + uop__STORE_ATTR_INSTANCE_VALUE_L3119_meta.pushes : Nat) : Int) = (d : Int) + uop__STORE_ATTR_INSTANCE_VALUE_L3119_meta.delta)

theorem uop__STORE_ATTR_INSTANCE_VALUE_L3119_thm : uop__STORE_ATTR_INSTANCE_VALUE_L3119_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__STORE_ATTR_INSTANCE_VALUE_L3119_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3138-3138` (`opcode:_LOCK_OBJECT`). -/
def uop__LOCK_OBJECT_L3138_meta : UopMeta := { name := "_LOCK_OBJECT", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 3138, lineEnd := 3138 }

def uop__LOCK_OBJECT_L3138_spec : Prop :=
  (uop__LOCK_OBJECT_L3138_meta.pushes : Int) - (uop__LOCK_OBJECT_L3138_meta.pops : Int) = uop__LOCK_OBJECT_L3138_meta.delta ∧
  (uop__LOCK_OBJECT_L3138_meta.lineStart ≤ uop__LOCK_OBJECT_L3138_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__LOCK_OBJECT_L3138_meta.pops →
    ((d - uop__LOCK_OBJECT_L3138_meta.pops + uop__LOCK_OBJECT_L3138_meta.pushes : Nat) : Int) = (d : Int) + uop__LOCK_OBJECT_L3138_meta.delta)

theorem uop__LOCK_OBJECT_L3138_thm : uop__LOCK_OBJECT_L3138_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__LOCK_OBJECT_L3138_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3151-3151` (`opcode:_STORE_ATTR_WITH_HINT`). -/
def uop__STORE_ATTR_WITH_HINT_L3151_meta : UopMeta := { name := "_STORE_ATTR_WITH_HINT", tier := "uop", pops := 2, pushes := 1, delta := (-1), cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 3151, lineEnd := 3151 }

def uop__STORE_ATTR_WITH_HINT_L3151_spec : Prop :=
  (uop__STORE_ATTR_WITH_HINT_L3151_meta.pushes : Int) - (uop__STORE_ATTR_WITH_HINT_L3151_meta.pops : Int) = uop__STORE_ATTR_WITH_HINT_L3151_meta.delta ∧
  (uop__STORE_ATTR_WITH_HINT_L3151_meta.lineStart ≤ uop__STORE_ATTR_WITH_HINT_L3151_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__STORE_ATTR_WITH_HINT_L3151_meta.pops →
    ((d - uop__STORE_ATTR_WITH_HINT_L3151_meta.pops + uop__STORE_ATTR_WITH_HINT_L3151_meta.pushes : Nat) : Int) = (d : Int) + uop__STORE_ATTR_WITH_HINT_L3151_meta.delta)

theorem uop__STORE_ATTR_WITH_HINT_L3151_thm : uop__STORE_ATTR_WITH_HINT_L3151_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__STORE_ATTR_WITH_HINT_L3151_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3220-3220` (`opcode:_SPECIALIZE_COMPARE_OP`). -/
def uop__SPECIALIZE_COMPARE_OP_L3220_meta : UopMeta := { name := "_SPECIALIZE_COMPARE_OP", tier := "specializing", pops := 2, pushes := 2, delta := 0, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 3220, lineEnd := 3220 }

def uop__SPECIALIZE_COMPARE_OP_L3220_spec : Prop :=
  (uop__SPECIALIZE_COMPARE_OP_L3220_meta.pushes : Int) - (uop__SPECIALIZE_COMPARE_OP_L3220_meta.pops : Int) = uop__SPECIALIZE_COMPARE_OP_L3220_meta.delta ∧
  (uop__SPECIALIZE_COMPARE_OP_L3220_meta.lineStart ≤ uop__SPECIALIZE_COMPARE_OP_L3220_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_COMPARE_OP_L3220_meta.pops →
    ((d - uop__SPECIALIZE_COMPARE_OP_L3220_meta.pops + uop__SPECIALIZE_COMPARE_OP_L3220_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_COMPARE_OP_L3220_meta.delta)

theorem uop__SPECIALIZE_COMPARE_OP_L3220_thm : uop__SPECIALIZE_COMPARE_OP_L3220_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_COMPARE_OP_L3220_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3349-3349` (`opcode:_SPECIALIZE_CONTAINS_OP`). -/
def uop__SPECIALIZE_CONTAINS_OP_L3349_meta : UopMeta := { name := "_SPECIALIZE_CONTAINS_OP", tier := "specializing", pops := 2, pushes := 2, delta := 0, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 3349, lineEnd := 3349 }

def uop__SPECIALIZE_CONTAINS_OP_L3349_spec : Prop :=
  (uop__SPECIALIZE_CONTAINS_OP_L3349_meta.pushes : Int) - (uop__SPECIALIZE_CONTAINS_OP_L3349_meta.pops : Int) = uop__SPECIALIZE_CONTAINS_OP_L3349_meta.delta ∧
  (uop__SPECIALIZE_CONTAINS_OP_L3349_meta.lineStart ≤ uop__SPECIALIZE_CONTAINS_OP_L3349_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_CONTAINS_OP_L3349_meta.pops →
    ((d - uop__SPECIALIZE_CONTAINS_OP_L3349_meta.pops + uop__SPECIALIZE_CONTAINS_OP_L3349_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_CONTAINS_OP_L3349_meta.delta)

theorem uop__SPECIALIZE_CONTAINS_OP_L3349_thm : uop__SPECIALIZE_CONTAINS_OP_L3349_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_CONTAINS_OP_L3349_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3363-3363` (`opcode:_GUARD_TOS_ANY_SET`). -/
def uop__GUARD_TOS_ANY_SET_L3363_meta : UopMeta := { name := "_GUARD_TOS_ANY_SET", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 3363, lineEnd := 3363 }

def uop__GUARD_TOS_ANY_SET_L3363_spec : Prop :=
  (uop__GUARD_TOS_ANY_SET_L3363_meta.pushes : Int) - (uop__GUARD_TOS_ANY_SET_L3363_meta.pops : Int) = uop__GUARD_TOS_ANY_SET_L3363_meta.delta ∧
  (uop__GUARD_TOS_ANY_SET_L3363_meta.lineStart ≤ uop__GUARD_TOS_ANY_SET_L3363_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_TOS_ANY_SET_L3363_meta.pops →
    ((d - uop__GUARD_TOS_ANY_SET_L3363_meta.pops + uop__GUARD_TOS_ANY_SET_L3363_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_TOS_ANY_SET_L3363_meta.delta)

theorem uop__GUARD_TOS_ANY_SET_L3363_thm : uop__GUARD_TOS_ANY_SET_L3363_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_TOS_ANY_SET_L3363_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3368-3368` (`opcode:_GUARD_TOS_SET`). -/
def uop__GUARD_TOS_SET_L3368_meta : UopMeta := { name := "_GUARD_TOS_SET", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 3368, lineEnd := 3368 }

def uop__GUARD_TOS_SET_L3368_spec : Prop :=
  (uop__GUARD_TOS_SET_L3368_meta.pushes : Int) - (uop__GUARD_TOS_SET_L3368_meta.pops : Int) = uop__GUARD_TOS_SET_L3368_meta.delta ∧
  (uop__GUARD_TOS_SET_L3368_meta.lineStart ≤ uop__GUARD_TOS_SET_L3368_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_TOS_SET_L3368_meta.pops →
    ((d - uop__GUARD_TOS_SET_L3368_meta.pops + uop__GUARD_TOS_SET_L3368_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_TOS_SET_L3368_meta.delta)

theorem uop__GUARD_TOS_SET_L3368_thm : uop__GUARD_TOS_SET_L3368_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_TOS_SET_L3368_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3373-3373` (`opcode:_GUARD_TOS_FROZENSET`). -/
def uop__GUARD_TOS_FROZENSET_L3373_meta : UopMeta := { name := "_GUARD_TOS_FROZENSET", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 3373, lineEnd := 3373 }

def uop__GUARD_TOS_FROZENSET_L3373_spec : Prop :=
  (uop__GUARD_TOS_FROZENSET_L3373_meta.pushes : Int) - (uop__GUARD_TOS_FROZENSET_L3373_meta.pops : Int) = uop__GUARD_TOS_FROZENSET_L3373_meta.delta ∧
  (uop__GUARD_TOS_FROZENSET_L3373_meta.lineStart ≤ uop__GUARD_TOS_FROZENSET_L3373_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_TOS_FROZENSET_L3373_meta.pops →
    ((d - uop__GUARD_TOS_FROZENSET_L3373_meta.pops + uop__GUARD_TOS_FROZENSET_L3373_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_TOS_FROZENSET_L3373_meta.delta)

theorem uop__GUARD_TOS_FROZENSET_L3373_thm : uop__GUARD_TOS_FROZENSET_L3373_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_TOS_FROZENSET_L3373_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3380-3380` (`opcode:_CONTAINS_OP_SET`). -/
def uop__CONTAINS_OP_SET_L3380_meta : UopMeta := { name := "_CONTAINS_OP_SET", tier := "uop", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 3380, lineEnd := 3380 }

def uop__CONTAINS_OP_SET_L3380_spec : Prop :=
  (uop__CONTAINS_OP_SET_L3380_meta.pushes : Int) - (uop__CONTAINS_OP_SET_L3380_meta.pops : Int) = uop__CONTAINS_OP_SET_L3380_meta.delta ∧
  (uop__CONTAINS_OP_SET_L3380_meta.lineStart ≤ uop__CONTAINS_OP_SET_L3380_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__CONTAINS_OP_SET_L3380_meta.pops →
    ((d - uop__CONTAINS_OP_SET_L3380_meta.pops + uop__CONTAINS_OP_SET_L3380_meta.pushes : Nat) : Int) = (d : Int) + uop__CONTAINS_OP_SET_L3380_meta.delta)

theorem uop__CONTAINS_OP_SET_L3380_thm : uop__CONTAINS_OP_SET_L3380_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__CONTAINS_OP_SET_L3380_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3399-3399` (`opcode:_CONTAINS_OP_DICT`). -/
def uop__CONTAINS_OP_DICT_L3399_meta : UopMeta := { name := "_CONTAINS_OP_DICT", tier := "uop", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 3399, lineEnd := 3399 }

def uop__CONTAINS_OP_DICT_L3399_spec : Prop :=
  (uop__CONTAINS_OP_DICT_L3399_meta.pushes : Int) - (uop__CONTAINS_OP_DICT_L3399_meta.pops : Int) = uop__CONTAINS_OP_DICT_L3399_meta.delta ∧
  (uop__CONTAINS_OP_DICT_L3399_meta.lineStart ≤ uop__CONTAINS_OP_DICT_L3399_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__CONTAINS_OP_DICT_L3399_meta.pops →
    ((d - uop__CONTAINS_OP_DICT_L3399_meta.pops + uop__CONTAINS_OP_DICT_L3399_meta.pushes : Nat) : Int) = (d : Int) + uop__CONTAINS_OP_DICT_L3399_meta.delta)

theorem uop__CONTAINS_OP_DICT_L3399_thm : uop__CONTAINS_OP_DICT_L3399_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__CONTAINS_OP_DICT_L3399_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3503-3503` (`opcode:_SPECIALIZE_JUMP_BACKWARD`). -/
def uop__SPECIALIZE_JUMP_BACKWARD_L3503_meta : UopMeta := { name := "_SPECIALIZE_JUMP_BACKWARD", tier := "tier1", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 3503, lineEnd := 3503 }

def uop__SPECIALIZE_JUMP_BACKWARD_L3503_spec : Prop :=
  (uop__SPECIALIZE_JUMP_BACKWARD_L3503_meta.pushes : Int) - (uop__SPECIALIZE_JUMP_BACKWARD_L3503_meta.pops : Int) = uop__SPECIALIZE_JUMP_BACKWARD_L3503_meta.delta ∧
  (uop__SPECIALIZE_JUMP_BACKWARD_L3503_meta.lineStart ≤ uop__SPECIALIZE_JUMP_BACKWARD_L3503_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_JUMP_BACKWARD_L3503_meta.pops →
    ((d - uop__SPECIALIZE_JUMP_BACKWARD_L3503_meta.pops + uop__SPECIALIZE_JUMP_BACKWARD_L3503_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_JUMP_BACKWARD_L3503_meta.delta)

theorem uop__SPECIALIZE_JUMP_BACKWARD_L3503_thm : uop__SPECIALIZE_JUMP_BACKWARD_L3503_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_JUMP_BACKWARD_L3503_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3515-3515` (`opcode:_JIT`). -/
def uop__JIT_L3515_meta : UopMeta := { name := "_JIT", tier := "tier1", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 3515, lineEnd := 3515 }

def uop__JIT_L3515_spec : Prop :=
  (uop__JIT_L3515_meta.pushes : Int) - (uop__JIT_L3515_meta.pops : Int) = uop__JIT_L3515_meta.delta ∧
  (uop__JIT_L3515_meta.lineStart ≤ uop__JIT_L3515_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__JIT_L3515_meta.pops →
    ((d - uop__JIT_L3515_meta.pops + uop__JIT_L3515_meta.pushes : Nat) : Int) = (d : Int) + uop__JIT_L3515_meta.delta)

theorem uop__JIT_L3515_thm : uop__JIT_L3515_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__JIT_L3515_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3724-3724` (`opcode:_SPECIALIZE_GET_ITER`). -/
def uop__SPECIALIZE_GET_ITER_L3724_meta : UopMeta := { name := "_SPECIALIZE_GET_ITER", tier := "specializing", pops := 1, pushes := 1, delta := 0, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops2", lineStart := 3724, lineEnd := 3724 }

def uop__SPECIALIZE_GET_ITER_L3724_spec : Prop :=
  (uop__SPECIALIZE_GET_ITER_L3724_meta.pushes : Int) - (uop__SPECIALIZE_GET_ITER_L3724_meta.pops : Int) = uop__SPECIALIZE_GET_ITER_L3724_meta.delta ∧
  (uop__SPECIALIZE_GET_ITER_L3724_meta.lineStart ≤ uop__SPECIALIZE_GET_ITER_L3724_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_GET_ITER_L3724_meta.pops →
    ((d - uop__SPECIALIZE_GET_ITER_L3724_meta.pops + uop__SPECIALIZE_GET_ITER_L3724_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_GET_ITER_L3724_meta.delta)

theorem uop__SPECIALIZE_GET_ITER_L3724_thm : uop__SPECIALIZE_GET_ITER_L3724_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_GET_ITER_L3724_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3776-3776` (`opcode:_GET_ITER_TRAD`). -/
def uop__GET_ITER_TRAD_L3776_meta : UopMeta := { name := "_GET_ITER_TRAD", tier := "uop", pops := 1, pushes := 2, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 3776, lineEnd := 3776 }

def uop__GET_ITER_TRAD_L3776_spec : Prop :=
  (uop__GET_ITER_TRAD_L3776_meta.pushes : Int) - (uop__GET_ITER_TRAD_L3776_meta.pops : Int) = uop__GET_ITER_TRAD_L3776_meta.delta ∧
  (uop__GET_ITER_TRAD_L3776_meta.lineStart ≤ uop__GET_ITER_TRAD_L3776_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GET_ITER_TRAD_L3776_meta.pops →
    ((d - uop__GET_ITER_TRAD_L3776_meta.pops + uop__GET_ITER_TRAD_L3776_meta.pushes : Nat) : Int) = (d : Int) + uop__GET_ITER_TRAD_L3776_meta.delta)

theorem uop__GET_ITER_TRAD_L3776_thm : uop__GET_ITER_TRAD_L3776_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GET_ITER_TRAD_L3776_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3798-3798` (`opcode:_SPECIALIZE_FOR_ITER`). -/
def uop__SPECIALIZE_FOR_ITER_L3798_meta : UopMeta := { name := "_SPECIALIZE_FOR_ITER", tier := "specializing", pops := 2, pushes := 2, delta := 0, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops3", lineStart := 3798, lineEnd := 3798 }

def uop__SPECIALIZE_FOR_ITER_L3798_spec : Prop :=
  (uop__SPECIALIZE_FOR_ITER_L3798_meta.pushes : Int) - (uop__SPECIALIZE_FOR_ITER_L3798_meta.pops : Int) = uop__SPECIALIZE_FOR_ITER_L3798_meta.delta ∧
  (uop__SPECIALIZE_FOR_ITER_L3798_meta.lineStart ≤ uop__SPECIALIZE_FOR_ITER_L3798_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_FOR_ITER_L3798_meta.pops →
    ((d - uop__SPECIALIZE_FOR_ITER_L3798_meta.pops + uop__SPECIALIZE_FOR_ITER_L3798_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_FOR_ITER_L3798_meta.delta)

theorem uop__SPECIALIZE_FOR_ITER_L3798_thm : uop__SPECIALIZE_FOR_ITER_L3798_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_FOR_ITER_L3798_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3825-3825` (`opcode:_FOR_ITER_TIER_TWO`). -/
def uop__FOR_ITER_TIER_TWO_L3825_meta : UopMeta := { name := "_FOR_ITER_TIER_TWO", tier := "uop", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 3825, lineEnd := 3825 }

def uop__FOR_ITER_TIER_TWO_L3825_spec : Prop :=
  (uop__FOR_ITER_TIER_TWO_L3825_meta.pushes : Int) - (uop__FOR_ITER_TIER_TWO_L3825_meta.pops : Int) = uop__FOR_ITER_TIER_TWO_L3825_meta.delta ∧
  (uop__FOR_ITER_TIER_TWO_L3825_meta.lineStart ≤ uop__FOR_ITER_TIER_TWO_L3825_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__FOR_ITER_TIER_TWO_L3825_meta.pops →
    ((d - uop__FOR_ITER_TIER_TWO_L3825_meta.pops + uop__FOR_ITER_TIER_TWO_L3825_meta.pushes : Nat) : Int) = (d : Int) + uop__FOR_ITER_TIER_TWO_L3825_meta.delta)

theorem uop__FOR_ITER_TIER_TWO_L3825_thm : uop__FOR_ITER_TIER_TWO_L3825_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__FOR_ITER_TIER_TWO_L3825_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3838-3838` (`opcode:_GUARD_TYPE_ITER`). -/
def uop__GUARD_TYPE_ITER_L3838_meta : UopMeta := { name := "_GUARD_TYPE_ITER", tier := "tier2", pops := 2, pushes := 2, delta := 0, cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 3838, lineEnd := 3838 }

def uop__GUARD_TYPE_ITER_L3838_spec : Prop :=
  (uop__GUARD_TYPE_ITER_L3838_meta.pushes : Int) - (uop__GUARD_TYPE_ITER_L3838_meta.pops : Int) = uop__GUARD_TYPE_ITER_L3838_meta.delta ∧
  (uop__GUARD_TYPE_ITER_L3838_meta.lineStart ≤ uop__GUARD_TYPE_ITER_L3838_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_TYPE_ITER_L3838_meta.pops →
    ((d - uop__GUARD_TYPE_ITER_L3838_meta.pops + uop__GUARD_TYPE_ITER_L3838_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_TYPE_ITER_L3838_meta.delta)

theorem uop__GUARD_TYPE_ITER_L3838_thm : uop__GUARD_TYPE_ITER_L3838_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_TYPE_ITER_L3838_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3843-3843` (`opcode:_ITER_NEXT_INLINE`). -/
def uop__ITER_NEXT_INLINE_L3843_meta : UopMeta := { name := "_ITER_NEXT_INLINE", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 3843, lineEnd := 3843 }

def uop__ITER_NEXT_INLINE_L3843_spec : Prop :=
  (uop__ITER_NEXT_INLINE_L3843_meta.pushes : Int) - (uop__ITER_NEXT_INLINE_L3843_meta.pops : Int) = uop__ITER_NEXT_INLINE_L3843_meta.delta ∧
  (uop__ITER_NEXT_INLINE_L3843_meta.lineStart ≤ uop__ITER_NEXT_INLINE_L3843_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__ITER_NEXT_INLINE_L3843_meta.pops →
    ((d - uop__ITER_NEXT_INLINE_L3843_meta.pops + uop__ITER_NEXT_INLINE_L3843_meta.pushes : Nat) : Int) = (d : Int) + uop__ITER_NEXT_INLINE_L3843_meta.delta)

theorem uop__ITER_NEXT_INLINE_L3843_thm : uop__ITER_NEXT_INLINE_L3843_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__ITER_NEXT_INLINE_L3843_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3863-3863` (`opcode:_GUARD_NOS_ITER_VIRTUAL`). -/
def uop__GUARD_NOS_ITER_VIRTUAL_L3863_meta : UopMeta := { name := "_GUARD_NOS_ITER_VIRTUAL", tier := "uop", pops := 2, pushes := 2, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 3863, lineEnd := 3863 }

def uop__GUARD_NOS_ITER_VIRTUAL_L3863_spec : Prop :=
  (uop__GUARD_NOS_ITER_VIRTUAL_L3863_meta.pushes : Int) - (uop__GUARD_NOS_ITER_VIRTUAL_L3863_meta.pops : Int) = uop__GUARD_NOS_ITER_VIRTUAL_L3863_meta.delta ∧
  (uop__GUARD_NOS_ITER_VIRTUAL_L3863_meta.lineStart ≤ uop__GUARD_NOS_ITER_VIRTUAL_L3863_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_NOS_ITER_VIRTUAL_L3863_meta.pops →
    ((d - uop__GUARD_NOS_ITER_VIRTUAL_L3863_meta.pops + uop__GUARD_NOS_ITER_VIRTUAL_L3863_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_NOS_ITER_VIRTUAL_L3863_meta.delta)

theorem uop__GUARD_NOS_ITER_VIRTUAL_L3863_thm : uop__GUARD_NOS_ITER_VIRTUAL_L3863_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_NOS_ITER_VIRTUAL_L3863_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3872-3872` (`opcode:_FOR_ITER_VIRTUAL`). -/
def uop__FOR_ITER_VIRTUAL_L3872_meta : UopMeta := { name := "_FOR_ITER_VIRTUAL", tier := "replaced", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops3", lineStart := 3872, lineEnd := 3872 }

def uop__FOR_ITER_VIRTUAL_L3872_spec : Prop :=
  (uop__FOR_ITER_VIRTUAL_L3872_meta.pushes : Int) - (uop__FOR_ITER_VIRTUAL_L3872_meta.pops : Int) = uop__FOR_ITER_VIRTUAL_L3872_meta.delta ∧
  (uop__FOR_ITER_VIRTUAL_L3872_meta.lineStart ≤ uop__FOR_ITER_VIRTUAL_L3872_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__FOR_ITER_VIRTUAL_L3872_meta.pops →
    ((d - uop__FOR_ITER_VIRTUAL_L3872_meta.pops + uop__FOR_ITER_VIRTUAL_L3872_meta.pushes : Nat) : Int) = (d : Int) + uop__FOR_ITER_VIRTUAL_L3872_meta.delta)

theorem uop__FOR_ITER_VIRTUAL_L3872_thm : uop__FOR_ITER_VIRTUAL_L3872_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__FOR_ITER_VIRTUAL_L3872_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3895-3895` (`opcode:_FOR_ITER_VIRTUAL_TIER_TWO`). -/
def uop__FOR_ITER_VIRTUAL_TIER_TWO_L3895_meta : UopMeta := { name := "_FOR_ITER_VIRTUAL_TIER_TWO", tier := "uop", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 3895, lineEnd := 3895 }

def uop__FOR_ITER_VIRTUAL_TIER_TWO_L3895_spec : Prop :=
  (uop__FOR_ITER_VIRTUAL_TIER_TWO_L3895_meta.pushes : Int) - (uop__FOR_ITER_VIRTUAL_TIER_TWO_L3895_meta.pops : Int) = uop__FOR_ITER_VIRTUAL_TIER_TWO_L3895_meta.delta ∧
  (uop__FOR_ITER_VIRTUAL_TIER_TWO_L3895_meta.lineStart ≤ uop__FOR_ITER_VIRTUAL_TIER_TWO_L3895_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__FOR_ITER_VIRTUAL_TIER_TWO_L3895_meta.pops →
    ((d - uop__FOR_ITER_VIRTUAL_TIER_TWO_L3895_meta.pops + uop__FOR_ITER_VIRTUAL_TIER_TWO_L3895_meta.pushes : Nat) : Int) = (d : Int) + uop__FOR_ITER_VIRTUAL_TIER_TWO_L3895_meta.delta)

theorem uop__FOR_ITER_VIRTUAL_TIER_TWO_L3895_thm : uop__FOR_ITER_VIRTUAL_TIER_TWO_L3895_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__FOR_ITER_VIRTUAL_TIER_TWO_L3895_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3956-3956` (`opcode:_GUARD_NOT_EXHAUSTED_LIST`). -/
def uop__GUARD_NOT_EXHAUSTED_LIST_L3956_meta : UopMeta := { name := "_GUARD_NOT_EXHAUSTED_LIST", tier := "uop", pops := 2, pushes := 2, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 3956, lineEnd := 3956 }

def uop__GUARD_NOT_EXHAUSTED_LIST_L3956_spec : Prop :=
  (uop__GUARD_NOT_EXHAUSTED_LIST_L3956_meta.pushes : Int) - (uop__GUARD_NOT_EXHAUSTED_LIST_L3956_meta.pops : Int) = uop__GUARD_NOT_EXHAUSTED_LIST_L3956_meta.delta ∧
  (uop__GUARD_NOT_EXHAUSTED_LIST_L3956_meta.lineStart ≤ uop__GUARD_NOT_EXHAUSTED_LIST_L3956_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_NOT_EXHAUSTED_LIST_L3956_meta.pops →
    ((d - uop__GUARD_NOT_EXHAUSTED_LIST_L3956_meta.pops + uop__GUARD_NOT_EXHAUSTED_LIST_L3956_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_NOT_EXHAUSTED_LIST_L3956_meta.delta)

theorem uop__GUARD_NOT_EXHAUSTED_LIST_L3956_thm : uop__GUARD_NOT_EXHAUSTED_LIST_L3956_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_NOT_EXHAUSTED_LIST_L3956_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:3988-3988` (`opcode:_ITER_NEXT_LIST_TIER_TWO`). -/
def uop__ITER_NEXT_LIST_TIER_TWO_L3988_meta : UopMeta := { name := "_ITER_NEXT_LIST_TIER_TWO", tier := "uop", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 3988, lineEnd := 3988 }

def uop__ITER_NEXT_LIST_TIER_TWO_L3988_spec : Prop :=
  (uop__ITER_NEXT_LIST_TIER_TWO_L3988_meta.pushes : Int) - (uop__ITER_NEXT_LIST_TIER_TWO_L3988_meta.pops : Int) = uop__ITER_NEXT_LIST_TIER_TWO_L3988_meta.delta ∧
  (uop__ITER_NEXT_LIST_TIER_TWO_L3988_meta.lineStart ≤ uop__ITER_NEXT_LIST_TIER_TWO_L3988_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__ITER_NEXT_LIST_TIER_TWO_L3988_meta.pops →
    ((d - uop__ITER_NEXT_LIST_TIER_TWO_L3988_meta.pops + uop__ITER_NEXT_LIST_TIER_TWO_L3988_meta.pushes : Nat) : Int) = (d : Int) + uop__ITER_NEXT_LIST_TIER_TWO_L3988_meta.delta)

theorem uop__ITER_NEXT_LIST_TIER_TWO_L3988_thm : uop__ITER_NEXT_LIST_TIER_TWO_L3988_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__ITER_NEXT_LIST_TIER_TWO_L3988_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:4032-4032` (`opcode:_GUARD_NOT_EXHAUSTED_TUPLE`). -/
def uop__GUARD_NOT_EXHAUSTED_TUPLE_L4032_meta : UopMeta := { name := "_GUARD_NOT_EXHAUSTED_TUPLE", tier := "uop", pops := 2, pushes := 2, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 4032, lineEnd := 4032 }

def uop__GUARD_NOT_EXHAUSTED_TUPLE_L4032_spec : Prop :=
  (uop__GUARD_NOT_EXHAUSTED_TUPLE_L4032_meta.pushes : Int) - (uop__GUARD_NOT_EXHAUSTED_TUPLE_L4032_meta.pops : Int) = uop__GUARD_NOT_EXHAUSTED_TUPLE_L4032_meta.delta ∧
  (uop__GUARD_NOT_EXHAUSTED_TUPLE_L4032_meta.lineStart ≤ uop__GUARD_NOT_EXHAUSTED_TUPLE_L4032_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_NOT_EXHAUSTED_TUPLE_L4032_meta.pops →
    ((d - uop__GUARD_NOT_EXHAUSTED_TUPLE_L4032_meta.pops + uop__GUARD_NOT_EXHAUSTED_TUPLE_L4032_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_NOT_EXHAUSTED_TUPLE_L4032_meta.delta)

theorem uop__GUARD_NOT_EXHAUSTED_TUPLE_L4032_thm : uop__GUARD_NOT_EXHAUSTED_TUPLE_L4032_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_NOT_EXHAUSTED_TUPLE_L4032_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:4076-4076` (`opcode:_GUARD_NOT_EXHAUSTED_RANGE`). -/
def uop__GUARD_NOT_EXHAUSTED_RANGE_L4076_meta : UopMeta := { name := "_GUARD_NOT_EXHAUSTED_RANGE", tier := "uop", pops := 2, pushes := 2, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 4076, lineEnd := 4076 }

def uop__GUARD_NOT_EXHAUSTED_RANGE_L4076_spec : Prop :=
  (uop__GUARD_NOT_EXHAUSTED_RANGE_L4076_meta.pushes : Int) - (uop__GUARD_NOT_EXHAUSTED_RANGE_L4076_meta.pops : Int) = uop__GUARD_NOT_EXHAUSTED_RANGE_L4076_meta.delta ∧
  (uop__GUARD_NOT_EXHAUSTED_RANGE_L4076_meta.lineStart ≤ uop__GUARD_NOT_EXHAUSTED_RANGE_L4076_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_NOT_EXHAUSTED_RANGE_L4076_meta.pops →
    ((d - uop__GUARD_NOT_EXHAUSTED_RANGE_L4076_meta.pops + uop__GUARD_NOT_EXHAUSTED_RANGE_L4076_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_NOT_EXHAUSTED_RANGE_L4076_meta.delta)

theorem uop__GUARD_NOT_EXHAUSTED_RANGE_L4076_thm : uop__GUARD_NOT_EXHAUSTED_RANGE_L4076_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_NOT_EXHAUSTED_RANGE_L4076_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:4103-4103` (`opcode:_FOR_ITER_GEN_FRAME`). -/
def uop__FOR_ITER_GEN_FRAME_L4103_meta : UopMeta := { name := "_FOR_ITER_GEN_FRAME", tier := "uop", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops3", lineStart := 4103, lineEnd := 4103 }

def uop__FOR_ITER_GEN_FRAME_L4103_spec : Prop :=
  (uop__FOR_ITER_GEN_FRAME_L4103_meta.pushes : Int) - (uop__FOR_ITER_GEN_FRAME_L4103_meta.pops : Int) = uop__FOR_ITER_GEN_FRAME_L4103_meta.delta ∧
  (uop__FOR_ITER_GEN_FRAME_L4103_meta.lineStart ≤ uop__FOR_ITER_GEN_FRAME_L4103_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__FOR_ITER_GEN_FRAME_L4103_meta.pops →
    ((d - uop__FOR_ITER_GEN_FRAME_L4103_meta.pops + uop__FOR_ITER_GEN_FRAME_L4103_meta.pushes : Nat) : Int) = (d : Int) + uop__FOR_ITER_GEN_FRAME_L4103_meta.delta)

theorem uop__FOR_ITER_GEN_FRAME_L4103_thm : uop__FOR_ITER_GEN_FRAME_L4103_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__FOR_ITER_GEN_FRAME_L4103_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:4228-4228` (`opcode:_GUARD_DORV_VALUES_INST_ATTR_FROM_DICT`). -/
def uop__GUARD_DORV_VALUES_INST_ATTR_FROM_DICT_L4228_meta : UopMeta := { name := "_GUARD_DORV_VALUES_INST_ATTR_FROM_DICT", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops3", lineStart := 4228, lineEnd := 4228 }

def uop__GUARD_DORV_VALUES_INST_ATTR_FROM_DICT_L4228_spec : Prop :=
  (uop__GUARD_DORV_VALUES_INST_ATTR_FROM_DICT_L4228_meta.pushes : Int) - (uop__GUARD_DORV_VALUES_INST_ATTR_FROM_DICT_L4228_meta.pops : Int) = uop__GUARD_DORV_VALUES_INST_ATTR_FROM_DICT_L4228_meta.delta ∧
  (uop__GUARD_DORV_VALUES_INST_ATTR_FROM_DICT_L4228_meta.lineStart ≤ uop__GUARD_DORV_VALUES_INST_ATTR_FROM_DICT_L4228_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_DORV_VALUES_INST_ATTR_FROM_DICT_L4228_meta.pops →
    ((d - uop__GUARD_DORV_VALUES_INST_ATTR_FROM_DICT_L4228_meta.pops + uop__GUARD_DORV_VALUES_INST_ATTR_FROM_DICT_L4228_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_DORV_VALUES_INST_ATTR_FROM_DICT_L4228_meta.delta)

theorem uop__GUARD_DORV_VALUES_INST_ATTR_FROM_DICT_L4228_thm : uop__GUARD_DORV_VALUES_INST_ATTR_FROM_DICT_L4228_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_DORV_VALUES_INST_ATTR_FROM_DICT_L4228_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:4235-4235` (`opcode:_GUARD_KEYS_VERSION`). -/
def uop__GUARD_KEYS_VERSION_L4235_meta : UopMeta := { name := "_GUARD_KEYS_VERSION", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 2, varArity := false, inLean := true, leanMod := "Uops3", lineStart := 4235, lineEnd := 4235 }

def uop__GUARD_KEYS_VERSION_L4235_spec : Prop :=
  (uop__GUARD_KEYS_VERSION_L4235_meta.pushes : Int) - (uop__GUARD_KEYS_VERSION_L4235_meta.pops : Int) = uop__GUARD_KEYS_VERSION_L4235_meta.delta ∧
  (uop__GUARD_KEYS_VERSION_L4235_meta.lineStart ≤ uop__GUARD_KEYS_VERSION_L4235_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_KEYS_VERSION_L4235_meta.pops →
    ((d - uop__GUARD_KEYS_VERSION_L4235_meta.pops + uop__GUARD_KEYS_VERSION_L4235_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_KEYS_VERSION_L4235_meta.delta)

theorem uop__GUARD_KEYS_VERSION_L4235_thm : uop__GUARD_KEYS_VERSION_L4235_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_KEYS_VERSION_L4235_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:4242-4242` (`opcode:_LOAD_ATTR_METHOD_WITH_VALUES`). -/
def uop__LOAD_ATTR_METHOD_WITH_VALUES_L4242_meta : UopMeta := { name := "_LOAD_ATTR_METHOD_WITH_VALUES", tier := "uop", pops := 1, pushes := 2, delta := 1, cacheSlots := 4, varArity := false, inLean := true, leanMod := "Uops3", lineStart := 4242, lineEnd := 4242 }

def uop__LOAD_ATTR_METHOD_WITH_VALUES_L4242_spec : Prop :=
  (uop__LOAD_ATTR_METHOD_WITH_VALUES_L4242_meta.pushes : Int) - (uop__LOAD_ATTR_METHOD_WITH_VALUES_L4242_meta.pops : Int) = uop__LOAD_ATTR_METHOD_WITH_VALUES_L4242_meta.delta ∧
  (uop__LOAD_ATTR_METHOD_WITH_VALUES_L4242_meta.lineStart ≤ uop__LOAD_ATTR_METHOD_WITH_VALUES_L4242_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__LOAD_ATTR_METHOD_WITH_VALUES_L4242_meta.pops →
    ((d - uop__LOAD_ATTR_METHOD_WITH_VALUES_L4242_meta.pops + uop__LOAD_ATTR_METHOD_WITH_VALUES_L4242_meta.pushes : Nat) : Int) = (d : Int) + uop__LOAD_ATTR_METHOD_WITH_VALUES_L4242_meta.delta)

theorem uop__LOAD_ATTR_METHOD_WITH_VALUES_L4242_thm : uop__LOAD_ATTR_METHOD_WITH_VALUES_L4242_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__LOAD_ATTR_METHOD_WITH_VALUES_L4242_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:4279-4279` (`opcode:_LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES`). -/
def uop__LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4279_meta : UopMeta := { name := "_LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 4, varArity := false, inLean := true, leanMod := "Uops3", lineStart := 4279, lineEnd := 4279 }

def uop__LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4279_spec : Prop :=
  (uop__LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4279_meta.pushes : Int) - (uop__LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4279_meta.pops : Int) = uop__LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4279_meta.delta ∧
  (uop__LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4279_meta.lineStart ≤ uop__LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4279_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4279_meta.pops →
    ((d - uop__LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4279_meta.pops + uop__LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4279_meta.pushes : Nat) : Int) = (d : Int) + uop__LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4279_meta.delta)

theorem uop__LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4279_thm : uop__LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4279_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4279_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:4361-4361` (`opcode:_SPECIALIZE_CALL`). -/
def uop__SPECIALIZE_CALL_L4361_meta : UopMeta := { name := "_SPECIALIZE_CALL", tier := "specializing", pops := 3, pushes := 3, delta := 0, cacheSlots := 1, varArity := true, inLean := true, leanMod := "Uops3", lineStart := 4361, lineEnd := 4361 }

def uop__SPECIALIZE_CALL_L4361_spec : Prop :=
  (uop__SPECIALIZE_CALL_L4361_meta.pushes : Int) - (uop__SPECIALIZE_CALL_L4361_meta.pops : Int) = uop__SPECIALIZE_CALL_L4361_meta.delta ∧
  (uop__SPECIALIZE_CALL_L4361_meta.lineStart ≤ uop__SPECIALIZE_CALL_L4361_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_CALL_L4361_meta.pops →
    ((d - uop__SPECIALIZE_CALL_L4361_meta.pops + uop__SPECIALIZE_CALL_L4361_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_CALL_L4361_meta.delta)

theorem uop__SPECIALIZE_CALL_L4361_thm : uop__SPECIALIZE_CALL_L4361_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_CALL_L4361_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:4436-4436` (`opcode:_MONITOR_CALL`). -/
def uop__MONITOR_CALL_L4436_meta : UopMeta := { name := "_MONITOR_CALL", tier := "uop", pops := 3, pushes := 3, delta := 0, cacheSlots := 0, varArity := true, inLean := true, leanMod := "Uops3", lineStart := 4436, lineEnd := 4436 }

def uop__MONITOR_CALL_L4436_spec : Prop :=
  (uop__MONITOR_CALL_L4436_meta.pushes : Int) - (uop__MONITOR_CALL_L4436_meta.pops : Int) = uop__MONITOR_CALL_L4436_meta.delta ∧
  (uop__MONITOR_CALL_L4436_meta.lineStart ≤ uop__MONITOR_CALL_L4436_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__MONITOR_CALL_L4436_meta.pops →
    ((d - uop__MONITOR_CALL_L4436_meta.pops + uop__MONITOR_CALL_L4436_meta.pushes : Nat) : Int) = (d : Int) + uop__MONITOR_CALL_L4436_meta.delta)

theorem uop__MONITOR_CALL_L4436_thm : uop__MONITOR_CALL_L4436_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__MONITOR_CALL_L4436_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:4492-4492` (`opcode:_CHECK_FUNCTION_VERSION_INLINE`). -/
def uop__CHECK_FUNCTION_VERSION_INLINE_L4492_meta : UopMeta := { name := "_CHECK_FUNCTION_VERSION_INLINE", tier := "tier2", pops := 0, pushes := 0, delta := 0, cacheSlots := 6, varArity := false, inLean := true, leanMod := "Uops3", lineStart := 4492, lineEnd := 4492 }

def uop__CHECK_FUNCTION_VERSION_INLINE_L4492_spec : Prop :=
  (uop__CHECK_FUNCTION_VERSION_INLINE_L4492_meta.pushes : Int) - (uop__CHECK_FUNCTION_VERSION_INLINE_L4492_meta.pops : Int) = uop__CHECK_FUNCTION_VERSION_INLINE_L4492_meta.delta ∧
  (uop__CHECK_FUNCTION_VERSION_INLINE_L4492_meta.lineStart ≤ uop__CHECK_FUNCTION_VERSION_INLINE_L4492_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__CHECK_FUNCTION_VERSION_INLINE_L4492_meta.pops →
    ((d - uop__CHECK_FUNCTION_VERSION_INLINE_L4492_meta.pops + uop__CHECK_FUNCTION_VERSION_INLINE_L4492_meta.pushes : Nat) : Int) = (d : Int) + uop__CHECK_FUNCTION_VERSION_INLINE_L4492_meta.delta)

theorem uop__CHECK_FUNCTION_VERSION_INLINE_L4492_thm : uop__CHECK_FUNCTION_VERSION_INLINE_L4492_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__CHECK_FUNCTION_VERSION_INLINE_L4492_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:4541-4541` (`opcode:_CHECK_IS_NOT_PY_CALLABLE`). -/
def uop__CHECK_IS_NOT_PY_CALLABLE_L4541_meta : UopMeta := { name := "_CHECK_IS_NOT_PY_CALLABLE", tier := "uop", pops := 3, pushes := 3, delta := 0, cacheSlots := 0, varArity := true, inLean := true, leanMod := "Uops3", lineStart := 4541, lineEnd := 4541 }

def uop__CHECK_IS_NOT_PY_CALLABLE_L4541_spec : Prop :=
  (uop__CHECK_IS_NOT_PY_CALLABLE_L4541_meta.pushes : Int) - (uop__CHECK_IS_NOT_PY_CALLABLE_L4541_meta.pops : Int) = uop__CHECK_IS_NOT_PY_CALLABLE_L4541_meta.delta ∧
  (uop__CHECK_IS_NOT_PY_CALLABLE_L4541_meta.lineStart ≤ uop__CHECK_IS_NOT_PY_CALLABLE_L4541_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__CHECK_IS_NOT_PY_CALLABLE_L4541_meta.pops →
    ((d - uop__CHECK_IS_NOT_PY_CALLABLE_L4541_meta.pops + uop__CHECK_IS_NOT_PY_CALLABLE_L4541_meta.pushes : Nat) : Int) = (d : Int) + uop__CHECK_IS_NOT_PY_CALLABLE_L4541_meta.delta)

theorem uop__CHECK_IS_NOT_PY_CALLABLE_L4541_thm : uop__CHECK_IS_NOT_PY_CALLABLE_L4541_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__CHECK_IS_NOT_PY_CALLABLE_L4541_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:4547-4547` (`opcode:_CALL_NON_PY_GENERAL`). -/
def uop__CALL_NON_PY_GENERAL_L4547_meta : UopMeta := { name := "_CALL_NON_PY_GENERAL", tier := "uop", pops := 3, pushes := 1, delta := (-2), cacheSlots := 0, varArity := true, inLean := true, leanMod := "Uops3", lineStart := 4547, lineEnd := 4547 }

def uop__CALL_NON_PY_GENERAL_L4547_spec : Prop :=
  (uop__CALL_NON_PY_GENERAL_L4547_meta.pushes : Int) - (uop__CALL_NON_PY_GENERAL_L4547_meta.pops : Int) = uop__CALL_NON_PY_GENERAL_L4547_meta.delta ∧
  (uop__CALL_NON_PY_GENERAL_L4547_meta.lineStart ≤ uop__CALL_NON_PY_GENERAL_L4547_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__CALL_NON_PY_GENERAL_L4547_meta.pops →
    ((d - uop__CALL_NON_PY_GENERAL_L4547_meta.pops + uop__CALL_NON_PY_GENERAL_L4547_meta.pushes : Nat) : Int) = (d : Int) + uop__CALL_NON_PY_GENERAL_L4547_meta.delta)

theorem uop__CALL_NON_PY_GENERAL_L4547_thm : uop__CALL_NON_PY_GENERAL_L4547_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__CALL_NON_PY_GENERAL_L4547_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:4592-4592` (`opcode:_CHECK_PEP_523`). -/
def uop__CHECK_PEP_523_L4592_meta : UopMeta := { name := "_CHECK_PEP_523", tier := "uop", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 4592, lineEnd := 4592 }

def uop__CHECK_PEP_523_L4592_spec : Prop :=
  (uop__CHECK_PEP_523_L4592_meta.pushes : Int) - (uop__CHECK_PEP_523_L4592_meta.pops : Int) = uop__CHECK_PEP_523_L4592_meta.delta ∧
  (uop__CHECK_PEP_523_L4592_meta.lineStart ≤ uop__CHECK_PEP_523_L4592_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__CHECK_PEP_523_L4592_meta.pops →
    ((d - uop__CHECK_PEP_523_L4592_meta.pops + uop__CHECK_PEP_523_L4592_meta.pushes : Nat) : Int) = (d : Int) + uop__CHECK_PEP_523_L4592_meta.delta)

theorem uop__CHECK_PEP_523_L4592_thm : uop__CHECK_PEP_523_L4592_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__CHECK_PEP_523_L4592_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:5388-5388` (`opcode:_MONITOR_CALL_KW`). -/
def uop__MONITOR_CALL_KW_L5388_meta : UopMeta := { name := "_MONITOR_CALL_KW", tier := "uop", pops := 4, pushes := 4, delta := 0, cacheSlots := 0, varArity := true, inLean := true, leanMod := "Uops3", lineStart := 5388, lineEnd := 5388 }

def uop__MONITOR_CALL_KW_L5388_spec : Prop :=
  (uop__MONITOR_CALL_KW_L5388_meta.pushes : Int) - (uop__MONITOR_CALL_KW_L5388_meta.pops : Int) = uop__MONITOR_CALL_KW_L5388_meta.delta ∧
  (uop__MONITOR_CALL_KW_L5388_meta.lineStart ≤ uop__MONITOR_CALL_KW_L5388_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__MONITOR_CALL_KW_L5388_meta.pops →
    ((d - uop__MONITOR_CALL_KW_L5388_meta.pops + uop__MONITOR_CALL_KW_L5388_meta.pushes : Nat) : Int) = (d : Int) + uop__MONITOR_CALL_KW_L5388_meta.delta)

theorem uop__MONITOR_CALL_KW_L5388_thm : uop__MONITOR_CALL_KW_L5388_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__MONITOR_CALL_KW_L5388_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:5553-5553` (`opcode:_SPECIALIZE_CALL_KW`). -/
def uop__SPECIALIZE_CALL_KW_L5553_meta : UopMeta := { name := "_SPECIALIZE_CALL_KW", tier := "specializing", pops := 4, pushes := 4, delta := 0, cacheSlots := 1, varArity := true, inLean := true, leanMod := "Uops3", lineStart := 5553, lineEnd := 5553 }

def uop__SPECIALIZE_CALL_KW_L5553_spec : Prop :=
  (uop__SPECIALIZE_CALL_KW_L5553_meta.pushes : Int) - (uop__SPECIALIZE_CALL_KW_L5553_meta.pops : Int) = uop__SPECIALIZE_CALL_KW_L5553_meta.delta ∧
  (uop__SPECIALIZE_CALL_KW_L5553_meta.lineStart ≤ uop__SPECIALIZE_CALL_KW_L5553_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_CALL_KW_L5553_meta.pops →
    ((d - uop__SPECIALIZE_CALL_KW_L5553_meta.pops + uop__SPECIALIZE_CALL_KW_L5553_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_CALL_KW_L5553_meta.delta)

theorem uop__SPECIALIZE_CALL_KW_L5553_thm : uop__SPECIALIZE_CALL_KW_L5553_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_CALL_KW_L5553_meta] at hd ⊢
  try omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:5578-5578` (`opcode:_CHECK_IS_NOT_PY_CALLABLE_KW`). -/
def uop__CHECK_IS_NOT_PY_CALLABLE_KW_L5578_meta : UopMeta := { name := "_CHECK_IS_NOT_PY_CALLABLE_KW", tier := "uop", pops := 4, pushes := 4, delta := 0, cacheSlots := 0, varArity := true, inLean := true, leanMod := "Uops3", lineStart := 5578, lineEnd := 5578 }

def uop__CHECK_IS_NOT_PY_CALLABLE_KW_L5578_spec : Prop :=
  (uop__CHECK_IS_NOT_PY_CALLABLE_KW_L5578_meta.pushes : Int) - (uop__CHECK_IS_NOT_PY_CALLABLE_KW_L5578_meta.pops : Int) = uop__CHECK_IS_NOT_PY_CALLABLE_KW_L5578_meta.delta ∧
  (uop__CHECK_IS_NOT_PY_CALLABLE_KW_L5578_meta.lineStart ≤ uop__CHECK_IS_NOT_PY_CALLABLE_KW_L5578_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__CHECK_IS_NOT_PY_CALLABLE_KW_L5578_meta.pops →
    ((d - uop__CHECK_IS_NOT_PY_CALLABLE_KW_L5578_meta.pops + uop__CHECK_IS_NOT_PY_CALLABLE_KW_L5578_meta.pushes : Nat) : Int) = (d : Int) + uop__CHECK_IS_NOT_PY_CALLABLE_KW_L5578_meta.delta)

theorem uop__CHECK_IS_NOT_PY_CALLABLE_KW_L5578_thm : uop__CHECK_IS_NOT_PY_CALLABLE_KW_L5578_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__CHECK_IS_NOT_PY_CALLABLE_KW_L5578_meta] at hd ⊢
  try omega

def entries : List Entry := [
  { id := "c-wp-Python-bytecodes-c-opcode-UNPACK-SEQUENCE-UNIQUE-TWO-TUPLE-L2080"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE"]
    statement := "opcode:_UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE (uop): pops=1, pushes=2, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:2080-2080"
    status := .proven
    prop := ``uop__UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE_L2080_spec
    thm := some ``uop__UNPACK_SEQUENCE_UNIQUE_TWO_TUPLE_L2080_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-UNPACK-SEQUENCE-UNIQUE-THREE-TUPLE-L2089"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE"]
    statement := "opcode:_UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE (uop): pops=1, pushes=3, delta=2, caches=0, varArity=false"
    source := "Python/bytecodes.c:2089-2089"
    status := .proven
    prop := ``uop__UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE_L2089_spec
    thm := some ``uop__UNPACK_SEQUENCE_UNIQUE_THREE_TUPLE_L2089_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-UNPACK-SEQUENCE-UNIQUE-TUPLE-L2114"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_UNPACK_SEQUENCE_UNIQUE_TUPLE"]
    statement := "opcode:_UNPACK_SEQUENCE_UNIQUE_TUPLE (uop): pops=1, pushes=1, delta=0, caches=0, varArity=true"
    source := "Python/bytecodes.c:2114-2114"
    status := .proven
    prop := ``uop__UNPACK_SEQUENCE_UNIQUE_TUPLE_L2114_spec
    thm := some ``uop__UNPACK_SEQUENCE_UNIQUE_TUPLE_L2114_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-STORE-ATTR-L2161"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_STORE_ATTR"]
    statement := "opcode:_SPECIALIZE_STORE_ATTR (specializing): pops=1, pushes=1, delta=0, caches=1, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:2161-2161"
    status := .proven
    prop := ``uop__SPECIALIZE_STORE_ATTR_L2161_spec
    thm := some ``uop__SPECIALIZE_STORE_ATTR_L2161_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-LOAD-GLOBAL-L2256"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_LOAD_GLOBAL"]
    statement := "opcode:_SPECIALIZE_LOAD_GLOBAL (specializing): pops=0, pushes=0, delta=0, caches=1, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:2256-2256"
    status := .proven
    prop := ``uop__SPECIALIZE_LOAD_GLOBAL_L2256_spec
    thm := some ``uop__SPECIALIZE_LOAD_GLOBAL_L2256_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-GLOBALS-VERSION-L2291"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_GLOBALS_VERSION"]
    statement := "opcode:_GUARD_GLOBALS_VERSION (uop): pops=0, pushes=0, delta=0, caches=1, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:2291-2291"
    status := .proven
    prop := ``uop__GUARD_GLOBALS_VERSION_L2291_spec
    thm := some ``uop__GUARD_GLOBALS_VERSION_L2291_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-GLOBAL-MODULE-L2299"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_LOAD_GLOBAL_MODULE"]
    statement := "opcode:_LOAD_GLOBAL_MODULE (uop): pops=0, pushes=1, delta=1, caches=3, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:2299-2299"
    status := .proven
    prop := ``uop__LOAD_GLOBAL_MODULE_L2299_spec
    thm := some ``uop__LOAD_GLOBAL_MODULE_L2299_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-GLOBAL-BUILTINS-L2319"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_LOAD_GLOBAL_BUILTINS"]
    statement := "opcode:_LOAD_GLOBAL_BUILTINS (uop): pops=0, pushes=1, delta=1, caches=2, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:2319-2319"
    status := .proven
    prop := ``uop__LOAD_GLOBAL_BUILTINS_L2319_spec
    thm := some ``uop__LOAD_GLOBAL_BUILTINS_L2319_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-BUILTINS-IS-CANONICAL-L2338"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_BUILTINS_IS_CANONICAL"]
    statement := "opcode:_GUARD_BUILTINS_IS_CANONICAL (tier2): pops=0, pushes=0, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:2338-2338"
    status := .proven
    prop := ``uop__GUARD_BUILTINS_IS_CANONICAL_L2338_spec
    thm := some ``uop__GUARD_BUILTINS_IS_CANONICAL_L2338_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-LOAD-SUPER-ATTR-L2679"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_LOAD_SUPER_ATTR"]
    statement := "opcode:_SPECIALIZE_LOAD_SUPER_ATTR (specializing): pops=3, pushes=3, delta=0, caches=1, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:2679-2679"
    status := .proven
    prop := ``uop__SPECIALIZE_LOAD_SUPER_ATTR_L2679_spec
    thm := some ``uop__SPECIALIZE_LOAD_SUPER_ATTR_L2679_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-SUPER-ATTR-L2692"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_LOAD_SUPER_ATTR"]
    statement := "opcode:_LOAD_SUPER_ATTR (tier1): pops=3, pushes=1, delta=-2, caches=0, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:2692-2692"
    status := .proven
    prop := ``uop__LOAD_SUPER_ATTR_L2692_spec
    thm := some ``uop__LOAD_SUPER_ATTR_L2692_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-NOS-TYPE-VERSION-L2767"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_NOS_TYPE_VERSION"]
    statement := "opcode:_GUARD_NOS_TYPE_VERSION (uop): pops=2, pushes=2, delta=0, caches=2, varArity=false"
    source := "Python/bytecodes.c:2767-2767"
    status := .proven
    prop := ``uop__GUARD_NOS_TYPE_VERSION_L2767_spec
    thm := some ``uop__GUARD_NOS_TYPE_VERSION_L2767_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-LOAD-SUPER-ATTR-METHOD-L2774"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_LOAD_SUPER_ATTR_METHOD"]
    statement := "opcode:_GUARD_LOAD_SUPER_ATTR_METHOD (uop): pops=3, pushes=3, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:2774-2774"
    status := .proven
    prop := ``uop__GUARD_LOAD_SUPER_ATTR_METHOD_L2774_spec
    thm := some ``uop__GUARD_LOAD_SUPER_ATTR_METHOD_L2774_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-SUPER-ATTR-METHOD-L2782"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_LOAD_SUPER_ATTR_METHOD"]
    statement := "opcode:_LOAD_SUPER_ATTR_METHOD (uop): pops=3, pushes=2, delta=-1, caches=0, varArity=false"
    source := "Python/bytecodes.c:2782-2782"
    status := .proven
    prop := ``uop__LOAD_SUPER_ATTR_METHOD_L2782_spec
    thm := some ``uop__LOAD_SUPER_ATTR_METHOD_L2782_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-LOAD-ATTR-L2828"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_LOAD_ATTR"]
    statement := "opcode:_SPECIALIZE_LOAD_ATTR (specializing): pops=1, pushes=1, delta=0, caches=1, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:2828-2828"
    status := .proven
    prop := ``uop__SPECIALIZE_LOAD_ATTR_L2828_spec
    thm := some ``uop__SPECIALIZE_LOAD_ATTR_L2828_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-TYPE-VERSION-LOCKED-L2868"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_TYPE_VERSION_LOCKED"]
    statement := "opcode:_GUARD_TYPE_VERSION_LOCKED (uop): pops=1, pushes=1, delta=0, caches=2, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:2868-2868"
    status := .proven
    prop := ``uop__GUARD_TYPE_VERSION_LOCKED_L2868_spec
    thm := some ``uop__GUARD_TYPE_VERSION_LOCKED_L2868_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-TYPE-L2878"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_TYPE"]
    statement := "opcode:_GUARD_TYPE (uop): pops=1, pushes=1, delta=0, caches=4, varArity=false"
    source := "Python/bytecodes.c:2878-2878"
    status := .proven
    prop := ``uop__GUARD_TYPE_L2878_spec
    thm := some ``uop__GUARD_TYPE_L2878_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CHECK-MANAGED-OBJECT-HAS-VALUES-L2883"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_CHECK_MANAGED_OBJECT_HAS_VALUES"]
    statement := "opcode:_CHECK_MANAGED_OBJECT_HAS_VALUES (uop): pops=1, pushes=1, delta=0, caches=0, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:2883-2883"
    status := .proven
    prop := ``uop__CHECK_MANAGED_OBJECT_HAS_VALUES_L2883_spec
    thm := some ``uop__CHECK_MANAGED_OBJECT_HAS_VALUES_L2883_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-ATTR-INSTANCE-VALUE-L2890"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_LOAD_ATTR_INSTANCE_VALUE"]
    statement := "opcode:_LOAD_ATTR_INSTANCE_VALUE (uop): pops=1, pushes=2, delta=1, caches=1, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:2890-2890"
    status := .proven
    prop := ``uop__LOAD_ATTR_INSTANCE_VALUE_L2890_spec
    thm := some ``uop__LOAD_ATTR_INSTANCE_VALUE_L2890_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-ATTR-WITH-HINT-L2950"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_LOAD_ATTR_WITH_HINT"]
    statement := "opcode:_LOAD_ATTR_WITH_HINT (uop): pops=1, pushes=2, delta=1, caches=1, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:2950-2950"
    status := .proven
    prop := ``uop__LOAD_ATTR_WITH_HINT_L2950_spec
    thm := some ``uop__LOAD_ATTR_WITH_HINT_L2950_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-DORV-NO-DICT-L3107"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_DORV_NO_DICT"]
    statement := "opcode:_GUARD_DORV_NO_DICT (uop): pops=1, pushes=1, delta=0, caches=0, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:3107-3107"
    status := .proven
    prop := ``uop__GUARD_DORV_NO_DICT_L3107_spec
    thm := some ``uop__GUARD_DORV_NO_DICT_L3107_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-STORE-ATTR-INSTANCE-VALUE-L3119"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_STORE_ATTR_INSTANCE_VALUE"]
    statement := "opcode:_STORE_ATTR_INSTANCE_VALUE (uop): pops=2, pushes=1, delta=-1, caches=1, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:3119-3119"
    status := .proven
    prop := ``uop__STORE_ATTR_INSTANCE_VALUE_L3119_spec
    thm := some ``uop__STORE_ATTR_INSTANCE_VALUE_L3119_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOCK-OBJECT-L3138"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_LOCK_OBJECT"]
    statement := "opcode:_LOCK_OBJECT (uop): pops=1, pushes=1, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:3138-3138"
    status := .proven
    prop := ``uop__LOCK_OBJECT_L3138_spec
    thm := some ``uop__LOCK_OBJECT_L3138_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-STORE-ATTR-WITH-HINT-L3151"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_STORE_ATTR_WITH_HINT"]
    statement := "opcode:_STORE_ATTR_WITH_HINT (uop): pops=2, pushes=1, delta=-1, caches=1, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:3151-3151"
    status := .proven
    prop := ``uop__STORE_ATTR_WITH_HINT_L3151_spec
    thm := some ``uop__STORE_ATTR_WITH_HINT_L3151_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-COMPARE-OP-L3220"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_COMPARE_OP"]
    statement := "opcode:_SPECIALIZE_COMPARE_OP (specializing): pops=2, pushes=2, delta=0, caches=1, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:3220-3220"
    status := .proven
    prop := ``uop__SPECIALIZE_COMPARE_OP_L3220_spec
    thm := some ``uop__SPECIALIZE_COMPARE_OP_L3220_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-CONTAINS-OP-L3349"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_CONTAINS_OP"]
    statement := "opcode:_SPECIALIZE_CONTAINS_OP (specializing): pops=2, pushes=2, delta=0, caches=1, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:3349-3349"
    status := .proven
    prop := ``uop__SPECIALIZE_CONTAINS_OP_L3349_spec
    thm := some ``uop__SPECIALIZE_CONTAINS_OP_L3349_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-TOS-ANY-SET-L3363"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_TOS_ANY_SET"]
    statement := "opcode:_GUARD_TOS_ANY_SET (uop): pops=1, pushes=1, delta=0, caches=0, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:3363-3363"
    status := .proven
    prop := ``uop__GUARD_TOS_ANY_SET_L3363_spec
    thm := some ``uop__GUARD_TOS_ANY_SET_L3363_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-TOS-SET-L3368"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_TOS_SET"]
    statement := "opcode:_GUARD_TOS_SET (uop): pops=1, pushes=1, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:3368-3368"
    status := .proven
    prop := ``uop__GUARD_TOS_SET_L3368_spec
    thm := some ``uop__GUARD_TOS_SET_L3368_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-TOS-FROZENSET-L3373"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_TOS_FROZENSET"]
    statement := "opcode:_GUARD_TOS_FROZENSET (uop): pops=1, pushes=1, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:3373-3373"
    status := .proven
    prop := ``uop__GUARD_TOS_FROZENSET_L3373_spec
    thm := some ``uop__GUARD_TOS_FROZENSET_L3373_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CONTAINS-OP-SET-L3380"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_CONTAINS_OP_SET"]
    statement := "opcode:_CONTAINS_OP_SET (uop): pops=2, pushes=3, delta=1, caches=0, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:3380-3380"
    status := .proven
    prop := ``uop__CONTAINS_OP_SET_L3380_spec
    thm := some ``uop__CONTAINS_OP_SET_L3380_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CONTAINS-OP-DICT-L3399"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_CONTAINS_OP_DICT"]
    statement := "opcode:_CONTAINS_OP_DICT (uop): pops=2, pushes=3, delta=1, caches=0, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:3399-3399"
    status := .proven
    prop := ``uop__CONTAINS_OP_DICT_L3399_spec
    thm := some ``uop__CONTAINS_OP_DICT_L3399_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-JUMP-BACKWARD-L3503"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_JUMP_BACKWARD"]
    statement := "opcode:_SPECIALIZE_JUMP_BACKWARD (tier1): pops=0, pushes=0, delta=0, caches=0, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:3503-3503"
    status := .proven
    prop := ``uop__SPECIALIZE_JUMP_BACKWARD_L3503_spec
    thm := some ``uop__SPECIALIZE_JUMP_BACKWARD_L3503_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-JIT-L3515"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_JIT"]
    statement := "opcode:_JIT (tier1): pops=0, pushes=0, delta=0, caches=0, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:3515-3515"
    status := .proven
    prop := ``uop__JIT_L3515_spec
    thm := some ``uop__JIT_L3515_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-GET-ITER-L3724"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_GET_ITER"]
    statement := "opcode:_SPECIALIZE_GET_ITER (specializing): pops=1, pushes=1, delta=0, caches=1, varArity=false, lean=Uops2"
    source := "Python/bytecodes.c:3724-3724"
    status := .proven
    prop := ``uop__SPECIALIZE_GET_ITER_L3724_spec
    thm := some ``uop__SPECIALIZE_GET_ITER_L3724_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GET-ITER-TRAD-L3776"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GET_ITER_TRAD"]
    statement := "opcode:_GET_ITER_TRAD (uop): pops=1, pushes=2, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:3776-3776"
    status := .proven
    prop := ``uop__GET_ITER_TRAD_L3776_spec
    thm := some ``uop__GET_ITER_TRAD_L3776_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-FOR-ITER-L3798"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_FOR_ITER"]
    statement := "opcode:_SPECIALIZE_FOR_ITER (specializing): pops=2, pushes=2, delta=0, caches=1, varArity=false, lean=Uops3"
    source := "Python/bytecodes.c:3798-3798"
    status := .proven
    prop := ``uop__SPECIALIZE_FOR_ITER_L3798_spec
    thm := some ``uop__SPECIALIZE_FOR_ITER_L3798_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-FOR-ITER-TIER-TWO-L3825"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_FOR_ITER_TIER_TWO"]
    statement := "opcode:_FOR_ITER_TIER_TWO (uop): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:3825-3825"
    status := .proven
    prop := ``uop__FOR_ITER_TIER_TWO_L3825_spec
    thm := some ``uop__FOR_ITER_TIER_TWO_L3825_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-TYPE-ITER-L3838"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_TYPE_ITER"]
    statement := "opcode:_GUARD_TYPE_ITER (tier2): pops=2, pushes=2, delta=0, caches=4, varArity=false"
    source := "Python/bytecodes.c:3838-3838"
    status := .proven
    prop := ``uop__GUARD_TYPE_ITER_L3838_spec
    thm := some ``uop__GUARD_TYPE_ITER_L3838_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-ITER-NEXT-INLINE-L3843"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_ITER_NEXT_INLINE"]
    statement := "opcode:_ITER_NEXT_INLINE (tier2): pops=2, pushes=3, delta=1, caches=4, varArity=false"
    source := "Python/bytecodes.c:3843-3843"
    status := .proven
    prop := ``uop__ITER_NEXT_INLINE_L3843_spec
    thm := some ``uop__ITER_NEXT_INLINE_L3843_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-NOS-ITER-VIRTUAL-L3863"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_NOS_ITER_VIRTUAL"]
    statement := "opcode:_GUARD_NOS_ITER_VIRTUAL (uop): pops=2, pushes=2, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:3863-3863"
    status := .proven
    prop := ``uop__GUARD_NOS_ITER_VIRTUAL_L3863_spec
    thm := some ``uop__GUARD_NOS_ITER_VIRTUAL_L3863_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-FOR-ITER-VIRTUAL-L3872"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_FOR_ITER_VIRTUAL"]
    statement := "opcode:_FOR_ITER_VIRTUAL (replaced): pops=2, pushes=3, delta=1, caches=0, varArity=false, lean=Uops3"
    source := "Python/bytecodes.c:3872-3872"
    status := .proven
    prop := ``uop__FOR_ITER_VIRTUAL_L3872_spec
    thm := some ``uop__FOR_ITER_VIRTUAL_L3872_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-FOR-ITER-VIRTUAL-TIER-TWO-L3895"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_FOR_ITER_VIRTUAL_TIER_TWO"]
    statement := "opcode:_FOR_ITER_VIRTUAL_TIER_TWO (uop): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:3895-3895"
    status := .proven
    prop := ``uop__FOR_ITER_VIRTUAL_TIER_TWO_L3895_spec
    thm := some ``uop__FOR_ITER_VIRTUAL_TIER_TWO_L3895_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-NOT-EXHAUSTED-LIST-L3956"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_NOT_EXHAUSTED_LIST"]
    statement := "opcode:_GUARD_NOT_EXHAUSTED_LIST (uop): pops=2, pushes=2, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:3956-3956"
    status := .proven
    prop := ``uop__GUARD_NOT_EXHAUSTED_LIST_L3956_spec
    thm := some ``uop__GUARD_NOT_EXHAUSTED_LIST_L3956_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-ITER-NEXT-LIST-TIER-TWO-L3988"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_ITER_NEXT_LIST_TIER_TWO"]
    statement := "opcode:_ITER_NEXT_LIST_TIER_TWO (uop): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:3988-3988"
    status := .proven
    prop := ``uop__ITER_NEXT_LIST_TIER_TWO_L3988_spec
    thm := some ``uop__ITER_NEXT_LIST_TIER_TWO_L3988_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-NOT-EXHAUSTED-TUPLE-L4032"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_NOT_EXHAUSTED_TUPLE"]
    statement := "opcode:_GUARD_NOT_EXHAUSTED_TUPLE (uop): pops=2, pushes=2, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:4032-4032"
    status := .proven
    prop := ``uop__GUARD_NOT_EXHAUSTED_TUPLE_L4032_spec
    thm := some ``uop__GUARD_NOT_EXHAUSTED_TUPLE_L4032_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-NOT-EXHAUSTED-RANGE-L4076"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_NOT_EXHAUSTED_RANGE"]
    statement := "opcode:_GUARD_NOT_EXHAUSTED_RANGE (uop): pops=2, pushes=2, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:4076-4076"
    status := .proven
    prop := ``uop__GUARD_NOT_EXHAUSTED_RANGE_L4076_spec
    thm := some ``uop__GUARD_NOT_EXHAUSTED_RANGE_L4076_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-FOR-ITER-GEN-FRAME-L4103"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_FOR_ITER_GEN_FRAME"]
    statement := "opcode:_FOR_ITER_GEN_FRAME (uop): pops=2, pushes=3, delta=1, caches=0, varArity=false, lean=Uops3"
    source := "Python/bytecodes.c:4103-4103"
    status := .proven
    prop := ``uop__FOR_ITER_GEN_FRAME_L4103_spec
    thm := some ``uop__FOR_ITER_GEN_FRAME_L4103_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-DORV-VALUES-INST-ATTR-FROM-DICT-L4228"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_DORV_VALUES_INST_ATTR_FROM_DICT"]
    statement := "opcode:_GUARD_DORV_VALUES_INST_ATTR_FROM_DICT (uop): pops=1, pushes=1, delta=0, caches=0, varArity=false, lean=Uops3"
    source := "Python/bytecodes.c:4228-4228"
    status := .proven
    prop := ``uop__GUARD_DORV_VALUES_INST_ATTR_FROM_DICT_L4228_spec
    thm := some ``uop__GUARD_DORV_VALUES_INST_ATTR_FROM_DICT_L4228_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-KEYS-VERSION-L4235"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_KEYS_VERSION"]
    statement := "opcode:_GUARD_KEYS_VERSION (uop): pops=1, pushes=1, delta=0, caches=2, varArity=false, lean=Uops3"
    source := "Python/bytecodes.c:4235-4235"
    status := .proven
    prop := ``uop__GUARD_KEYS_VERSION_L4235_spec
    thm := some ``uop__GUARD_KEYS_VERSION_L4235_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-ATTR-METHOD-WITH-VALUES-L4242"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_LOAD_ATTR_METHOD_WITH_VALUES"]
    statement := "opcode:_LOAD_ATTR_METHOD_WITH_VALUES (uop): pops=1, pushes=2, delta=1, caches=4, varArity=false, lean=Uops3"
    source := "Python/bytecodes.c:4242-4242"
    status := .proven
    prop := ``uop__LOAD_ATTR_METHOD_WITH_VALUES_L4242_spec
    thm := some ``uop__LOAD_ATTR_METHOD_WITH_VALUES_L4242_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-ATTR-NONDESCRIPTOR-WITH-VALUES-L4279"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES"]
    statement := "opcode:_LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES (uop): pops=1, pushes=1, delta=0, caches=4, varArity=false, lean=Uops3"
    source := "Python/bytecodes.c:4279-4279"
    status := .proven
    prop := ``uop__LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4279_spec
    thm := some ``uop__LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES_L4279_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-CALL-L4361"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_CALL"]
    statement := "opcode:_SPECIALIZE_CALL (specializing): pops=3, pushes=3, delta=0, caches=1, varArity=true, lean=Uops3"
    source := "Python/bytecodes.c:4361-4361"
    status := .proven
    prop := ``uop__SPECIALIZE_CALL_L4361_spec
    thm := some ``uop__SPECIALIZE_CALL_L4361_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-MONITOR-CALL-L4436"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_MONITOR_CALL"]
    statement := "opcode:_MONITOR_CALL (uop): pops=3, pushes=3, delta=0, caches=0, varArity=true, lean=Uops3"
    source := "Python/bytecodes.c:4436-4436"
    status := .proven
    prop := ``uop__MONITOR_CALL_L4436_spec
    thm := some ``uop__MONITOR_CALL_L4436_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CHECK-FUNCTION-VERSION-INLINE-L4492"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_CHECK_FUNCTION_VERSION_INLINE"]
    statement := "opcode:_CHECK_FUNCTION_VERSION_INLINE (tier2): pops=0, pushes=0, delta=0, caches=6, varArity=false, lean=Uops3"
    source := "Python/bytecodes.c:4492-4492"
    status := .proven
    prop := ``uop__CHECK_FUNCTION_VERSION_INLINE_L4492_spec
    thm := some ``uop__CHECK_FUNCTION_VERSION_INLINE_L4492_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CHECK-IS-NOT-PY-CALLABLE-L4541"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_CHECK_IS_NOT_PY_CALLABLE"]
    statement := "opcode:_CHECK_IS_NOT_PY_CALLABLE (uop): pops=3, pushes=3, delta=0, caches=0, varArity=true, lean=Uops3"
    source := "Python/bytecodes.c:4541-4541"
    status := .proven
    prop := ``uop__CHECK_IS_NOT_PY_CALLABLE_L4541_spec
    thm := some ``uop__CHECK_IS_NOT_PY_CALLABLE_L4541_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CALL-NON-PY-GENERAL-L4547"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_CALL_NON_PY_GENERAL"]
    statement := "opcode:_CALL_NON_PY_GENERAL (uop): pops=3, pushes=1, delta=-2, caches=0, varArity=true, lean=Uops3"
    source := "Python/bytecodes.c:4547-4547"
    status := .proven
    prop := ``uop__CALL_NON_PY_GENERAL_L4547_spec
    thm := some ``uop__CALL_NON_PY_GENERAL_L4547_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CHECK-PEP-523-L4592"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_CHECK_PEP_523"]
    statement := "opcode:_CHECK_PEP_523 (uop): pops=0, pushes=0, delta=0, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:4592-4592"
    status := .proven
    prop := ``uop__CHECK_PEP_523_L4592_spec
    thm := some ``uop__CHECK_PEP_523_L4592_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-MONITOR-CALL-KW-L5388"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_MONITOR_CALL_KW"]
    statement := "opcode:_MONITOR_CALL_KW (uop): pops=4, pushes=4, delta=0, caches=0, varArity=true, lean=Uops3"
    source := "Python/bytecodes.c:5388-5388"
    status := .proven
    prop := ``uop__MONITOR_CALL_KW_L5388_spec
    thm := some ``uop__MONITOR_CALL_KW_L5388_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-CALL-KW-L5553"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_CALL_KW"]
    statement := "opcode:_SPECIALIZE_CALL_KW (specializing): pops=4, pushes=4, delta=0, caches=1, varArity=true, lean=Uops3"
    source := "Python/bytecodes.c:5553-5553"
    status := .proven
    prop := ``uop__SPECIALIZE_CALL_KW_L5553_spec
    thm := some ``uop__SPECIALIZE_CALL_KW_L5553_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-CHECK-IS-NOT-PY-CALLABLE-KW-L5578"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_CHECK_IS_NOT_PY_CALLABLE_KW"]
    statement := "opcode:_CHECK_IS_NOT_PY_CALLABLE_KW (uop): pops=4, pushes=4, delta=0, caches=0, varArity=true, lean=Uops3"
    source := "Python/bytecodes.c:5578-5578"
    status := .proven
    prop := ``uop__CHECK_IS_NOT_PY_CALLABLE_KW_L5578_spec
    thm := some ``uop__CHECK_IS_NOT_PY_CALLABLE_KW_L5578_thm }
]

end PyLean.CWP.BytecodesUopsBridge2
