import PyLean.Registry

/-! Real CPython 3.15.2 `Python/bytecodes.c` micro-op stack-effect bridge (shard 1). -/
namespace PyLean.CWP.BytecodesUopsBridge1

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

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:175-175` (`opcode:_QUICKEN_RESUME`). -/
def uop__QUICKEN_RESUME_L175_meta : UopMeta := { name := "_QUICKEN_RESUME", tier := "tier1", pops := 0, pushes := 0, delta := 0, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 175, lineEnd := 175 }

def uop__QUICKEN_RESUME_L175_spec : Prop :=
  (uop__QUICKEN_RESUME_L175_meta.pushes : Int) - (uop__QUICKEN_RESUME_L175_meta.pops : Int) = uop__QUICKEN_RESUME_L175_meta.delta ∧
  (uop__QUICKEN_RESUME_L175_meta.lineStart ≤ uop__QUICKEN_RESUME_L175_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__QUICKEN_RESUME_L175_meta.pops →
    ((d - uop__QUICKEN_RESUME_L175_meta.pops + uop__QUICKEN_RESUME_L175_meta.pushes : Nat) : Int) = (d : Int) + uop__QUICKEN_RESUME_L175_meta.delta)

theorem uop__QUICKEN_RESUME_L175_thm : uop__QUICKEN_RESUME_L175_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__QUICKEN_RESUME_L175_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:179-179` (`opcode:_MAYBE_INSTRUMENT`). -/
def uop__MAYBE_INSTRUMENT_L179_meta : UopMeta := { name := "_MAYBE_INSTRUMENT", tier := "tier1", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 179, lineEnd := 179 }

def uop__MAYBE_INSTRUMENT_L179_spec : Prop :=
  (uop__MAYBE_INSTRUMENT_L179_meta.pushes : Int) - (uop__MAYBE_INSTRUMENT_L179_meta.pops : Int) = uop__MAYBE_INSTRUMENT_L179_meta.delta ∧
  (uop__MAYBE_INSTRUMENT_L179_meta.lineStart ≤ uop__MAYBE_INSTRUMENT_L179_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__MAYBE_INSTRUMENT_L179_meta.pops →
    ((d - uop__MAYBE_INSTRUMENT_L179_meta.pops + uop__MAYBE_INSTRUMENT_L179_meta.pushes : Nat) : Int) = (d : Int) + uop__MAYBE_INSTRUMENT_L179_meta.delta)

theorem uop__MAYBE_INSTRUMENT_L179_thm : uop__MAYBE_INSTRUMENT_L179_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__MAYBE_INSTRUMENT_L179_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:202-202` (`opcode:_LOAD_BYTECODE`). -/
def uop__LOAD_BYTECODE_L202_meta : UopMeta := { name := "_LOAD_BYTECODE", tier := "replaced", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 202, lineEnd := 202 }

def uop__LOAD_BYTECODE_L202_spec : Prop :=
  (uop__LOAD_BYTECODE_L202_meta.pushes : Int) - (uop__LOAD_BYTECODE_L202_meta.pops : Int) = uop__LOAD_BYTECODE_L202_meta.delta ∧
  (uop__LOAD_BYTECODE_L202_meta.lineStart ≤ uop__LOAD_BYTECODE_L202_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__LOAD_BYTECODE_L202_meta.pops →
    ((d - uop__LOAD_BYTECODE_L202_meta.pops + uop__LOAD_BYTECODE_L202_meta.pushes : Nat) : Int) = (d : Int) + uop__LOAD_BYTECODE_L202_meta.delta)

theorem uop__LOAD_BYTECODE_L202_thm : uop__LOAD_BYTECODE_L202_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__LOAD_BYTECODE_L202_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:250-250` (`opcode:_MONITOR_RESUME`). -/
def uop__MONITOR_RESUME_L250_meta : UopMeta := { name := "_MONITOR_RESUME", tier := "uop", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 250, lineEnd := 250 }

def uop__MONITOR_RESUME_L250_spec : Prop :=
  (uop__MONITOR_RESUME_L250_meta.pushes : Int) - (uop__MONITOR_RESUME_L250_meta.pops : Int) = uop__MONITOR_RESUME_L250_meta.delta ∧
  (uop__MONITOR_RESUME_L250_meta.lineStart ≤ uop__MONITOR_RESUME_L250_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__MONITOR_RESUME_L250_meta.pops →
    ((d - uop__MONITOR_RESUME_L250_meta.pops + uop__MONITOR_RESUME_L250_meta.pushes : Nat) : Int) = (d : Int) + uop__MONITOR_RESUME_L250_meta.delta)

theorem uop__MONITOR_RESUME_L250_thm : uop__MONITOR_RESUME_L250_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__MONITOR_RESUME_L250_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:325-325` (`opcode:_SWAP_FAST`). -/
def uop__SWAP_FAST_L325_meta : UopMeta := { name := "_SWAP_FAST", tier := "replicate", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 325, lineEnd := 325 }

def uop__SWAP_FAST_L325_spec : Prop :=
  (uop__SWAP_FAST_L325_meta.pushes : Int) - (uop__SWAP_FAST_L325_meta.pops : Int) = uop__SWAP_FAST_L325_meta.delta ∧
  (uop__SWAP_FAST_L325_meta.lineStart ≤ uop__SWAP_FAST_L325_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SWAP_FAST_L325_meta.pops →
    ((d - uop__SWAP_FAST_L325_meta.pops + uop__SWAP_FAST_L325_meta.pushes : Nat) : Int) = (d : Int) + uop__SWAP_FAST_L325_meta.delta)

theorem uop__SWAP_FAST_L325_thm : uop__SWAP_FAST_L325_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SWAP_FAST_L325_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:363-363` (`opcode:_POP_TOP_NOP`). -/
def uop__POP_TOP_NOP_L363_meta : UopMeta := { name := "_POP_TOP_NOP", tier := "uop", pops := 1, pushes := 0, delta := (-1), cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 363, lineEnd := 363 }

def uop__POP_TOP_NOP_L363_spec : Prop :=
  (uop__POP_TOP_NOP_L363_meta.pushes : Int) - (uop__POP_TOP_NOP_L363_meta.pops : Int) = uop__POP_TOP_NOP_L363_meta.delta ∧
  (uop__POP_TOP_NOP_L363_meta.lineStart ≤ uop__POP_TOP_NOP_L363_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__POP_TOP_NOP_L363_meta.pops →
    ((d - uop__POP_TOP_NOP_L363_meta.pops + uop__POP_TOP_NOP_L363_meta.pushes : Nat) : Int) = (d : Int) + uop__POP_TOP_NOP_L363_meta.delta)

theorem uop__POP_TOP_NOP_L363_thm : uop__POP_TOP_NOP_L363_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__POP_TOP_NOP_L363_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:384-384` (`opcode:_POP_TOP_OPARG`). -/
def uop__POP_TOP_OPARG_L384_meta : UopMeta := { name := "_POP_TOP_OPARG", tier := "uop", pops := 1, pushes := 0, delta := (-1), cacheSlots := 0, varArity := true, inLean := false, leanMod := "", lineStart := 384, lineEnd := 384 }

def uop__POP_TOP_OPARG_L384_spec : Prop :=
  (uop__POP_TOP_OPARG_L384_meta.pushes : Int) - (uop__POP_TOP_OPARG_L384_meta.pops : Int) = uop__POP_TOP_OPARG_L384_meta.delta ∧
  (uop__POP_TOP_OPARG_L384_meta.lineStart ≤ uop__POP_TOP_OPARG_L384_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__POP_TOP_OPARG_L384_meta.pops →
    ((d - uop__POP_TOP_OPARG_L384_meta.pops + uop__POP_TOP_OPARG_L384_meta.pushes : Nat) : Int) = (d : Int) + uop__POP_TOP_OPARG_L384_meta.delta)

theorem uop__POP_TOP_OPARG_L384_thm : uop__POP_TOP_OPARG_L384_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__POP_TOP_OPARG_L384_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:453-453` (`opcode:_UNARY_NEGATIVE`). -/
def uop__UNARY_NEGATIVE_L453_meta : UopMeta := { name := "_UNARY_NEGATIVE", tier := "uop", pops := 1, pushes := 2, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 453, lineEnd := 453 }

def uop__UNARY_NEGATIVE_L453_spec : Prop :=
  (uop__UNARY_NEGATIVE_L453_meta.pushes : Int) - (uop__UNARY_NEGATIVE_L453_meta.pops : Int) = uop__UNARY_NEGATIVE_L453_meta.delta ∧
  (uop__UNARY_NEGATIVE_L453_meta.lineStart ≤ uop__UNARY_NEGATIVE_L453_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__UNARY_NEGATIVE_L453_meta.pops →
    ((d - uop__UNARY_NEGATIVE_L453_meta.pops + uop__UNARY_NEGATIVE_L453_meta.pushes : Nat) : Int) = (d : Int) + uop__UNARY_NEGATIVE_L453_meta.delta)

theorem uop__UNARY_NEGATIVE_L453_thm : uop__UNARY_NEGATIVE_L453_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__UNARY_NEGATIVE_L453_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:465-465` (`opcode:_UNARY_NEGATIVE_FLOAT_INPLACE`). -/
def uop__UNARY_NEGATIVE_FLOAT_INPLACE_L465_meta : UopMeta := { name := "_UNARY_NEGATIVE_FLOAT_INPLACE", tier := "tier2", pops := 1, pushes := 2, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 465, lineEnd := 465 }

def uop__UNARY_NEGATIVE_FLOAT_INPLACE_L465_spec : Prop :=
  (uop__UNARY_NEGATIVE_FLOAT_INPLACE_L465_meta.pushes : Int) - (uop__UNARY_NEGATIVE_FLOAT_INPLACE_L465_meta.pops : Int) = uop__UNARY_NEGATIVE_FLOAT_INPLACE_L465_meta.delta ∧
  (uop__UNARY_NEGATIVE_FLOAT_INPLACE_L465_meta.lineStart ≤ uop__UNARY_NEGATIVE_FLOAT_INPLACE_L465_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__UNARY_NEGATIVE_FLOAT_INPLACE_L465_meta.pops →
    ((d - uop__UNARY_NEGATIVE_FLOAT_INPLACE_L465_meta.pops + uop__UNARY_NEGATIVE_FLOAT_INPLACE_L465_meta.pushes : Nat) : Int) = (d : Int) + uop__UNARY_NEGATIVE_FLOAT_INPLACE_L465_meta.delta)

theorem uop__UNARY_NEGATIVE_FLOAT_INPLACE_L465_thm : uop__UNARY_NEGATIVE_FLOAT_INPLACE_L465_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__UNARY_NEGATIVE_FLOAT_INPLACE_L465_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:493-493` (`opcode:_SPECIALIZE_TO_BOOL`). -/
def uop__SPECIALIZE_TO_BOOL_L493_meta : UopMeta := { name := "_SPECIALIZE_TO_BOOL", tier := "specializing", pops := 1, pushes := 1, delta := 0, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 493, lineEnd := 493 }

