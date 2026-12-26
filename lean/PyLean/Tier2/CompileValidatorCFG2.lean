import PyLean.Registry
import PyLean.Tier2.CompileValidatorCFG2Blocks

/-!
PyLean.Tier2.CompileValidatorCFG2 — Public facade and registered Tier 2 properties
for the 82-opcode closed CFG basic-block translation validator.

Re-exports:
  * `CompileValidatorCFG2IR`     (`CondKind2`, `CfgOp2`, `CfgTerm2`, `CfgBlock2`, `CfgProg2`)
  * `CompileValidatorCFG2Core`   (`checkCfgOp2`, `checkCfgOps2`, `checkCfgTerm2`, `checkCfgCompile2`)
  * `CompileValidatorCFG2Sound1` (`SameFrameMeta2`, `CfgOp2Step1`, `checkCfgOp2_sound1`)
  * `CompileValidatorCFG2Sound2` (`CfgOp2Step2`, `CfgOp2Step`, `checkCfgOp2_sound2`, `checkCfgOp2_sound`)
  * `CompileValidatorCFG2Blocks` (`CfgOps2Step`, `checkCfgOps2_sound`, `checkCfgTerm2_sound`, `checkCfgCompile2_sound`)
-/

namespace PyLean.Tier2.CompileValidatorCFG2

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.WP

def cfg2OpSound_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (n : Nat) (c : Code) (pc pc' : Nat) (op : CfgOp2) (s s' : St),
    P[s.regs.frame.code]? = some c → s.regs.next = pc →
    checkCfgOp2 c pc op = some pc' → CfgOp2Step P om n c pc op s s' →
    pc' = pc + op.stride ∧ s'.regs.next = pc' ∧ SameFrameMeta2 s s' ∧
      runLoop P om (n + 1) s = runLoop P om n s'
theorem cfg2OpSound_thm : cfg2OpSound_spec := checkCfgOp2_sound

def cfg2OpsSound_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (n : Nat) (c : Code) (pc pc' : Nat) (ops : List CfgOp2) (s s' : St),
    P[s.regs.frame.code]? = some c → s.regs.next = pc →
    checkCfgOps2 c pc ops = some pc' → CfgOps2Step P om c n pc ops s s' →
    s'.regs.next = pc' ∧ SameFrameMeta2 s s' ∧
      runLoop P om (n + ops.length) s = runLoop P om n s'
theorem cfg2OpsSound_thm : cfg2OpsSound_spec := checkCfgOps2_sound

def cfg2CompileSound_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (n : Nat) (c : Code) (prog : CfgProg2) (s : St),
    P[s.regs.frame.code]? = some c → s.regs.next = 0 → s.regs.rt.pendingExc = .null →
    checkCfgCompile2 c prog = true →
    ∃ (arg : Nat) (s1 : St),
      c.instrs[0]? = some { op := .RESUME, arg := arg } ∧
      SameFrameMeta2 s s1 ∧ s1.regs.next = 2 ∧ s1.stack = s.stack ∧ s1.regs.rt = s.regs.rt ∧
      runLoop P om (n + 1) s = runLoop P om n s1 ∧
      (2, 0) ∈ blockDepthTable prog.blocks ∧
      (∀ b ∈ prog.blocks, ∃ endPc endD,
        checkCfgOps2 c b.entryPc b.ops = some endPc ∧
        checkStackOps b.entryDepth b.ops = some endD ∧
        checkCfgTerm2 c endPc b.term = some () ∧
        (∀ t ∈ b.term.targets, ∃ dt, (t, dt) ∈ blockDepthTable prog.blocks))
theorem cfg2CompileSound_thm : cfg2CompileSound_spec := checkCfgCompile2_sound

def entries : List Entry := [
  { id := "t2-compile-cfg2-op-sound"
    pyFile := "Python/compile.c"
    pyFns := ["checkCfgOp2_sound"]
    statement := "Unified soundness of all 70 straight-line CfgOp2 validators (82 total opcodes with terminators/prologue) against runLoop"
    source := "lean/PyLean/Tier2/CompileValidatorCFG2.lean"
    status := .proven
    prop := ``cfg2OpSound_spec
    thm := some ``cfg2OpSound_thm },
  { id := "t2-compile-cfg2-ops-sound"
    pyFile := "Python/compile.c"
    pyFns := ["checkCfgOps2_sound"]
    statement := "Compositional soundness of sequential CfgOp2 basic-block instruction lists against runLoop"
    source := "lean/PyLean/Tier2/CompileValidatorCFG2.lean"
    status := .proven
    prop := ``cfg2OpsSound_spec
    thm := some ``cfg2OpsSound_thm },
  { id := "t2-compile-cfg2-compile-sound"
    pyFile := "Python/compile.c"
    pyFns := ["checkCfgCompile2_sound"]
    statement := "End-to-end soundness of checkCfgCompile2 linking RESUME entry, closed CFG edges, static stack depths, and runLoop execution"
    source := "lean/PyLean/Tier2/CompileValidatorCFG2.lean"
    status := .proven
    prop := ``cfg2CompileSound_spec
    thm := some ``cfg2CompileSound_thm }
]

end PyLean.Tier2.CompileValidatorCFG2