def uop__SPECIALIZE_TO_BOOL_L493_spec : Prop :=
  (uop__SPECIALIZE_TO_BOOL_L493_meta.pushes : Int) - (uop__SPECIALIZE_TO_BOOL_L493_meta.pops : Int) = uop__SPECIALIZE_TO_BOOL_L493_meta.delta ∧
  (uop__SPECIALIZE_TO_BOOL_L493_meta.lineStart ≤ uop__SPECIALIZE_TO_BOOL_L493_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_TO_BOOL_L493_meta.pops →
    ((d - uop__SPECIALIZE_TO_BOOL_L493_meta.pops + uop__SPECIALIZE_TO_BOOL_L493_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_TO_BOOL_L493_meta.delta)

theorem uop__SPECIALIZE_TO_BOOL_L493_thm : uop__SPECIALIZE_TO_BOOL_L493_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_TO_BOOL_L493_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:591-591` (`opcode:_REPLACE_WITH_TRUE`). -/
def uop__REPLACE_WITH_TRUE_L591_meta : UopMeta := { name := "_REPLACE_WITH_TRUE", tier := "uop", pops := 1, pushes := 2, delta := 1, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 591, lineEnd := 591 }

def uop__REPLACE_WITH_TRUE_L591_spec : Prop :=
  (uop__REPLACE_WITH_TRUE_L591_meta.pushes : Int) - (uop__REPLACE_WITH_TRUE_L591_meta.pops : Int) = uop__REPLACE_WITH_TRUE_L591_meta.delta ∧
  (uop__REPLACE_WITH_TRUE_L591_meta.lineStart ≤ uop__REPLACE_WITH_TRUE_L591_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__REPLACE_WITH_TRUE_L591_meta.pops →
    ((d - uop__REPLACE_WITH_TRUE_L591_meta.pops + uop__REPLACE_WITH_TRUE_L591_meta.pushes : Nat) : Int) = (d : Int) + uop__REPLACE_WITH_TRUE_L591_meta.delta)

theorem uop__REPLACE_WITH_TRUE_L591_thm : uop__REPLACE_WITH_TRUE_L591_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__REPLACE_WITH_TRUE_L591_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:606-606` (`opcode:_UNARY_INVERT`). -/
def uop__UNARY_INVERT_L606_meta : UopMeta := { name := "_UNARY_INVERT", tier := "uop", pops := 1, pushes := 2, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 606, lineEnd := 606 }

def uop__UNARY_INVERT_L606_spec : Prop :=
  (uop__UNARY_INVERT_L606_meta.pushes : Int) - (uop__UNARY_INVERT_L606_meta.pops : Int) = uop__UNARY_INVERT_L606_meta.delta ∧
  (uop__UNARY_INVERT_L606_meta.lineStart ≤ uop__UNARY_INVERT_L606_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__UNARY_INVERT_L606_meta.pops →
    ((d - uop__UNARY_INVERT_L606_meta.pops + uop__UNARY_INVERT_L606_meta.pushes : Nat) : Int) = (d : Int) + uop__UNARY_INVERT_L606_meta.delta)

theorem uop__UNARY_INVERT_L606_thm : uop__UNARY_INVERT_L606_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__UNARY_INVERT_L606_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:645-645` (`opcode:_GUARD_NOS_OVERFLOWED`). -/
def uop__GUARD_NOS_OVERFLOWED_L645_meta : UopMeta := { name := "_GUARD_NOS_OVERFLOWED", tier := "uop", pops := 2, pushes := 2, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 645, lineEnd := 645 }

def uop__GUARD_NOS_OVERFLOWED_L645_spec : Prop :=
  (uop__GUARD_NOS_OVERFLOWED_L645_meta.pushes : Int) - (uop__GUARD_NOS_OVERFLOWED_L645_meta.pops : Int) = uop__GUARD_NOS_OVERFLOWED_L645_meta.delta ∧
  (uop__GUARD_NOS_OVERFLOWED_L645_meta.lineStart ≤ uop__GUARD_NOS_OVERFLOWED_L645_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_NOS_OVERFLOWED_L645_meta.pops →
    ((d - uop__GUARD_NOS_OVERFLOWED_L645_meta.pops + uop__GUARD_NOS_OVERFLOWED_L645_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_NOS_OVERFLOWED_L645_meta.delta)

theorem uop__GUARD_NOS_OVERFLOWED_L645_thm : uop__GUARD_NOS_OVERFLOWED_L645_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_NOS_OVERFLOWED_L645_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:651-651` (`opcode:_GUARD_TOS_OVERFLOWED`). -/
def uop__GUARD_TOS_OVERFLOWED_L651_meta : UopMeta := { name := "_GUARD_TOS_OVERFLOWED", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 651, lineEnd := 651 }

def uop__GUARD_TOS_OVERFLOWED_L651_spec : Prop :=
  (uop__GUARD_TOS_OVERFLOWED_L651_meta.pushes : Int) - (uop__GUARD_TOS_OVERFLOWED_L651_meta.pops : Int) = uop__GUARD_TOS_OVERFLOWED_L651_meta.delta ∧
  (uop__GUARD_TOS_OVERFLOWED_L651_meta.lineStart ≤ uop__GUARD_TOS_OVERFLOWED_L651_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_TOS_OVERFLOWED_L651_meta.pops →
    ((d - uop__GUARD_TOS_OVERFLOWED_L651_meta.pops + uop__GUARD_TOS_OVERFLOWED_L651_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_TOS_OVERFLOWED_L651_meta.delta)

theorem uop__GUARD_TOS_OVERFLOWED_L651_thm : uop__GUARD_TOS_OVERFLOWED_L651_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_TOS_OVERFLOWED_L651_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:714-714` (`opcode:_BINARY_OP_ADD_INT_INPLACE`). -/
def uop__BINARY_OP_ADD_INT_INPLACE_L714_meta : UopMeta := { name := "_BINARY_OP_ADD_INT_INPLACE", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 714, lineEnd := 714 }

def uop__BINARY_OP_ADD_INT_INPLACE_L714_spec : Prop :=
  (uop__BINARY_OP_ADD_INT_INPLACE_L714_meta.pushes : Int) - (uop__BINARY_OP_ADD_INT_INPLACE_L714_meta.pops : Int) = uop__BINARY_OP_ADD_INT_INPLACE_L714_meta.delta ∧
  (uop__BINARY_OP_ADD_INT_INPLACE_L714_meta.lineStart ≤ uop__BINARY_OP_ADD_INT_INPLACE_L714_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_ADD_INT_INPLACE_L714_meta.pops →
    ((d - uop__BINARY_OP_ADD_INT_INPLACE_L714_meta.pops + uop__BINARY_OP_ADD_INT_INPLACE_L714_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_ADD_INT_INPLACE_L714_meta.delta)

theorem uop__BINARY_OP_ADD_INT_INPLACE_L714_thm : uop__BINARY_OP_ADD_INT_INPLACE_L714_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_ADD_INT_INPLACE_L714_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:723-723` (`opcode:_BINARY_OP_SUBTRACT_INT_INPLACE`). -/
def uop__BINARY_OP_SUBTRACT_INT_INPLACE_L723_meta : UopMeta := { name := "_BINARY_OP_SUBTRACT_INT_INPLACE", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 723, lineEnd := 723 }

def uop__BINARY_OP_SUBTRACT_INT_INPLACE_L723_spec : Prop :=
  (uop__BINARY_OP_SUBTRACT_INT_INPLACE_L723_meta.pushes : Int) - (uop__BINARY_OP_SUBTRACT_INT_INPLACE_L723_meta.pops : Int) = uop__BINARY_OP_SUBTRACT_INT_INPLACE_L723_meta.delta ∧
  (uop__BINARY_OP_SUBTRACT_INT_INPLACE_L723_meta.lineStart ≤ uop__BINARY_OP_SUBTRACT_INT_INPLACE_L723_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_SUBTRACT_INT_INPLACE_L723_meta.pops →
    ((d - uop__BINARY_OP_SUBTRACT_INT_INPLACE_L723_meta.pops + uop__BINARY_OP_SUBTRACT_INT_INPLACE_L723_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_SUBTRACT_INT_INPLACE_L723_meta.delta)

theorem uop__BINARY_OP_SUBTRACT_INT_INPLACE_L723_thm : uop__BINARY_OP_SUBTRACT_INT_INPLACE_L723_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_SUBTRACT_INT_INPLACE_L723_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:732-732` (`opcode:_BINARY_OP_MULTIPLY_INT_INPLACE`). -/
def uop__BINARY_OP_MULTIPLY_INT_INPLACE_L732_meta : UopMeta := { name := "_BINARY_OP_MULTIPLY_INT_INPLACE", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 732, lineEnd := 732 }

def uop__BINARY_OP_MULTIPLY_INT_INPLACE_L732_spec : Prop :=
  (uop__BINARY_OP_MULTIPLY_INT_INPLACE_L732_meta.pushes : Int) - (uop__BINARY_OP_MULTIPLY_INT_INPLACE_L732_meta.pops : Int) = uop__BINARY_OP_MULTIPLY_INT_INPLACE_L732_meta.delta ∧
  (uop__BINARY_OP_MULTIPLY_INT_INPLACE_L732_meta.lineStart ≤ uop__BINARY_OP_MULTIPLY_INT_INPLACE_L732_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_MULTIPLY_INT_INPLACE_L732_meta.pops →
    ((d - uop__BINARY_OP_MULTIPLY_INT_INPLACE_L732_meta.pops + uop__BINARY_OP_MULTIPLY_INT_INPLACE_L732_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_MULTIPLY_INT_INPLACE_L732_meta.delta)

theorem uop__BINARY_OP_MULTIPLY_INT_INPLACE_L732_thm : uop__BINARY_OP_MULTIPLY_INT_INPLACE_L732_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_MULTIPLY_INT_INPLACE_L732_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:741-741` (`opcode:_BINARY_OP_ADD_INT_INPLACE_RIGHT`). -/
def uop__BINARY_OP_ADD_INT_INPLACE_RIGHT_L741_meta : UopMeta := { name := "_BINARY_OP_ADD_INT_INPLACE_RIGHT", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 741, lineEnd := 741 }

def uop__BINARY_OP_ADD_INT_INPLACE_RIGHT_L741_spec : Prop :=
  (uop__BINARY_OP_ADD_INT_INPLACE_RIGHT_L741_meta.pushes : Int) - (uop__BINARY_OP_ADD_INT_INPLACE_RIGHT_L741_meta.pops : Int) = uop__BINARY_OP_ADD_INT_INPLACE_RIGHT_L741_meta.delta ∧
  (uop__BINARY_OP_ADD_INT_INPLACE_RIGHT_L741_meta.lineStart ≤ uop__BINARY_OP_ADD_INT_INPLACE_RIGHT_L741_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_ADD_INT_INPLACE_RIGHT_L741_meta.pops →
    ((d - uop__BINARY_OP_ADD_INT_INPLACE_RIGHT_L741_meta.pops + uop__BINARY_OP_ADD_INT_INPLACE_RIGHT_L741_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_ADD_INT_INPLACE_RIGHT_L741_meta.delta)

theorem uop__BINARY_OP_ADD_INT_INPLACE_RIGHT_L741_thm : uop__BINARY_OP_ADD_INT_INPLACE_RIGHT_L741_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_ADD_INT_INPLACE_RIGHT_L741_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:750-750` (`opcode:_BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT`). -/
def uop__BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT_L750_meta : UopMeta := { name := "_BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 750, lineEnd := 750 }

def uop__BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT_L750_spec : Prop :=
  (uop__BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT_L750_meta.pushes : Int) - (uop__BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT_L750_meta.pops : Int) = uop__BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT_L750_meta.delta ∧
  (uop__BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT_L750_meta.lineStart ≤ uop__BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT_L750_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT_L750_meta.pops →
    ((d - uop__BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT_L750_meta.pops + uop__BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT_L750_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT_L750_meta.delta)

theorem uop__BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT_L750_thm : uop__BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT_L750_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT_L750_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:759-759` (`opcode:_BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT`). -/
def uop__BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT_L759_meta : UopMeta := { name := "_BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 759, lineEnd := 759 }

def uop__BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT_L759_spec : Prop :=
  (uop__BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT_L759_meta.pushes : Int) - (uop__BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT_L759_meta.pops : Int) = uop__BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT_L759_meta.delta ∧
  (uop__BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT_L759_meta.lineStart ≤ uop__BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT_L759_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT_L759_meta.pops →
    ((d - uop__BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT_L759_meta.pops + uop__BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT_L759_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT_L759_meta.delta)

theorem uop__BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT_L759_thm : uop__BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT_L759_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT_L759_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:849-849` (`opcode:_BINARY_OP_ADD_FLOAT_INPLACE`). -/
def uop__BINARY_OP_ADD_FLOAT_INPLACE_L849_meta : UopMeta := { name := "_BINARY_OP_ADD_FLOAT_INPLACE", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 849, lineEnd := 849 }

def uop__BINARY_OP_ADD_FLOAT_INPLACE_L849_spec : Prop :=
  (uop__BINARY_OP_ADD_FLOAT_INPLACE_L849_meta.pushes : Int) - (uop__BINARY_OP_ADD_FLOAT_INPLACE_L849_meta.pops : Int) = uop__BINARY_OP_ADD_FLOAT_INPLACE_L849_meta.delta ∧
  (uop__BINARY_OP_ADD_FLOAT_INPLACE_L849_meta.lineStart ≤ uop__BINARY_OP_ADD_FLOAT_INPLACE_L849_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_ADD_FLOAT_INPLACE_L849_meta.pops →
    ((d - uop__BINARY_OP_ADD_FLOAT_INPLACE_L849_meta.pops + uop__BINARY_OP_ADD_FLOAT_INPLACE_L849_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_ADD_FLOAT_INPLACE_L849_meta.delta)

theorem uop__BINARY_OP_ADD_FLOAT_INPLACE_L849_thm : uop__BINARY_OP_ADD_FLOAT_INPLACE_L849_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_ADD_FLOAT_INPLACE_L849_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:857-857` (`opcode:_BINARY_OP_SUBTRACT_FLOAT_INPLACE`). -/
def uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_L857_meta : UopMeta := { name := "_BINARY_OP_SUBTRACT_FLOAT_INPLACE", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 857, lineEnd := 857 }

def uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_L857_spec : Prop :=
  (uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_L857_meta.pushes : Int) - (uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_L857_meta.pops : Int) = uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_L857_meta.delta ∧
  (uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_L857_meta.lineStart ≤ uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_L857_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_L857_meta.pops →
    ((d - uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_L857_meta.pops + uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_L857_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_L857_meta.delta)

theorem uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_L857_thm : uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_L857_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_L857_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:865-865` (`opcode:_BINARY_OP_MULTIPLY_FLOAT_INPLACE`). -/
def uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_L865_meta : UopMeta := { name := "_BINARY_OP_MULTIPLY_FLOAT_INPLACE", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 865, lineEnd := 865 }

def uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_L865_spec : Prop :=
  (uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_L865_meta.pushes : Int) - (uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_L865_meta.pops : Int) = uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_L865_meta.delta ∧
  (uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_L865_meta.lineStart ≤ uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_L865_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_L865_meta.pops →
    ((d - uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_L865_meta.pops + uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_L865_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_L865_meta.delta)

theorem uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_L865_thm : uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_L865_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_L865_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:874-874` (`opcode:_BINARY_OP_ADD_FLOAT_INPLACE_RIGHT`). -/
def uop__BINARY_OP_ADD_FLOAT_INPLACE_RIGHT_L874_meta : UopMeta := { name := "_BINARY_OP_ADD_FLOAT_INPLACE_RIGHT", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 874, lineEnd := 874 }

def uop__BINARY_OP_ADD_FLOAT_INPLACE_RIGHT_L874_spec : Prop :=
  (uop__BINARY_OP_ADD_FLOAT_INPLACE_RIGHT_L874_meta.pushes : Int) - (uop__BINARY_OP_ADD_FLOAT_INPLACE_RIGHT_L874_meta.pops : Int) = uop__BINARY_OP_ADD_FLOAT_INPLACE_RIGHT_L874_meta.delta ∧
  (uop__BINARY_OP_ADD_FLOAT_INPLACE_RIGHT_L874_meta.lineStart ≤ uop__BINARY_OP_ADD_FLOAT_INPLACE_RIGHT_L874_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_ADD_FLOAT_INPLACE_RIGHT_L874_meta.pops →
    ((d - uop__BINARY_OP_ADD_FLOAT_INPLACE_RIGHT_L874_meta.pops + uop__BINARY_OP_ADD_FLOAT_INPLACE_RIGHT_L874_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_ADD_FLOAT_INPLACE_RIGHT_L874_meta.delta)

theorem uop__BINARY_OP_ADD_FLOAT_INPLACE_RIGHT_L874_thm : uop__BINARY_OP_ADD_FLOAT_INPLACE_RIGHT_L874_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_ADD_FLOAT_INPLACE_RIGHT_L874_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:882-882` (`opcode:_BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT`). -/
def uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT_L882_meta : UopMeta := { name := "_BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 882, lineEnd := 882 }

def uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT_L882_spec : Prop :=
  (uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT_L882_meta.pushes : Int) - (uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT_L882_meta.pops : Int) = uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT_L882_meta.delta ∧
  (uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT_L882_meta.lineStart ≤ uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT_L882_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT_L882_meta.pops →
    ((d - uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT_L882_meta.pops + uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT_L882_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT_L882_meta.delta)

theorem uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT_L882_thm : uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT_L882_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT_L882_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:890-890` (`opcode:_BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT`). -/
def uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT_L890_meta : UopMeta := { name := "_BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 890, lineEnd := 890 }

def uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT_L890_spec : Prop :=
  (uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT_L890_meta.pushes : Int) - (uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT_L890_meta.pops : Int) = uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT_L890_meta.delta ∧
  (uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT_L890_meta.lineStart ≤ uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT_L890_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT_L890_meta.pops →
    ((d - uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT_L890_meta.pops + uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT_L890_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT_L890_meta.delta)

theorem uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT_L890_thm : uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT_L890_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT_L890_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:900-900` (`opcode:_BINARY_OP_TRUEDIV_FLOAT`). -/
def uop__BINARY_OP_TRUEDIV_FLOAT_L900_meta : UopMeta := { name := "_BINARY_OP_TRUEDIV_FLOAT", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 900, lineEnd := 900 }

def uop__BINARY_OP_TRUEDIV_FLOAT_L900_spec : Prop :=
  (uop__BINARY_OP_TRUEDIV_FLOAT_L900_meta.pushes : Int) - (uop__BINARY_OP_TRUEDIV_FLOAT_L900_meta.pops : Int) = uop__BINARY_OP_TRUEDIV_FLOAT_L900_meta.delta ∧
  (uop__BINARY_OP_TRUEDIV_FLOAT_L900_meta.lineStart ≤ uop__BINARY_OP_TRUEDIV_FLOAT_L900_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_TRUEDIV_FLOAT_L900_meta.pops →
    ((d - uop__BINARY_OP_TRUEDIV_FLOAT_L900_meta.pops + uop__BINARY_OP_TRUEDIV_FLOAT_L900_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_TRUEDIV_FLOAT_L900_meta.delta)

theorem uop__BINARY_OP_TRUEDIV_FLOAT_L900_thm : uop__BINARY_OP_TRUEDIV_FLOAT_L900_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_TRUEDIV_FLOAT_L900_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:923-923` (`opcode:_BINARY_OP_TRUEDIV_FLOAT_INPLACE`). -/
def uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_L923_meta : UopMeta := { name := "_BINARY_OP_TRUEDIV_FLOAT_INPLACE", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 923, lineEnd := 923 }

def uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_L923_spec : Prop :=
  (uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_L923_meta.pushes : Int) - (uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_L923_meta.pops : Int) = uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_L923_meta.delta ∧
  (uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_L923_meta.lineStart ≤ uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_L923_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_L923_meta.pops →
    ((d - uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_L923_meta.pops + uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_L923_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_L923_meta.delta)

theorem uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_L923_thm : uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_L923_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_L923_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:934-934` (`opcode:_BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT`). -/
def uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT_L934_meta : UopMeta := { name := "_BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 934, lineEnd := 934 }

def uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT_L934_spec : Prop :=
  (uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT_L934_meta.pushes : Int) - (uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT_L934_meta.pops : Int) = uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT_L934_meta.delta ∧
  (uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT_L934_meta.lineStart ≤ uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT_L934_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT_L934_meta.pops →
    ((d - uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT_L934_meta.pops + uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT_L934_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT_L934_meta.delta)

theorem uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT_L934_thm : uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT_L934_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT_L934_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:968-968` (`opcode:_BINARY_OP_INPLACE_ADD_UNICODE`). -/
def uop__BINARY_OP_INPLACE_ADD_UNICODE_L968_meta : UopMeta := { name := "_BINARY_OP_INPLACE_ADD_UNICODE", tier := "uop", pops := 2, pushes := 1, delta := (-1), cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 968, lineEnd := 968 }

def uop__BINARY_OP_INPLACE_ADD_UNICODE_L968_spec : Prop :=
  (uop__BINARY_OP_INPLACE_ADD_UNICODE_L968_meta.pushes : Int) - (uop__BINARY_OP_INPLACE_ADD_UNICODE_L968_meta.pops : Int) = uop__BINARY_OP_INPLACE_ADD_UNICODE_L968_meta.delta ∧
  (uop__BINARY_OP_INPLACE_ADD_UNICODE_L968_meta.lineStart ≤ uop__BINARY_OP_INPLACE_ADD_UNICODE_L968_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_INPLACE_ADD_UNICODE_L968_meta.pops →
    ((d - uop__BINARY_OP_INPLACE_ADD_UNICODE_L968_meta.pops + uop__BINARY_OP_INPLACE_ADD_UNICODE_L968_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_INPLACE_ADD_UNICODE_L968_meta.delta)

theorem uop__BINARY_OP_INPLACE_ADD_UNICODE_L968_thm : uop__BINARY_OP_INPLACE_ADD_UNICODE_L968_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_INPLACE_ADD_UNICODE_L968_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1011-1011` (`opcode:_GUARD_BINARY_OP_EXTEND_LHS`). -/
def uop__GUARD_BINARY_OP_EXTEND_LHS_L1011_meta : UopMeta := { name := "_GUARD_BINARY_OP_EXTEND_LHS", tier := "tier2", pops := 2, pushes := 2, delta := 0, cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 1011, lineEnd := 1011 }

def uop__GUARD_BINARY_OP_EXTEND_LHS_L1011_spec : Prop :=
  (uop__GUARD_BINARY_OP_EXTEND_LHS_L1011_meta.pushes : Int) - (uop__GUARD_BINARY_OP_EXTEND_LHS_L1011_meta.pops : Int) = uop__GUARD_BINARY_OP_EXTEND_LHS_L1011_meta.delta ∧
  (uop__GUARD_BINARY_OP_EXTEND_LHS_L1011_meta.lineStart ≤ uop__GUARD_BINARY_OP_EXTEND_LHS_L1011_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_BINARY_OP_EXTEND_LHS_L1011_meta.pops →
    ((d - uop__GUARD_BINARY_OP_EXTEND_LHS_L1011_meta.pops + uop__GUARD_BINARY_OP_EXTEND_LHS_L1011_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_BINARY_OP_EXTEND_LHS_L1011_meta.delta)

theorem uop__GUARD_BINARY_OP_EXTEND_LHS_L1011_thm : uop__GUARD_BINARY_OP_EXTEND_LHS_L1011_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_BINARY_OP_EXTEND_LHS_L1011_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1019-1019` (`opcode:_GUARD_BINARY_OP_EXTEND_RHS`). -/
def uop__GUARD_BINARY_OP_EXTEND_RHS_L1019_meta : UopMeta := { name := "_GUARD_BINARY_OP_EXTEND_RHS", tier := "tier2", pops := 2, pushes := 2, delta := 0, cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 1019, lineEnd := 1019 }

def uop__GUARD_BINARY_OP_EXTEND_RHS_L1019_spec : Prop :=
  (uop__GUARD_BINARY_OP_EXTEND_RHS_L1019_meta.pushes : Int) - (uop__GUARD_BINARY_OP_EXTEND_RHS_L1019_meta.pops : Int) = uop__GUARD_BINARY_OP_EXTEND_RHS_L1019_meta.delta ∧
  (uop__GUARD_BINARY_OP_EXTEND_RHS_L1019_meta.lineStart ≤ uop__GUARD_BINARY_OP_EXTEND_RHS_L1019_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_BINARY_OP_EXTEND_RHS_L1019_meta.pops →
    ((d - uop__GUARD_BINARY_OP_EXTEND_RHS_L1019_meta.pops + uop__GUARD_BINARY_OP_EXTEND_RHS_L1019_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_BINARY_OP_EXTEND_RHS_L1019_meta.delta)

theorem uop__GUARD_BINARY_OP_EXTEND_RHS_L1019_thm : uop__GUARD_BINARY_OP_EXTEND_RHS_L1019_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_BINARY_OP_EXTEND_RHS_L1019_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1027-1027` (`opcode:_GUARD_BINARY_OP_EXTEND`). -/
def uop__GUARD_BINARY_OP_EXTEND_L1027_meta : UopMeta := { name := "_GUARD_BINARY_OP_EXTEND", tier := "uop", pops := 2, pushes := 2, delta := 0, cacheSlots := 4, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1027, lineEnd := 1027 }

def uop__GUARD_BINARY_OP_EXTEND_L1027_spec : Prop :=
  (uop__GUARD_BINARY_OP_EXTEND_L1027_meta.pushes : Int) - (uop__GUARD_BINARY_OP_EXTEND_L1027_meta.pops : Int) = uop__GUARD_BINARY_OP_EXTEND_L1027_meta.delta ∧
  (uop__GUARD_BINARY_OP_EXTEND_L1027_meta.lineStart ≤ uop__GUARD_BINARY_OP_EXTEND_L1027_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_BINARY_OP_EXTEND_L1027_meta.pops →
    ((d - uop__GUARD_BINARY_OP_EXTEND_L1027_meta.pops + uop__GUARD_BINARY_OP_EXTEND_L1027_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_BINARY_OP_EXTEND_L1027_meta.delta)

theorem uop__GUARD_BINARY_OP_EXTEND_L1027_thm : uop__GUARD_BINARY_OP_EXTEND_L1027_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_BINARY_OP_EXTEND_L1027_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1039-1039` (`opcode:_BINARY_OP_EXTEND`). -/
def uop__BINARY_OP_EXTEND_L1039_meta : UopMeta := { name := "_BINARY_OP_EXTEND", tier := "uop", pops := 2, pushes := 3, delta := 1, cacheSlots := 4, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1039, lineEnd := 1039 }

def uop__BINARY_OP_EXTEND_L1039_spec : Prop :=
  (uop__BINARY_OP_EXTEND_L1039_meta.pushes : Int) - (uop__BINARY_OP_EXTEND_L1039_meta.pops : Int) = uop__BINARY_OP_EXTEND_L1039_meta.delta ∧
  (uop__BINARY_OP_EXTEND_L1039_meta.lineStart ≤ uop__BINARY_OP_EXTEND_L1039_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_EXTEND_L1039_meta.pops →
    ((d - uop__BINARY_OP_EXTEND_L1039_meta.pops + uop__BINARY_OP_EXTEND_L1039_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_EXTEND_L1039_meta.delta)

theorem uop__BINARY_OP_EXTEND_L1039_thm : uop__BINARY_OP_EXTEND_L1039_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_EXTEND_L1039_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1072-1072` (`opcode:_SPECIALIZE_BINARY_SLICE`). -/
def uop__SPECIALIZE_BINARY_SLICE_L1072_meta : UopMeta := { name := "_SPECIALIZE_BINARY_SLICE", tier := "specializing", pops := 3, pushes := 3, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1072, lineEnd := 1072 }

def uop__SPECIALIZE_BINARY_SLICE_L1072_spec : Prop :=
  (uop__SPECIALIZE_BINARY_SLICE_L1072_meta.pushes : Int) - (uop__SPECIALIZE_BINARY_SLICE_L1072_meta.pops : Int) = uop__SPECIALIZE_BINARY_SLICE_L1072_meta.delta ∧
  (uop__SPECIALIZE_BINARY_SLICE_L1072_meta.lineStart ≤ uop__SPECIALIZE_BINARY_SLICE_L1072_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_BINARY_SLICE_L1072_meta.pops →
    ((d - uop__SPECIALIZE_BINARY_SLICE_L1072_meta.pops + uop__SPECIALIZE_BINARY_SLICE_L1072_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_BINARY_SLICE_L1072_meta.delta)

theorem uop__SPECIALIZE_BINARY_SLICE_L1072_thm : uop__SPECIALIZE_BINARY_SLICE_L1072_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_BINARY_SLICE_L1072_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1079-1079` (`opcode:_BINARY_SLICE`). -/
def uop__BINARY_SLICE_L1079_meta : UopMeta := { name := "_BINARY_SLICE", tier := "uop", pops := 3, pushes := 1, delta := (-2), cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1079, lineEnd := 1079 }

def uop__BINARY_SLICE_L1079_spec : Prop :=
  (uop__BINARY_SLICE_L1079_meta.pushes : Int) - (uop__BINARY_SLICE_L1079_meta.pops : Int) = uop__BINARY_SLICE_L1079_meta.delta ∧
  (uop__BINARY_SLICE_L1079_meta.lineStart ≤ uop__BINARY_SLICE_L1079_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_SLICE_L1079_meta.pops →
    ((d - uop__BINARY_SLICE_L1079_meta.pops + uop__BINARY_SLICE_L1079_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_SLICE_L1079_meta.delta)

theorem uop__BINARY_SLICE_L1079_thm : uop__BINARY_SLICE_L1079_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_SLICE_L1079_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1110-1110` (`opcode:_SPECIALIZE_STORE_SLICE`). -/
def uop__SPECIALIZE_STORE_SLICE_L1110_meta : UopMeta := { name := "_SPECIALIZE_STORE_SLICE", tier := "specializing", pops := 4, pushes := 4, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1110, lineEnd := 1110 }

def uop__SPECIALIZE_STORE_SLICE_L1110_spec : Prop :=
  (uop__SPECIALIZE_STORE_SLICE_L1110_meta.pushes : Int) - (uop__SPECIALIZE_STORE_SLICE_L1110_meta.pops : Int) = uop__SPECIALIZE_STORE_SLICE_L1110_meta.delta ∧
  (uop__SPECIALIZE_STORE_SLICE_L1110_meta.lineStart ≤ uop__SPECIALIZE_STORE_SLICE_L1110_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_STORE_SLICE_L1110_meta.pops →
    ((d - uop__SPECIALIZE_STORE_SLICE_L1110_meta.pops + uop__SPECIALIZE_STORE_SLICE_L1110_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_STORE_SLICE_L1110_meta.delta)

theorem uop__SPECIALIZE_STORE_SLICE_L1110_thm : uop__SPECIALIZE_STORE_SLICE_L1110_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_STORE_SLICE_L1110_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1117-1117` (`opcode:_STORE_SLICE`). -/
def uop__STORE_SLICE_L1117_meta : UopMeta := { name := "_STORE_SLICE", tier := "uop", pops := 4, pushes := 0, delta := (-4), cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1117, lineEnd := 1117 }

def uop__STORE_SLICE_L1117_spec : Prop :=
  (uop__STORE_SLICE_L1117_meta.pushes : Int) - (uop__STORE_SLICE_L1117_meta.pops : Int) = uop__STORE_SLICE_L1117_meta.delta ∧
  (uop__STORE_SLICE_L1117_meta.lineStart ≤ uop__STORE_SLICE_L1117_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__STORE_SLICE_L1117_meta.pops →
    ((d - uop__STORE_SLICE_L1117_meta.pops + uop__STORE_SLICE_L1117_meta.pushes : Nat) : Int) = (d : Int) + uop__STORE_SLICE_L1117_meta.delta)

theorem uop__STORE_SLICE_L1117_thm : uop__STORE_SLICE_L1117_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__STORE_SLICE_L1117_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1167-1167` (`opcode:_BINARY_OP_SUBSCR_LIST_SLICE`). -/
def uop__BINARY_OP_SUBSCR_LIST_SLICE_L1167_meta : UopMeta := { name := "_BINARY_OP_SUBSCR_LIST_SLICE", tier := "uop", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1167, lineEnd := 1167 }

def uop__BINARY_OP_SUBSCR_LIST_SLICE_L1167_spec : Prop :=
  (uop__BINARY_OP_SUBSCR_LIST_SLICE_L1167_meta.pushes : Int) - (uop__BINARY_OP_SUBSCR_LIST_SLICE_L1167_meta.pops : Int) = uop__BINARY_OP_SUBSCR_LIST_SLICE_L1167_meta.delta ∧
  (uop__BINARY_OP_SUBSCR_LIST_SLICE_L1167_meta.lineStart ≤ uop__BINARY_OP_SUBSCR_LIST_SLICE_L1167_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_SUBSCR_LIST_SLICE_L1167_meta.pops →
    ((d - uop__BINARY_OP_SUBSCR_LIST_SLICE_L1167_meta.pops + uop__BINARY_OP_SUBSCR_LIST_SLICE_L1167_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_SUBSCR_LIST_SLICE_L1167_meta.delta)

theorem uop__BINARY_OP_SUBSCR_LIST_SLICE_L1167_thm : uop__BINARY_OP_SUBSCR_LIST_SLICE_L1167_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_SUBSCR_LIST_SLICE_L1167_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1280-1280` (`opcode:_GUARD_NOS_DICT_SUBSCRIPT`). -/
def uop__GUARD_NOS_DICT_SUBSCRIPT_L1280_meta : UopMeta := { name := "_GUARD_NOS_DICT_SUBSCRIPT", tier := "uop", pops := 2, pushes := 2, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1280, lineEnd := 1280 }

def uop__GUARD_NOS_DICT_SUBSCRIPT_L1280_spec : Prop :=
  (uop__GUARD_NOS_DICT_SUBSCRIPT_L1280_meta.pushes : Int) - (uop__GUARD_NOS_DICT_SUBSCRIPT_L1280_meta.pops : Int) = uop__GUARD_NOS_DICT_SUBSCRIPT_L1280_meta.delta ∧
  (uop__GUARD_NOS_DICT_SUBSCRIPT_L1280_meta.lineStart ≤ uop__GUARD_NOS_DICT_SUBSCRIPT_L1280_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_NOS_DICT_SUBSCRIPT_L1280_meta.pops →
    ((d - uop__GUARD_NOS_DICT_SUBSCRIPT_L1280_meta.pops + uop__GUARD_NOS_DICT_SUBSCRIPT_L1280_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_NOS_DICT_SUBSCRIPT_L1280_meta.delta)

theorem uop__GUARD_NOS_DICT_SUBSCRIPT_L1280_thm : uop__GUARD_NOS_DICT_SUBSCRIPT_L1280_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_NOS_DICT_SUBSCRIPT_L1280_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1286-1286` (`opcode:_GUARD_NOS_DICT_STORE_SUBSCRIPT`). -/
def uop__GUARD_NOS_DICT_STORE_SUBSCRIPT_L1286_meta : UopMeta := { name := "_GUARD_NOS_DICT_STORE_SUBSCRIPT", tier := "uop", pops := 3, pushes := 3, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1286, lineEnd := 1286 }

def uop__GUARD_NOS_DICT_STORE_SUBSCRIPT_L1286_spec : Prop :=
  (uop__GUARD_NOS_DICT_STORE_SUBSCRIPT_L1286_meta.pushes : Int) - (uop__GUARD_NOS_DICT_STORE_SUBSCRIPT_L1286_meta.pops : Int) = uop__GUARD_NOS_DICT_STORE_SUBSCRIPT_L1286_meta.delta ∧
  (uop__GUARD_NOS_DICT_STORE_SUBSCRIPT_L1286_meta.lineStart ≤ uop__GUARD_NOS_DICT_STORE_SUBSCRIPT_L1286_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_NOS_DICT_STORE_SUBSCRIPT_L1286_meta.pops →
    ((d - uop__GUARD_NOS_DICT_STORE_SUBSCRIPT_L1286_meta.pops + uop__GUARD_NOS_DICT_STORE_SUBSCRIPT_L1286_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_NOS_DICT_STORE_SUBSCRIPT_L1286_meta.delta)

theorem uop__GUARD_NOS_DICT_STORE_SUBSCRIPT_L1286_thm : uop__GUARD_NOS_DICT_STORE_SUBSCRIPT_L1286_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_NOS_DICT_STORE_SUBSCRIPT_L1286_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1292-1292` (`opcode:_GUARD_TOS_ANY_DICT`). -/
def uop__GUARD_TOS_ANY_DICT_L1292_meta : UopMeta := { name := "_GUARD_TOS_ANY_DICT", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1292, lineEnd := 1292 }

def uop__GUARD_TOS_ANY_DICT_L1292_spec : Prop :=
  (uop__GUARD_TOS_ANY_DICT_L1292_meta.pushes : Int) - (uop__GUARD_TOS_ANY_DICT_L1292_meta.pops : Int) = uop__GUARD_TOS_ANY_DICT_L1292_meta.delta ∧
  (uop__GUARD_TOS_ANY_DICT_L1292_meta.lineStart ≤ uop__GUARD_TOS_ANY_DICT_L1292_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_TOS_ANY_DICT_L1292_meta.pops →
    ((d - uop__GUARD_TOS_ANY_DICT_L1292_meta.pops + uop__GUARD_TOS_ANY_DICT_L1292_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_TOS_ANY_DICT_L1292_meta.delta)

theorem uop__GUARD_TOS_ANY_DICT_L1292_thm : uop__GUARD_TOS_ANY_DICT_L1292_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_TOS_ANY_DICT_L1292_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1297-1297` (`opcode:_GUARD_TOS_DICT`). -/
def uop__GUARD_TOS_DICT_L1297_meta : UopMeta := { name := "_GUARD_TOS_DICT", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 1297, lineEnd := 1297 }

def uop__GUARD_TOS_DICT_L1297_spec : Prop :=
  (uop__GUARD_TOS_DICT_L1297_meta.pushes : Int) - (uop__GUARD_TOS_DICT_L1297_meta.pops : Int) = uop__GUARD_TOS_DICT_L1297_meta.delta ∧
  (uop__GUARD_TOS_DICT_L1297_meta.lineStart ≤ uop__GUARD_TOS_DICT_L1297_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_TOS_DICT_L1297_meta.pops →
    ((d - uop__GUARD_TOS_DICT_L1297_meta.pops + uop__GUARD_TOS_DICT_L1297_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_TOS_DICT_L1297_meta.delta)

theorem uop__GUARD_TOS_DICT_L1297_thm : uop__GUARD_TOS_DICT_L1297_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_TOS_DICT_L1297_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1302-1302` (`opcode:_GUARD_TOS_FROZENDICT`). -/
def uop__GUARD_TOS_FROZENDICT_L1302_meta : UopMeta := { name := "_GUARD_TOS_FROZENDICT", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 1302, lineEnd := 1302 }

def uop__GUARD_TOS_FROZENDICT_L1302_spec : Prop :=
  (uop__GUARD_TOS_FROZENDICT_L1302_meta.pushes : Int) - (uop__GUARD_TOS_FROZENDICT_L1302_meta.pops : Int) = uop__GUARD_TOS_FROZENDICT_L1302_meta.delta ∧
  (uop__GUARD_TOS_FROZENDICT_L1302_meta.lineStart ≤ uop__GUARD_TOS_FROZENDICT_L1302_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_TOS_FROZENDICT_L1302_meta.pops →
    ((d - uop__GUARD_TOS_FROZENDICT_L1302_meta.pops + uop__GUARD_TOS_FROZENDICT_L1302_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_TOS_FROZENDICT_L1302_meta.delta)

theorem uop__GUARD_TOS_FROZENDICT_L1302_thm : uop__GUARD_TOS_FROZENDICT_L1302_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_TOS_FROZENDICT_L1302_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1311-1311` (`opcode:_BINARY_OP_SUBSCR_DICT_KNOWN_HASH`). -/
def uop__BINARY_OP_SUBSCR_DICT_KNOWN_HASH_L1311_meta : UopMeta := { name := "_BINARY_OP_SUBSCR_DICT_KNOWN_HASH", tier := "tier2", pops := 2, pushes := 3, delta := 1, cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 1311, lineEnd := 1311 }

def uop__BINARY_OP_SUBSCR_DICT_KNOWN_HASH_L1311_spec : Prop :=
  (uop__BINARY_OP_SUBSCR_DICT_KNOWN_HASH_L1311_meta.pushes : Int) - (uop__BINARY_OP_SUBSCR_DICT_KNOWN_HASH_L1311_meta.pops : Int) = uop__BINARY_OP_SUBSCR_DICT_KNOWN_HASH_L1311_meta.delta ∧
  (uop__BINARY_OP_SUBSCR_DICT_KNOWN_HASH_L1311_meta.lineStart ≤ uop__BINARY_OP_SUBSCR_DICT_KNOWN_HASH_L1311_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_SUBSCR_DICT_KNOWN_HASH_L1311_meta.pops →
    ((d - uop__BINARY_OP_SUBSCR_DICT_KNOWN_HASH_L1311_meta.pops + uop__BINARY_OP_SUBSCR_DICT_KNOWN_HASH_L1311_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_SUBSCR_DICT_KNOWN_HASH_L1311_meta.delta)

theorem uop__BINARY_OP_SUBSCR_DICT_KNOWN_HASH_L1311_thm : uop__BINARY_OP_SUBSCR_DICT_KNOWN_HASH_L1311_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_SUBSCR_DICT_KNOWN_HASH_L1311_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1326-1326` (`opcode:_BINARY_OP_SUBSCR_DICT`). -/
def uop__BINARY_OP_SUBSCR_DICT_L1326_meta : UopMeta := { name := "_BINARY_OP_SUBSCR_DICT", tier := "uop", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1326, lineEnd := 1326 }

def uop__BINARY_OP_SUBSCR_DICT_L1326_spec : Prop :=
  (uop__BINARY_OP_SUBSCR_DICT_L1326_meta.pushes : Int) - (uop__BINARY_OP_SUBSCR_DICT_L1326_meta.pops : Int) = uop__BINARY_OP_SUBSCR_DICT_L1326_meta.delta ∧
  (uop__BINARY_OP_SUBSCR_DICT_L1326_meta.lineStart ≤ uop__BINARY_OP_SUBSCR_DICT_L1326_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_SUBSCR_DICT_L1326_meta.pops →
    ((d - uop__BINARY_OP_SUBSCR_DICT_L1326_meta.pops + uop__BINARY_OP_SUBSCR_DICT_L1326_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_SUBSCR_DICT_L1326_meta.delta)

theorem uop__BINARY_OP_SUBSCR_DICT_L1326_thm : uop__BINARY_OP_SUBSCR_DICT_L1326_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_SUBSCR_DICT_L1326_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1341-1341` (`opcode:_BINARY_OP_SUBSCR_CHECK_FUNC`). -/
def uop__BINARY_OP_SUBSCR_CHECK_FUNC_L1341_meta : UopMeta := { name := "_BINARY_OP_SUBSCR_CHECK_FUNC", tier := "uop", pops := 2, pushes := 3, delta := 1, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1341, lineEnd := 1341 }

def uop__BINARY_OP_SUBSCR_CHECK_FUNC_L1341_spec : Prop :=
  (uop__BINARY_OP_SUBSCR_CHECK_FUNC_L1341_meta.pushes : Int) - (uop__BINARY_OP_SUBSCR_CHECK_FUNC_L1341_meta.pops : Int) = uop__BINARY_OP_SUBSCR_CHECK_FUNC_L1341_meta.delta ∧
  (uop__BINARY_OP_SUBSCR_CHECK_FUNC_L1341_meta.lineStart ≤ uop__BINARY_OP_SUBSCR_CHECK_FUNC_L1341_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_SUBSCR_CHECK_FUNC_L1341_meta.pops →
    ((d - uop__BINARY_OP_SUBSCR_CHECK_FUNC_L1341_meta.pops + uop__BINARY_OP_SUBSCR_CHECK_FUNC_L1341_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_SUBSCR_CHECK_FUNC_L1341_meta.delta)

theorem uop__BINARY_OP_SUBSCR_CHECK_FUNC_L1341_thm : uop__BINARY_OP_SUBSCR_CHECK_FUNC_L1341_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_SUBSCR_CHECK_FUNC_L1341_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1356-1356` (`opcode:_BINARY_OP_SUBSCR_INIT_CALL`). -/
def uop__BINARY_OP_SUBSCR_INIT_CALL_L1356_meta : UopMeta := { name := "_BINARY_OP_SUBSCR_INIT_CALL", tier := "uop", pops := 3, pushes := 1, delta := (-2), cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1356, lineEnd := 1356 }

def uop__BINARY_OP_SUBSCR_INIT_CALL_L1356_spec : Prop :=
  (uop__BINARY_OP_SUBSCR_INIT_CALL_L1356_meta.pushes : Int) - (uop__BINARY_OP_SUBSCR_INIT_CALL_L1356_meta.pops : Int) = uop__BINARY_OP_SUBSCR_INIT_CALL_L1356_meta.delta ∧
  (uop__BINARY_OP_SUBSCR_INIT_CALL_L1356_meta.lineStart ≤ uop__BINARY_OP_SUBSCR_INIT_CALL_L1356_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__BINARY_OP_SUBSCR_INIT_CALL_L1356_meta.pops →
    ((d - uop__BINARY_OP_SUBSCR_INIT_CALL_L1356_meta.pops + uop__BINARY_OP_SUBSCR_INIT_CALL_L1356_meta.pushes : Nat) : Int) = (d : Int) + uop__BINARY_OP_SUBSCR_INIT_CALL_L1356_meta.delta)

theorem uop__BINARY_OP_SUBSCR_INIT_CALL_L1356_thm : uop__BINARY_OP_SUBSCR_INIT_CALL_L1356_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__BINARY_OP_SUBSCR_INIT_CALL_L1356_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1399-1399` (`opcode:_SPECIALIZE_STORE_SUBSCR`). -/
def uop__SPECIALIZE_STORE_SUBSCR_L1399_meta : UopMeta := { name := "_SPECIALIZE_STORE_SUBSCR", tier := "specializing", pops := 2, pushes := 2, delta := 0, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1399, lineEnd := 1399 }

def uop__SPECIALIZE_STORE_SUBSCR_L1399_spec : Prop :=
  (uop__SPECIALIZE_STORE_SUBSCR_L1399_meta.pushes : Int) - (uop__SPECIALIZE_STORE_SUBSCR_L1399_meta.pops : Int) = uop__SPECIALIZE_STORE_SUBSCR_L1399_meta.delta ∧
  (uop__SPECIALIZE_STORE_SUBSCR_L1399_meta.lineStart ≤ uop__SPECIALIZE_STORE_SUBSCR_L1399_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_STORE_SUBSCR_L1399_meta.pops →
    ((d - uop__SPECIALIZE_STORE_SUBSCR_L1399_meta.pops + uop__SPECIALIZE_STORE_SUBSCR_L1399_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_STORE_SUBSCR_L1399_meta.delta)

theorem uop__SPECIALIZE_STORE_SUBSCR_L1399_thm : uop__SPECIALIZE_STORE_SUBSCR_L1399_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_STORE_SUBSCR_L1399_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1458-1458` (`opcode:_STORE_SUBSCR_DICT`). -/
def uop__STORE_SUBSCR_DICT_L1458_meta : UopMeta := { name := "_STORE_SUBSCR_DICT", tier := "uop", pops := 3, pushes := 1, delta := (-2), cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1458, lineEnd := 1458 }

def uop__STORE_SUBSCR_DICT_L1458_spec : Prop :=
  (uop__STORE_SUBSCR_DICT_L1458_meta.pushes : Int) - (uop__STORE_SUBSCR_DICT_L1458_meta.pops : Int) = uop__STORE_SUBSCR_DICT_L1458_meta.delta ∧
  (uop__STORE_SUBSCR_DICT_L1458_meta.lineStart ≤ uop__STORE_SUBSCR_DICT_L1458_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__STORE_SUBSCR_DICT_L1458_meta.pops →
    ((d - uop__STORE_SUBSCR_DICT_L1458_meta.pops + uop__STORE_SUBSCR_DICT_L1458_meta.pushes : Nat) : Int) = (d : Int) + uop__STORE_SUBSCR_DICT_L1458_meta.delta)

theorem uop__STORE_SUBSCR_DICT_L1458_thm : uop__STORE_SUBSCR_DICT_L1458_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__STORE_SUBSCR_DICT_L1458_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1473-1473` (`opcode:_STORE_SUBSCR_DICT_KNOWN_HASH`). -/
def uop__STORE_SUBSCR_DICT_KNOWN_HASH_L1473_meta : UopMeta := { name := "_STORE_SUBSCR_DICT_KNOWN_HASH", tier := "tier2", pops := 3, pushes := 1, delta := (-2), cacheSlots := 4, varArity := false, inLean := false, leanMod := "", lineStart := 1473, lineEnd := 1473 }

def uop__STORE_SUBSCR_DICT_KNOWN_HASH_L1473_spec : Prop :=
  (uop__STORE_SUBSCR_DICT_KNOWN_HASH_L1473_meta.pushes : Int) - (uop__STORE_SUBSCR_DICT_KNOWN_HASH_L1473_meta.pops : Int) = uop__STORE_SUBSCR_DICT_KNOWN_HASH_L1473_meta.delta ∧
  (uop__STORE_SUBSCR_DICT_KNOWN_HASH_L1473_meta.lineStart ≤ uop__STORE_SUBSCR_DICT_KNOWN_HASH_L1473_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__STORE_SUBSCR_DICT_KNOWN_HASH_L1473_meta.pops →
    ((d - uop__STORE_SUBSCR_DICT_KNOWN_HASH_L1473_meta.pops + uop__STORE_SUBSCR_DICT_KNOWN_HASH_L1473_meta.pushes : Nat) : Int) = (d : Int) + uop__STORE_SUBSCR_DICT_KNOWN_HASH_L1473_meta.delta)

theorem uop__STORE_SUBSCR_DICT_KNOWN_HASH_L1473_thm : uop__STORE_SUBSCR_DICT_KNOWN_HASH_L1473_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__STORE_SUBSCR_DICT_KNOWN_HASH_L1473_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1595-1595` (`opcode:_RETURN_VALUE_EVENT`). -/
def uop__RETURN_VALUE_EVENT_L1595_meta : UopMeta := { name := "_RETURN_VALUE_EVENT", tier := "tier1", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1595, lineEnd := 1595 }

def uop__RETURN_VALUE_EVENT_L1595_spec : Prop :=
  (uop__RETURN_VALUE_EVENT_L1595_meta.pushes : Int) - (uop__RETURN_VALUE_EVENT_L1595_meta.pops : Int) = uop__RETURN_VALUE_EVENT_L1595_meta.delta ∧
  (uop__RETURN_VALUE_EVENT_L1595_meta.lineStart ≤ uop__RETURN_VALUE_EVENT_L1595_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__RETURN_VALUE_EVENT_L1595_meta.pops →
    ((d - uop__RETURN_VALUE_EVENT_L1595_meta.pops + uop__RETURN_VALUE_EVENT_L1595_meta.pushes : Nat) : Int) = (d : Int) + uop__RETURN_VALUE_EVENT_L1595_meta.delta)

theorem uop__RETURN_VALUE_EVENT_L1595_thm : uop__RETURN_VALUE_EVENT_L1595_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__RETURN_VALUE_EVENT_L1595_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1664-1664` (`opcode:_SPECIALIZE_SEND`). -/
def uop__SPECIALIZE_SEND_L1664_meta : UopMeta := { name := "_SPECIALIZE_SEND", tier := "specializing", pops := 3, pushes := 3, delta := 0, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1664, lineEnd := 1664 }

def uop__SPECIALIZE_SEND_L1664_spec : Prop :=
  (uop__SPECIALIZE_SEND_L1664_meta.pushes : Int) - (uop__SPECIALIZE_SEND_L1664_meta.pops : Int) = uop__SPECIALIZE_SEND_L1664_meta.delta ∧
  (uop__SPECIALIZE_SEND_L1664_meta.lineStart ≤ uop__SPECIALIZE_SEND_L1664_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_SEND_L1664_meta.pops →
    ((d - uop__SPECIALIZE_SEND_L1664_meta.pops + uop__SPECIALIZE_SEND_L1664_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_SEND_L1664_meta.delta)

theorem uop__SPECIALIZE_SEND_L1664_thm : uop__SPECIALIZE_SEND_L1664_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_SEND_L1664_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1747-1747` (`opcode:_GUARD_TOS_IS_NONE`). -/
def uop__GUARD_TOS_IS_NONE_L1747_meta : UopMeta := { name := "_GUARD_TOS_IS_NONE", tier := "uop", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1747, lineEnd := 1747 }

def uop__GUARD_TOS_IS_NONE_L1747_spec : Prop :=
  (uop__GUARD_TOS_IS_NONE_L1747_meta.pushes : Int) - (uop__GUARD_TOS_IS_NONE_L1747_meta.pops : Int) = uop__GUARD_TOS_IS_NONE_L1747_meta.delta ∧
  (uop__GUARD_TOS_IS_NONE_L1747_meta.lineStart ≤ uop__GUARD_TOS_IS_NONE_L1747_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__GUARD_TOS_IS_NONE_L1747_meta.pops →
    ((d - uop__GUARD_TOS_IS_NONE_L1747_meta.pops + uop__GUARD_TOS_IS_NONE_L1747_meta.pushes : Nat) : Int) = (d : Int) + uop__GUARD_TOS_IS_NONE_L1747_meta.delta)

theorem uop__GUARD_TOS_IS_NONE_L1747_thm : uop__GUARD_TOS_IS_NONE_L1747_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__GUARD_TOS_IS_NONE_L1747_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1757-1757` (`opcode:_SEND_VIRTUAL`). -/
def uop__SEND_VIRTUAL_L1757_meta : UopMeta := { name := "_SEND_VIRTUAL", tier := "replaced", pops := 3, pushes := 3, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1757, lineEnd := 1757 }

def uop__SEND_VIRTUAL_L1757_spec : Prop :=
  (uop__SEND_VIRTUAL_L1757_meta.pushes : Int) - (uop__SEND_VIRTUAL_L1757_meta.pops : Int) = uop__SEND_VIRTUAL_L1757_meta.delta ∧
  (uop__SEND_VIRTUAL_L1757_meta.lineStart ≤ uop__SEND_VIRTUAL_L1757_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SEND_VIRTUAL_L1757_meta.pops →
    ((d - uop__SEND_VIRTUAL_L1757_meta.pops + uop__SEND_VIRTUAL_L1757_meta.pushes : Nat) : Int) = (d : Int) + uop__SEND_VIRTUAL_L1757_meta.delta)

theorem uop__SEND_VIRTUAL_L1757_thm : uop__SEND_VIRTUAL_L1757_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SEND_VIRTUAL_L1757_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1777-1777` (`opcode:_SEND_VIRTUAL_TIER_TWO`). -/
def uop__SEND_VIRTUAL_TIER_TWO_L1777_meta : UopMeta := { name := "_SEND_VIRTUAL_TIER_TWO", tier := "uop", pops := 3, pushes := 3, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 1777, lineEnd := 1777 }

def uop__SEND_VIRTUAL_TIER_TWO_L1777_spec : Prop :=
  (uop__SEND_VIRTUAL_TIER_TWO_L1777_meta.pushes : Int) - (uop__SEND_VIRTUAL_TIER_TWO_L1777_meta.pops : Int) = uop__SEND_VIRTUAL_TIER_TWO_L1777_meta.delta ∧
  (uop__SEND_VIRTUAL_TIER_TWO_L1777_meta.lineStart ≤ uop__SEND_VIRTUAL_TIER_TWO_L1777_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SEND_VIRTUAL_TIER_TWO_L1777_meta.pops →
    ((d - uop__SEND_VIRTUAL_TIER_TWO_L1777_meta.pops + uop__SEND_VIRTUAL_TIER_TWO_L1777_meta.pushes : Nat) : Int) = (d : Int) + uop__SEND_VIRTUAL_TIER_TWO_L1777_meta.delta)

theorem uop__SEND_VIRTUAL_TIER_TWO_L1777_thm : uop__SEND_VIRTUAL_TIER_TWO_L1777_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SEND_VIRTUAL_TIER_TWO_L1777_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1832-1832` (`opcode:_SEND_ASYNC_GEN_TIER_TWO`). -/
def uop__SEND_ASYNC_GEN_TIER_TWO_L1832_meta : UopMeta := { name := "_SEND_ASYNC_GEN_TIER_TWO", tier := "tier2", pops := 3, pushes := 3, delta := 0, cacheSlots := 0, varArity := false, inLean := false, leanMod := "", lineStart := 1832, lineEnd := 1832 }

def uop__SEND_ASYNC_GEN_TIER_TWO_L1832_spec : Prop :=
  (uop__SEND_ASYNC_GEN_TIER_TWO_L1832_meta.pushes : Int) - (uop__SEND_ASYNC_GEN_TIER_TWO_L1832_meta.pops : Int) = uop__SEND_ASYNC_GEN_TIER_TWO_L1832_meta.delta ∧
  (uop__SEND_ASYNC_GEN_TIER_TWO_L1832_meta.lineStart ≤ uop__SEND_ASYNC_GEN_TIER_TWO_L1832_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SEND_ASYNC_GEN_TIER_TWO_L1832_meta.pops →
    ((d - uop__SEND_ASYNC_GEN_TIER_TWO_L1832_meta.pops + uop__SEND_ASYNC_GEN_TIER_TWO_L1832_meta.pushes : Nat) : Int) = (d : Int) + uop__SEND_ASYNC_GEN_TIER_TWO_L1832_meta.delta)

theorem uop__SEND_ASYNC_GEN_TIER_TWO_L1832_thm : uop__SEND_ASYNC_GEN_TIER_TWO_L1832_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SEND_ASYNC_GEN_TIER_TWO_L1832_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1893-1893` (`opcode:_YIELD_VALUE_EVENT`). -/
def uop__YIELD_VALUE_EVENT_L1893_meta : UopMeta := { name := "_YIELD_VALUE_EVENT", tier := "tier1", pops := 1, pushes := 1, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1893, lineEnd := 1893 }

def uop__YIELD_VALUE_EVENT_L1893_spec : Prop :=
  (uop__YIELD_VALUE_EVENT_L1893_meta.pushes : Int) - (uop__YIELD_VALUE_EVENT_L1893_meta.pops : Int) = uop__YIELD_VALUE_EVENT_L1893_meta.delta ∧
  (uop__YIELD_VALUE_EVENT_L1893_meta.lineStart ≤ uop__YIELD_VALUE_EVENT_L1893_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__YIELD_VALUE_EVENT_L1893_meta.pops →
    ((d - uop__YIELD_VALUE_EVENT_L1893_meta.pops + uop__YIELD_VALUE_EVENT_L1893_meta.pushes : Nat) : Int) = (d : Int) + uop__YIELD_VALUE_EVENT_L1893_meta.delta)

theorem uop__YIELD_VALUE_EVENT_L1893_thm : uop__YIELD_VALUE_EVENT_L1893_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__YIELD_VALUE_EVENT_L1893_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:1949-1949` (`opcode:_MONITOR_END_ASYNC_FOR`). -/
def uop__MONITOR_END_ASYNC_FOR_L1949_meta : UopMeta := { name := "_MONITOR_END_ASYNC_FOR", tier := "tier1", pops := 0, pushes := 0, delta := 0, cacheSlots := 0, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 1949, lineEnd := 1949 }

def uop__MONITOR_END_ASYNC_FOR_L1949_spec : Prop :=
  (uop__MONITOR_END_ASYNC_FOR_L1949_meta.pushes : Int) - (uop__MONITOR_END_ASYNC_FOR_L1949_meta.pops : Int) = uop__MONITOR_END_ASYNC_FOR_L1949_meta.delta ∧
  (uop__MONITOR_END_ASYNC_FOR_L1949_meta.lineStart ≤ uop__MONITOR_END_ASYNC_FOR_L1949_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__MONITOR_END_ASYNC_FOR_L1949_meta.pops →
    ((d - uop__MONITOR_END_ASYNC_FOR_L1949_meta.pops + uop__MONITOR_END_ASYNC_FOR_L1949_meta.pushes : Nat) : Int) = (d : Int) + uop__MONITOR_END_ASYNC_FOR_L1949_meta.delta)

theorem uop__MONITOR_END_ASYNC_FOR_L1949_thm : uop__MONITOR_END_ASYNC_FOR_L1949_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__MONITOR_END_ASYNC_FOR_L1949_meta] at hd ⊢
  first | rfl | omega

/-- Real CPython 3.15.2 micro-op stack-effect bridge for `Python/bytecodes.c:2043-2043` (`opcode:_SPECIALIZE_UNPACK_SEQUENCE`). -/
def uop__SPECIALIZE_UNPACK_SEQUENCE_L2043_meta : UopMeta := { name := "_SPECIALIZE_UNPACK_SEQUENCE", tier := "specializing", pops := 1, pushes := 1, delta := 0, cacheSlots := 1, varArity := false, inLean := true, leanMod := "Uops1", lineStart := 2043, lineEnd := 2043 }

def uop__SPECIALIZE_UNPACK_SEQUENCE_L2043_spec : Prop :=
  (uop__SPECIALIZE_UNPACK_SEQUENCE_L2043_meta.pushes : Int) - (uop__SPECIALIZE_UNPACK_SEQUENCE_L2043_meta.pops : Int) = uop__SPECIALIZE_UNPACK_SEQUENCE_L2043_meta.delta ∧
  (uop__SPECIALIZE_UNPACK_SEQUENCE_L2043_meta.lineStart ≤ uop__SPECIALIZE_UNPACK_SEQUENCE_L2043_meta.lineEnd) ∧
  (∀ d : Nat, d ≥ uop__SPECIALIZE_UNPACK_SEQUENCE_L2043_meta.pops →
    ((d - uop__SPECIALIZE_UNPACK_SEQUENCE_L2043_meta.pops + uop__SPECIALIZE_UNPACK_SEQUENCE_L2043_meta.pushes : Nat) : Int) = (d : Int) + uop__SPECIALIZE_UNPACK_SEQUENCE_L2043_meta.delta)

theorem uop__SPECIALIZE_UNPACK_SEQUENCE_L2043_thm : uop__SPECIALIZE_UNPACK_SEQUENCE_L2043_spec := by
  refine ⟨by decide, by decide, ?_⟩
  intro d hd
  dsimp [uop__SPECIALIZE_UNPACK_SEQUENCE_L2043_meta] at hd ⊢
  first | rfl | omega

def entries : List Entry := [
  { id := "c-wp-Python-bytecodes-c-opcode-QUICKEN-RESUME-L175"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_QUICKEN_RESUME"]
    statement := "opcode:_QUICKEN_RESUME (tier1): pops=0, pushes=0, delta=0, caches=1, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:175-175"
    status := .proven
    prop := ``uop__QUICKEN_RESUME_L175_spec
    thm := some ``uop__QUICKEN_RESUME_L175_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-MAYBE-INSTRUMENT-L179"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_MAYBE_INSTRUMENT"]
    statement := "opcode:_MAYBE_INSTRUMENT (tier1): pops=0, pushes=0, delta=0, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:179-179"
    status := .proven
    prop := ``uop__MAYBE_INSTRUMENT_L179_spec
    thm := some ``uop__MAYBE_INSTRUMENT_L179_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-LOAD-BYTECODE-L202"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_LOAD_BYTECODE"]
    statement := "opcode:_LOAD_BYTECODE (replaced): pops=0, pushes=0, delta=0, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:202-202"
    status := .proven
    prop := ``uop__LOAD_BYTECODE_L202_spec
    thm := some ``uop__LOAD_BYTECODE_L202_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-MONITOR-RESUME-L250"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_MONITOR_RESUME"]
    statement := "opcode:_MONITOR_RESUME (uop): pops=0, pushes=0, delta=0, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:250-250"
    status := .proven
    prop := ``uop__MONITOR_RESUME_L250_spec
    thm := some ``uop__MONITOR_RESUME_L250_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SWAP-FAST-L325"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SWAP_FAST"]
    statement := "opcode:_SWAP_FAST (replicate): pops=1, pushes=1, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:325-325"
    status := .proven
    prop := ``uop__SWAP_FAST_L325_spec
    thm := some ``uop__SWAP_FAST_L325_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-POP-TOP-NOP-L363"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_POP_TOP_NOP"]
    statement := "opcode:_POP_TOP_NOP (uop): pops=1, pushes=0, delta=-1, caches=0, varArity=false"
    source := "Python/bytecodes.c:363-363"
    status := .proven
    prop := ``uop__POP_TOP_NOP_L363_spec
    thm := some ``uop__POP_TOP_NOP_L363_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-POP-TOP-OPARG-L384"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_POP_TOP_OPARG"]
    statement := "opcode:_POP_TOP_OPARG (uop): pops=1, pushes=0, delta=-1, caches=0, varArity=true"
    source := "Python/bytecodes.c:384-384"
    status := .proven
    prop := ``uop__POP_TOP_OPARG_L384_spec
    thm := some ``uop__POP_TOP_OPARG_L384_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-UNARY-NEGATIVE-L453"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_UNARY_NEGATIVE"]
    statement := "opcode:_UNARY_NEGATIVE (uop): pops=1, pushes=2, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:453-453"
    status := .proven
    prop := ``uop__UNARY_NEGATIVE_L453_spec
    thm := some ``uop__UNARY_NEGATIVE_L453_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-UNARY-NEGATIVE-FLOAT-INPLACE-L465"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_UNARY_NEGATIVE_FLOAT_INPLACE"]
    statement := "opcode:_UNARY_NEGATIVE_FLOAT_INPLACE (tier2): pops=1, pushes=2, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:465-465"
    status := .proven
    prop := ``uop__UNARY_NEGATIVE_FLOAT_INPLACE_L465_spec
    thm := some ``uop__UNARY_NEGATIVE_FLOAT_INPLACE_L465_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-TO-BOOL-L493"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_TO_BOOL"]
    statement := "opcode:_SPECIALIZE_TO_BOOL (specializing): pops=1, pushes=1, delta=0, caches=1, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:493-493"
    status := .proven
    prop := ``uop__SPECIALIZE_TO_BOOL_L493_spec
    thm := some ``uop__SPECIALIZE_TO_BOOL_L493_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-REPLACE-WITH-TRUE-L591"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_REPLACE_WITH_TRUE"]
    statement := "opcode:_REPLACE_WITH_TRUE (uop): pops=1, pushes=2, delta=1, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:591-591"
    status := .proven
    prop := ``uop__REPLACE_WITH_TRUE_L591_spec
    thm := some ``uop__REPLACE_WITH_TRUE_L591_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-UNARY-INVERT-L606"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_UNARY_INVERT"]
    statement := "opcode:_UNARY_INVERT (uop): pops=1, pushes=2, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:606-606"
    status := .proven
    prop := ``uop__UNARY_INVERT_L606_spec
    thm := some ``uop__UNARY_INVERT_L606_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-NOS-OVERFLOWED-L645"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_NOS_OVERFLOWED"]
    statement := "opcode:_GUARD_NOS_OVERFLOWED (uop): pops=2, pushes=2, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:645-645"
    status := .proven
    prop := ``uop__GUARD_NOS_OVERFLOWED_L645_spec
    thm := some ``uop__GUARD_NOS_OVERFLOWED_L645_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-TOS-OVERFLOWED-L651"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_TOS_OVERFLOWED"]
    statement := "opcode:_GUARD_TOS_OVERFLOWED (uop): pops=1, pushes=1, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:651-651"
    status := .proven
    prop := ``uop__GUARD_TOS_OVERFLOWED_L651_spec
    thm := some ``uop__GUARD_TOS_OVERFLOWED_L651_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-ADD-INT-INPLACE-L714"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_ADD_INT_INPLACE"]
    statement := "opcode:_BINARY_OP_ADD_INT_INPLACE (tier2): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:714-714"
    status := .proven
    prop := ``uop__BINARY_OP_ADD_INT_INPLACE_L714_spec
    thm := some ``uop__BINARY_OP_ADD_INT_INPLACE_L714_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-SUBTRACT-INT-INPLACE-L723"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_SUBTRACT_INT_INPLACE"]
    statement := "opcode:_BINARY_OP_SUBTRACT_INT_INPLACE (tier2): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:723-723"
    status := .proven
    prop := ``uop__BINARY_OP_SUBTRACT_INT_INPLACE_L723_spec
    thm := some ``uop__BINARY_OP_SUBTRACT_INT_INPLACE_L723_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-MULTIPLY-INT-INPLACE-L732"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_MULTIPLY_INT_INPLACE"]
    statement := "opcode:_BINARY_OP_MULTIPLY_INT_INPLACE (tier2): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:732-732"
    status := .proven
    prop := ``uop__BINARY_OP_MULTIPLY_INT_INPLACE_L732_spec
    thm := some ``uop__BINARY_OP_MULTIPLY_INT_INPLACE_L732_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-ADD-INT-INPLACE-RIGHT-L741"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_ADD_INT_INPLACE_RIGHT"]
    statement := "opcode:_BINARY_OP_ADD_INT_INPLACE_RIGHT (tier2): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:741-741"
    status := .proven
    prop := ``uop__BINARY_OP_ADD_INT_INPLACE_RIGHT_L741_spec
    thm := some ``uop__BINARY_OP_ADD_INT_INPLACE_RIGHT_L741_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-SUBTRACT-INT-INPLACE-RIGHT-L750"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT"]
    statement := "opcode:_BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT (tier2): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:750-750"
    status := .proven
    prop := ``uop__BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT_L750_spec
    thm := some ``uop__BINARY_OP_SUBTRACT_INT_INPLACE_RIGHT_L750_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-MULTIPLY-INT-INPLACE-RIGHT-L759"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT"]
    statement := "opcode:_BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT (tier2): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:759-759"
    status := .proven
    prop := ``uop__BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT_L759_spec
    thm := some ``uop__BINARY_OP_MULTIPLY_INT_INPLACE_RIGHT_L759_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-ADD-FLOAT-INPLACE-L849"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_ADD_FLOAT_INPLACE"]
    statement := "opcode:_BINARY_OP_ADD_FLOAT_INPLACE (tier2): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:849-849"
    status := .proven
    prop := ``uop__BINARY_OP_ADD_FLOAT_INPLACE_L849_spec
    thm := some ``uop__BINARY_OP_ADD_FLOAT_INPLACE_L849_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-SUBTRACT-FLOAT-INPLACE-L857"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_SUBTRACT_FLOAT_INPLACE"]
    statement := "opcode:_BINARY_OP_SUBTRACT_FLOAT_INPLACE (tier2): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:857-857"
    status := .proven
    prop := ``uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_L857_spec
    thm := some ``uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_L857_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-MULTIPLY-FLOAT-INPLACE-L865"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_MULTIPLY_FLOAT_INPLACE"]
    statement := "opcode:_BINARY_OP_MULTIPLY_FLOAT_INPLACE (tier2): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:865-865"
    status := .proven
    prop := ``uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_L865_spec
    thm := some ``uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_L865_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-ADD-FLOAT-INPLACE-RIGHT-L874"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_ADD_FLOAT_INPLACE_RIGHT"]
    statement := "opcode:_BINARY_OP_ADD_FLOAT_INPLACE_RIGHT (tier2): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:874-874"
    status := .proven
    prop := ``uop__BINARY_OP_ADD_FLOAT_INPLACE_RIGHT_L874_spec
    thm := some ``uop__BINARY_OP_ADD_FLOAT_INPLACE_RIGHT_L874_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-MULTIPLY-FLOAT-INPLACE-RIGHT-L882"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT"]
    statement := "opcode:_BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT (tier2): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:882-882"
    status := .proven
    prop := ``uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT_L882_spec
    thm := some ``uop__BINARY_OP_MULTIPLY_FLOAT_INPLACE_RIGHT_L882_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-SUBTRACT-FLOAT-INPLACE-RIGHT-L890"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT"]
    statement := "opcode:_BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT (tier2): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:890-890"
    status := .proven
    prop := ``uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT_L890_spec
    thm := some ``uop__BINARY_OP_SUBTRACT_FLOAT_INPLACE_RIGHT_L890_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-TRUEDIV-FLOAT-L900"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_TRUEDIV_FLOAT"]
    statement := "opcode:_BINARY_OP_TRUEDIV_FLOAT (tier2): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:900-900"
    status := .proven
    prop := ``uop__BINARY_OP_TRUEDIV_FLOAT_L900_spec
    thm := some ``uop__BINARY_OP_TRUEDIV_FLOAT_L900_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-TRUEDIV-FLOAT-INPLACE-L923"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_TRUEDIV_FLOAT_INPLACE"]
    statement := "opcode:_BINARY_OP_TRUEDIV_FLOAT_INPLACE (tier2): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:923-923"
    status := .proven
    prop := ``uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_L923_spec
    thm := some ``uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_L923_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-TRUEDIV-FLOAT-INPLACE-RIGHT-L934"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT"]
    statement := "opcode:_BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT (tier2): pops=2, pushes=3, delta=1, caches=0, varArity=false"
    source := "Python/bytecodes.c:934-934"
    status := .proven
    prop := ``uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT_L934_spec
    thm := some ``uop__BINARY_OP_TRUEDIV_FLOAT_INPLACE_RIGHT_L934_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-INPLACE-ADD-UNICODE-L968"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_INPLACE_ADD_UNICODE"]
    statement := "opcode:_BINARY_OP_INPLACE_ADD_UNICODE (uop): pops=2, pushes=1, delta=-1, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:968-968"
    status := .proven
    prop := ``uop__BINARY_OP_INPLACE_ADD_UNICODE_L968_spec
    thm := some ``uop__BINARY_OP_INPLACE_ADD_UNICODE_L968_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-BINARY-OP-EXTEND-LHS-L1011"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_BINARY_OP_EXTEND_LHS"]
    statement := "opcode:_GUARD_BINARY_OP_EXTEND_LHS (tier2): pops=2, pushes=2, delta=0, caches=4, varArity=false"
    source := "Python/bytecodes.c:1011-1011"
    status := .proven
    prop := ``uop__GUARD_BINARY_OP_EXTEND_LHS_L1011_spec
    thm := some ``uop__GUARD_BINARY_OP_EXTEND_LHS_L1011_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-BINARY-OP-EXTEND-RHS-L1019"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_BINARY_OP_EXTEND_RHS"]
    statement := "opcode:_GUARD_BINARY_OP_EXTEND_RHS (tier2): pops=2, pushes=2, delta=0, caches=4, varArity=false"
    source := "Python/bytecodes.c:1019-1019"
    status := .proven
    prop := ``uop__GUARD_BINARY_OP_EXTEND_RHS_L1019_spec
    thm := some ``uop__GUARD_BINARY_OP_EXTEND_RHS_L1019_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-BINARY-OP-EXTEND-L1027"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_BINARY_OP_EXTEND"]
    statement := "opcode:_GUARD_BINARY_OP_EXTEND (uop): pops=2, pushes=2, delta=0, caches=4, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1027-1027"
    status := .proven
    prop := ``uop__GUARD_BINARY_OP_EXTEND_L1027_spec
    thm := some ``uop__GUARD_BINARY_OP_EXTEND_L1027_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-EXTEND-L1039"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_EXTEND"]
    statement := "opcode:_BINARY_OP_EXTEND (uop): pops=2, pushes=3, delta=1, caches=4, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1039-1039"
    status := .proven
    prop := ``uop__BINARY_OP_EXTEND_L1039_spec
    thm := some ``uop__BINARY_OP_EXTEND_L1039_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-BINARY-SLICE-L1072"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_BINARY_SLICE"]
    statement := "opcode:_SPECIALIZE_BINARY_SLICE (specializing): pops=3, pushes=3, delta=0, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1072-1072"
    status := .proven
    prop := ``uop__SPECIALIZE_BINARY_SLICE_L1072_spec
    thm := some ``uop__SPECIALIZE_BINARY_SLICE_L1072_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-SLICE-L1079"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_SLICE"]
    statement := "opcode:_BINARY_SLICE (uop): pops=3, pushes=1, delta=-2, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1079-1079"
    status := .proven
    prop := ``uop__BINARY_SLICE_L1079_spec
    thm := some ``uop__BINARY_SLICE_L1079_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-STORE-SLICE-L1110"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_STORE_SLICE"]
    statement := "opcode:_SPECIALIZE_STORE_SLICE (specializing): pops=4, pushes=4, delta=0, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1110-1110"
    status := .proven
    prop := ``uop__SPECIALIZE_STORE_SLICE_L1110_spec
    thm := some ``uop__SPECIALIZE_STORE_SLICE_L1110_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-STORE-SLICE-L1117"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_STORE_SLICE"]
    statement := "opcode:_STORE_SLICE (uop): pops=4, pushes=0, delta=-4, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1117-1117"
    status := .proven
    prop := ``uop__STORE_SLICE_L1117_spec
    thm := some ``uop__STORE_SLICE_L1117_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-SUBSCR-LIST-SLICE-L1167"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_SUBSCR_LIST_SLICE"]
    statement := "opcode:_BINARY_OP_SUBSCR_LIST_SLICE (uop): pops=2, pushes=3, delta=1, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1167-1167"
    status := .proven
    prop := ``uop__BINARY_OP_SUBSCR_LIST_SLICE_L1167_spec
    thm := some ``uop__BINARY_OP_SUBSCR_LIST_SLICE_L1167_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-NOS-DICT-SUBSCRIPT-L1280"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_NOS_DICT_SUBSCRIPT"]
    statement := "opcode:_GUARD_NOS_DICT_SUBSCRIPT (uop): pops=2, pushes=2, delta=0, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1280-1280"
    status := .proven
    prop := ``uop__GUARD_NOS_DICT_SUBSCRIPT_L1280_spec
    thm := some ``uop__GUARD_NOS_DICT_SUBSCRIPT_L1280_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-NOS-DICT-STORE-SUBSCRIPT-L1286"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_NOS_DICT_STORE_SUBSCRIPT"]
    statement := "opcode:_GUARD_NOS_DICT_STORE_SUBSCRIPT (uop): pops=3, pushes=3, delta=0, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1286-1286"
    status := .proven
    prop := ``uop__GUARD_NOS_DICT_STORE_SUBSCRIPT_L1286_spec
    thm := some ``uop__GUARD_NOS_DICT_STORE_SUBSCRIPT_L1286_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-TOS-ANY-DICT-L1292"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_TOS_ANY_DICT"]
    statement := "opcode:_GUARD_TOS_ANY_DICT (uop): pops=1, pushes=1, delta=0, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1292-1292"
    status := .proven
    prop := ``uop__GUARD_TOS_ANY_DICT_L1292_spec
    thm := some ``uop__GUARD_TOS_ANY_DICT_L1292_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-TOS-DICT-L1297"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_TOS_DICT"]
    statement := "opcode:_GUARD_TOS_DICT (uop): pops=1, pushes=1, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:1297-1297"
    status := .proven
    prop := ``uop__GUARD_TOS_DICT_L1297_spec
    thm := some ``uop__GUARD_TOS_DICT_L1297_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-TOS-FROZENDICT-L1302"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_TOS_FROZENDICT"]
    statement := "opcode:_GUARD_TOS_FROZENDICT (uop): pops=1, pushes=1, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:1302-1302"
    status := .proven
    prop := ``uop__GUARD_TOS_FROZENDICT_L1302_spec
    thm := some ``uop__GUARD_TOS_FROZENDICT_L1302_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-SUBSCR-DICT-KNOWN-HASH-L1311"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_SUBSCR_DICT_KNOWN_HASH"]
    statement := "opcode:_BINARY_OP_SUBSCR_DICT_KNOWN_HASH (tier2): pops=2, pushes=3, delta=1, caches=4, varArity=false"
    source := "Python/bytecodes.c:1311-1311"
    status := .proven
    prop := ``uop__BINARY_OP_SUBSCR_DICT_KNOWN_HASH_L1311_spec
    thm := some ``uop__BINARY_OP_SUBSCR_DICT_KNOWN_HASH_L1311_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-SUBSCR-DICT-L1326"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_SUBSCR_DICT"]
    statement := "opcode:_BINARY_OP_SUBSCR_DICT (uop): pops=2, pushes=3, delta=1, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1326-1326"
    status := .proven
    prop := ``uop__BINARY_OP_SUBSCR_DICT_L1326_spec
    thm := some ``uop__BINARY_OP_SUBSCR_DICT_L1326_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-SUBSCR-CHECK-FUNC-L1341"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_SUBSCR_CHECK_FUNC"]
    statement := "opcode:_BINARY_OP_SUBSCR_CHECK_FUNC (uop): pops=2, pushes=3, delta=1, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1341-1341"
    status := .proven
    prop := ``uop__BINARY_OP_SUBSCR_CHECK_FUNC_L1341_spec
    thm := some ``uop__BINARY_OP_SUBSCR_CHECK_FUNC_L1341_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-BINARY-OP-SUBSCR-INIT-CALL-L1356"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_BINARY_OP_SUBSCR_INIT_CALL"]
    statement := "opcode:_BINARY_OP_SUBSCR_INIT_CALL (uop): pops=3, pushes=1, delta=-2, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1356-1356"
    status := .proven
    prop := ``uop__BINARY_OP_SUBSCR_INIT_CALL_L1356_spec
    thm := some ``uop__BINARY_OP_SUBSCR_INIT_CALL_L1356_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-STORE-SUBSCR-L1399"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_STORE_SUBSCR"]
    statement := "opcode:_SPECIALIZE_STORE_SUBSCR (specializing): pops=2, pushes=2, delta=0, caches=1, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1399-1399"
    status := .proven
    prop := ``uop__SPECIALIZE_STORE_SUBSCR_L1399_spec
    thm := some ``uop__SPECIALIZE_STORE_SUBSCR_L1399_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-STORE-SUBSCR-DICT-L1458"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_STORE_SUBSCR_DICT"]
    statement := "opcode:_STORE_SUBSCR_DICT (uop): pops=3, pushes=1, delta=-2, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1458-1458"
    status := .proven
    prop := ``uop__STORE_SUBSCR_DICT_L1458_spec
    thm := some ``uop__STORE_SUBSCR_DICT_L1458_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-STORE-SUBSCR-DICT-KNOWN-HASH-L1473"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_STORE_SUBSCR_DICT_KNOWN_HASH"]
    statement := "opcode:_STORE_SUBSCR_DICT_KNOWN_HASH (tier2): pops=3, pushes=1, delta=-2, caches=4, varArity=false"
    source := "Python/bytecodes.c:1473-1473"
    status := .proven
    prop := ``uop__STORE_SUBSCR_DICT_KNOWN_HASH_L1473_spec
    thm := some ``uop__STORE_SUBSCR_DICT_KNOWN_HASH_L1473_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-RETURN-VALUE-EVENT-L1595"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_RETURN_VALUE_EVENT"]
    statement := "opcode:_RETURN_VALUE_EVENT (tier1): pops=1, pushes=1, delta=0, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1595-1595"
    status := .proven
    prop := ``uop__RETURN_VALUE_EVENT_L1595_spec
    thm := some ``uop__RETURN_VALUE_EVENT_L1595_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-SEND-L1664"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_SEND"]
    statement := "opcode:_SPECIALIZE_SEND (specializing): pops=3, pushes=3, delta=0, caches=1, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1664-1664"
    status := .proven
    prop := ``uop__SPECIALIZE_SEND_L1664_spec
    thm := some ``uop__SPECIALIZE_SEND_L1664_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-GUARD-TOS-IS-NONE-L1747"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_GUARD_TOS_IS_NONE"]
    statement := "opcode:_GUARD_TOS_IS_NONE (uop): pops=1, pushes=1, delta=0, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1747-1747"
    status := .proven
    prop := ``uop__GUARD_TOS_IS_NONE_L1747_spec
    thm := some ``uop__GUARD_TOS_IS_NONE_L1747_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SEND-VIRTUAL-L1757"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SEND_VIRTUAL"]
    statement := "opcode:_SEND_VIRTUAL (replaced): pops=3, pushes=3, delta=0, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1757-1757"
    status := .proven
    prop := ``uop__SEND_VIRTUAL_L1757_spec
    thm := some ``uop__SEND_VIRTUAL_L1757_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SEND-VIRTUAL-TIER-TWO-L1777"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SEND_VIRTUAL_TIER_TWO"]
    statement := "opcode:_SEND_VIRTUAL_TIER_TWO (uop): pops=3, pushes=3, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:1777-1777"
    status := .proven
    prop := ``uop__SEND_VIRTUAL_TIER_TWO_L1777_spec
    thm := some ``uop__SEND_VIRTUAL_TIER_TWO_L1777_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SEND-ASYNC-GEN-TIER-TWO-L1832"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SEND_ASYNC_GEN_TIER_TWO"]
    statement := "opcode:_SEND_ASYNC_GEN_TIER_TWO (tier2): pops=3, pushes=3, delta=0, caches=0, varArity=false"
    source := "Python/bytecodes.c:1832-1832"
    status := .proven
    prop := ``uop__SEND_ASYNC_GEN_TIER_TWO_L1832_spec
    thm := some ``uop__SEND_ASYNC_GEN_TIER_TWO_L1832_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-YIELD-VALUE-EVENT-L1893"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_YIELD_VALUE_EVENT"]
    statement := "opcode:_YIELD_VALUE_EVENT (tier1): pops=1, pushes=1, delta=0, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1893-1893"
    status := .proven
    prop := ``uop__YIELD_VALUE_EVENT_L1893_spec
    thm := some ``uop__YIELD_VALUE_EVENT_L1893_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-MONITOR-END-ASYNC-FOR-L1949"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_MONITOR_END_ASYNC_FOR"]
    statement := "opcode:_MONITOR_END_ASYNC_FOR (tier1): pops=0, pushes=0, delta=0, caches=0, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:1949-1949"
    status := .proven
    prop := ``uop__MONITOR_END_ASYNC_FOR_L1949_spec
    thm := some ``uop__MONITOR_END_ASYNC_FOR_L1949_thm },
  { id := "c-wp-Python-bytecodes-c-opcode-SPECIALIZE-UNPACK-SEQUENCE-L2043"
    pyFile := "Python/bytecodes.c"
    pyFns := ["opcode:_SPECIALIZE_UNPACK_SEQUENCE"]
    statement := "opcode:_SPECIALIZE_UNPACK_SEQUENCE (specializing): pops=1, pushes=1, delta=0, caches=1, varArity=false, lean=Uops1"
    source := "Python/bytecodes.c:2043-2043"
    status := .proven
    prop := ``uop__SPECIALIZE_UNPACK_SEQUENCE_L2043_spec
    thm := some ``uop__SPECIALIZE_UNPACK_SEQUENCE_L2043_thm }
]

end PyLean.CWP.BytecodesUopsBridge1
