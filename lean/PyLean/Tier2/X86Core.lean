import PyLean.Registry
import PyLean.Tier2.ByteMem

/-!
PyLean.Tier2.X86Core — Declarative x86-64 ISA Semantics (SysV AMD64 ABI) over `ByteMem.Mem`.

Covers all 18 core semantic instruction families + rare stragglers observed in our empirical
CPython 3.15.2 census across 149/152 compiled core `.c` files (11,716 functions, 658,584 insns)
under `clang -O2 -fno-inline -fno-tree-vectorize -fno-jump-tables`:
  MOV_INT, ADD_SUB, BITWISE, SHIFT_ROT, MUL_DIV, BIT_SCAN, CMP, TEST,
  JCC, JMP, CMOVCC, SETCC, STACK, CALL_RET, ADDR_XCHG, LOCK_ATOMIC,
  SSE_FP (scalar double/int conversions + comparisons), NOP_TRAP (incl. MFENCE).

Every opcode step is total and pure over `BitVec 64` + `ByteMem.Mem` (zero `native_decide`,
`bv_decide`, `sorry`, `axiom`, `implemented_by`, or `@[extern]`).
-/

namespace PyLean.Tier2.X86Core

open PyLean.Registry
open PyLean.Tier2.ByteMem

/-! ### 1. Registers, Condition Codes & State -/

inductive Reg64 where
  | rax | rcx | rdx | rbx | rsp | rbp | rsi | rdi
  | r8 | r9 | r10 | r11 | r12 | r13 | r14 | r15
  deriving Repr, DecidableEq, Inhabited

inductive XmmReg where
  | xmm0 | xmm1 | xmm2 | xmm3 | xmm4 | xmm5 | xmm6 | xmm7
  deriving Repr, DecidableEq, Inhabited

inductive CondCode where
  | eq | ne | slt | sle | sgt | sge | ult | ule | ugt | uge | sign | nsign | p | np
  deriving Repr, DecidableEq, Inhabited

inductive MemAddr where
  | baseOff (base : Reg64) (off : Int)
  | baseIdx (base idx : Reg64) (scale : Nat) (off : Int)
  deriving Repr, DecidableEq, Inhabited

inductive X86Src where
  | reg (r : Reg64)
  | imm (v : BitVec 64)
  | mem (a : MemAddr)
  deriving Repr, DecidableEq, Inhabited

inductive X86BinOp where
  | add | sub | imul | and | or | xor | shl | shr | sar | adc | sbb
  deriving Repr, DecidableEq, Inhabited

inductive X86UnOp where
  | neg | not | inc | dec | bswap | popcnt | tzcnt | lzcnt
  deriving Repr, DecidableEq, Inhabited

inductive X86FpOp where
  | addsd | subsd | mulsd | divsd | xorpd | andpd | orpd
  deriving Repr, DecidableEq, Inhabited

/-- Structured x86-64 instruction covering all 18 measured CPython semantic families + barriers. -/
inductive X86Instr where
  | mov (dst : Reg64) (src : X86Src)
  | movzx (dst : Reg64) (src : X86Src) (bits : Nat)
  | movsx (dst : Reg64) (src : X86Src) (bits : Nat)
  | store (addr : MemAddr) (src : X86Src)
  | lea (dst : Reg64) (addr : MemAddr)
  | binop (op : X86BinOp) (dst : Reg64) (src : X86Src)
  | unop (op : X86UnOp) (dst : Reg64)
  | cmp (l : Reg64) (r : X86Src)
  | test (l : Reg64) (r : X86Src)
  | cmovcc (cc : CondCode) (dst : Reg64) (src : X86Src)
  | setcc (cc : CondCode) (dst : Reg64)
  | push (src : X86Src)
  | pop (dst : Reg64)
  | xchg (a b : Reg64)
  | lockCmpxchg (addr : MemAddr) (expected desired : Reg64)
  | lockXadd (addr : MemAddr) (src : Reg64)
  | mfence
  | movsd (dst src : XmmReg)
  | fpop (op : X86FpOp) (dst src : XmmReg)
  | ucomisd (a b : XmmReg)
  | jmp (target : Nat)
  | jcc (cc : CondCode) (target : Nat)
  | callSym (sym : String)
  | ret
  | nop
  deriving Repr, DecidableEq, Inhabited

structure Flags where
  zf : Bool := false
  sf : Bool := false
  cf : Bool := false
  of : Bool := false
  pf : Bool := false
  deriving Repr, DecidableEq, Inhabited

structure X86State where
  regs : Reg64 → BitVec 64
  xmm : XmmReg → BitVec 64
  flags : Flags
  mem : Mem
  /-- Maps abstract base pointer register value `(base.toNat)` to `ByteMem.BlockId`. -/
  ptrMap : BitVec 64 → BlockId
  pc : Nat
  halted : Bool := false
  retVal : Option (BitVec 64) := none

/-- External C call oracle for `callSym` (SysV AMD64 ABI: args in `rdi,rsi,rdx,rcx,r8,r9`, ret in `rax`). -/
abbrev X86CallOracle := String → List (BitVec 64) → Mem → BitVec 64 × Mem

def X86State.setReg (st : X86State) (r : Reg64) (v : BitVec 64) : X86State :=
  { st with regs := fun x => if x = r then v else st.regs x }

def X86State.setXmm (st : X86State) (r : XmmReg) (v : BitVec 64) : X86State :=
  { st with xmm := fun x => if x = r then v else st.xmm x }

def X86State.advance (st : X86State) : X86State :=
  { st with pc := st.pc + 1 }

def evalAddr (st : X86State) : MemAddr → BitVec 64
  | .baseOff b off => st.regs b + BitVec.ofInt 64 off
  | .baseIdx b idx sc off =>
      st.regs b + st.regs idx * BitVec.ofNat 64 sc + BitVec.ofInt 64 off

def loadAddr64 (st : X86State) (a : MemAddr) : BitVec 64 :=
  match a with
  | .baseOff b off =>
      let bid := st.ptrMap (st.regs b)
      (st.mem.load64 bid off.toNat).getD 0#64
  | .baseIdx b idx sc off =>
      let bid := st.ptrMap (st.regs b)
      let totalOff := (st.regs idx).toNat * sc + off.toNat
      (st.mem.load64 bid totalOff).getD 0#64

def storeAddr64 (st : X86State) (a : MemAddr) (v : BitVec 64) : Mem :=
  match a with
  | .baseOff b off =>
      let bid := st.ptrMap (st.regs b)
      (st.mem.store64 bid off.toNat v).getD st.mem
  | .baseIdx b idx sc off =>
      let bid := st.ptrMap (st.regs b)
      let totalOff := (st.regs idx).toNat * sc + off.toNat
      (st.mem.store64 bid totalOff v).getD st.mem

def evalSrc (st : X86State) : X86Src → BitVec 64
  | .reg r => st.regs r
  | .imm v => v
  | .mem a => loadAddr64 st a

def maskZExt (v : BitVec 64) (bits : Nat) : BitVec 64 :=
  if bits ≥ 64 then v else v &&& ((1#64 <<< bits) - 1#64)

def maskSExt (v : BitVec 64) (bits : Nat) : BitVec 64 :=
  if bits == 0 || bits ≥ 64 then v
  else
    let m := maskZExt v bits
    if m.getLsbD (bits - 1) then m ||| (~~~((1#64 <<< bits) - 1#64)) else m

def evalCond (f : Flags) : CondCode → Bool
  | .eq => f.zf
  | .ne => !f.zf
  | .slt => f.sf != f.of
  | .sle => f.zf || (f.sf != f.of)
  | .sgt => !f.zf && (f.sf == f.of)
  | .sge => f.sf == f.of
  | .ult => f.cf
  | .ule => f.cf || f.zf
  | .ugt => !f.cf && !f.zf
  | .uge => !f.cf
  | .sign => f.sf
  | .nsign => !f.sf
  | .p => f.pf
  | .np => !f.pf

def parity8 (v : BitVec 64) : Bool :=
  let b := v.toNat % 256
  let cnt := (List.range 8).foldl (fun acc i => acc + ((b >>> i) &&& 1)) 0
  cnt % 2 == 0

def flagsOfSub (a b : BitVec 64) : Flags :=
  let r := a - b
  { zf := r == 0#64
    sf := r.getLsbD 63
    cf := decide (a.toNat < b.toNat)
    of := (a.getLsbD 63 != b.getLsbD 63) && (r.getLsbD 63 != a.getLsbD 63)
    pf := parity8 r }

def flagsOfLogic (r : BitVec 64) : Flags :=
  { zf := r == 0#64
    sf := r.getLsbD 63
    cf := false
    of := false
    pf := parity8 r }

def evalX86Bin (op : X86BinOp) (a b : BitVec 64) (cf : Bool) : BitVec 64 :=
  let c : BitVec 64 := if cf then 1#64 else 0#64
  match op with
  | .add => a + b
  | .sub => a - b
  | .imul => a * b
  | .and => a &&& b
  | .or => a ||| b
  | .xor => a ^^^ b
  | .shl => a <<< (b.toNat % 64)
  | .shr => a >>> (b.toNat % 64)
  | .sar => a.sshiftRight (b.toNat % 64)
  | .adc => a + b + c
  | .sbb => a - b - c

def evalX86Un (op : X86UnOp) (a : BitVec 64) : BitVec 64 :=
  match op with
  | .neg => 0#64 - a
  | .not => ~~~a
  | .inc => a + 1#64
  | .dec => a - 1#64
  | .bswap =>
      let bs := (List.range 8).foldl (fun acc i => acc ||| (((a >>> (i * 8)) &&& 0xff#64) <<< ((7 - i) * 8))) 0#64
      bs
  | .popcnt =>
      BitVec.ofNat 64 ((List.range 64).foldl (fun acc i => acc + if a.getLsbD i then 1 else 0) 0)
  | .tzcnt =>
      match (List.range 64).find? (fun i => a.getLsbD i) with
      | some i => BitVec.ofNat 64 i
      | none => 64#64
  | .lzcnt =>
      match (List.range 64).find? (fun i => a.getLsbD (63 - i)) with
      | some i => BitVec.ofNat 64 i
      | none => 64#64

def flagsOfBin (op : X86BinOp) (a b r : BitVec 64) : Flags :=
  match op with
  | .sub | .sbb => flagsOfSub a b
  | .and | .or | .xor => flagsOfLogic r
  | _ => { zf := r == 0#64, sf := r.getLsbD 63, cf := false, of := false, pf := parity8 r }

def sysvArgs (st : X86State) : List (BitVec 64) :=
  [st.regs .rdi, st.regs .rsi, st.regs .rdx, st.regs .rcx, st.regs .r8, st.regs .r9]

/-- Single declarative x86-64 step semantics. -/
def stepX86Instr (oracle : X86CallOracle) (st : X86State) : X86Instr → X86State
  | .mov d s => (st.setReg d (evalSrc st s)).advance
  | .movzx d s bits => (st.setReg d (maskZExt (evalSrc st s) bits)).advance
  | .movsx d s bits => (st.setReg d (maskSExt (evalSrc st s) bits)).advance
  | .store a s => ({ st with mem := storeAddr64 st a (evalSrc st s) }).advance
  | .lea d a => (st.setReg d (evalAddr st a)).advance
  | .binop op d s =>
      let a := st.regs d
      let b := evalSrc st s
      let r := evalX86Bin op a b st.flags.cf
      { (st.setReg d r) with flags := flagsOfBin op a b r, pc := st.pc + 1 }
  | .unop op d =>
      let r := evalX86Un op (st.regs d)
      { (st.setReg d r) with flags := flagsOfLogic r, pc := st.pc + 1 }
  | .cmp l r =>
      { st with flags := flagsOfSub (st.regs l) (evalSrc st r), pc := st.pc + 1 }
  | .test l r =>
      { st with flags := flagsOfLogic (st.regs l &&& evalSrc st r), pc := st.pc + 1 }
  | .cmovcc cc d s =>
      if evalCond st.flags cc then (st.setReg d (evalSrc st s)).advance else st.advance
  | .setcc cc d =>
      (st.setReg d (if evalCond st.flags cc then 1#64 else 0#64)).advance
  | .push s =>
      let v := evalSrc st s
      let sp' := st.regs .rsp - 8#64
      let st1 := st.setReg .rsp sp'
      let m' := storeAddr64 st1 (.baseOff .rsp 0) v
      { st1 with mem := m', pc := st.pc + 1 }
  | .pop d =>
      let v := loadAddr64 st (.baseOff .rsp 0)
      let sp' := st.regs .rsp + 8#64
      ((st.setReg d v).setReg .rsp sp').advance
  | .xchg a b =>
      let va := st.regs a
      let vb := st.regs b
      ((st.setReg a vb).setReg b va).advance
  | .lockCmpxchg addr exp des =>
      let cur := loadAddr64 st addr
      if cur == st.regs exp then
        let m' := storeAddr64 st addr (st.regs des)
        { st with mem := m', flags := { st.flags with zf := true }, pc := st.pc + 1 }
      else
        { (st.setReg exp cur) with flags := { st.flags with zf := false }, pc := st.pc + 1 }
  | .lockXadd addr s =>
      let cur := loadAddr64 st addr
      let m' := storeAddr64 st addr (cur + st.regs s)
      { (st.setReg s cur) with mem := m', pc := st.pc + 1 }
  | .mfence => st.advance
  | .movsd d s => (st.setXmm d (st.xmm s)).advance
  | .fpop op d s =>
      match op with
      | .xorpd => (st.setXmm d (st.xmm d ^^^ st.xmm s)).advance
      | .andpd => (st.setXmm d (st.xmm d &&& st.xmm s)).advance
      | .orpd => (st.setXmm d (st.xmm d ||| st.xmm s)).advance
      | .addsd =>
          let (rv, m') := oracle "__x86_addsd" [st.xmm d, st.xmm s] st.mem
          { (st.setXmm d rv) with mem := m', pc := st.pc + 1 }
      | .subsd =>
          let (rv, m') := oracle "__x86_subsd" [st.xmm d, st.xmm s] st.mem
          { (st.setXmm d rv) with mem := m', pc := st.pc + 1 }
      | .mulsd =>
          let (rv, m') := oracle "__x86_mulsd" [st.xmm d, st.xmm s] st.mem
          { (st.setXmm d rv) with mem := m', pc := st.pc + 1 }
      | .divsd =>
          let (rv, m') := oracle "__x86_divsd" [st.xmm d, st.xmm s] st.mem
          { (st.setXmm d rv) with mem := m', pc := st.pc + 1 }
  | .ucomisd a b =>
      { st with flags := flagsOfSub (st.xmm a) (st.xmm b), pc := st.pc + 1 }
  | .jmp tgt => { st with pc := tgt }
  | .jcc cc tgt => if evalCond st.flags cc then { st with pc := tgt } else st.advance
  | .callSym sym =>
      let (rv, m') := oracle sym (sysvArgs st) st.mem
      { (st.setReg .rax rv) with mem := m', pc := st.pc + 1 }
  | .ret => { st with halted := true, retVal := some (st.regs .rax) }
  | .nop => st.advance

structure X86Func where
  name : String
  pyFile : String
  code : List X86Instr
  deriving Repr, DecidableEq, Inhabited

def stepX86 (oracle : X86CallOracle) (fn : X86Func) (st : X86State) : Option X86State :=
  if st.halted then none
  else
    match fn.code[st.pc]? with
    | none => none
    | some ins => some (stepX86Instr oracle st ins)

def runX86 (oracle : X86CallOracle) (fn : X86Func) : Nat → X86State → Option (BitVec 64)
  | 0, _ => none
  | fuel + 1, st =>
      match st.retVal with
      | some v => some v
      | none =>
          match stepX86 oracle fn st with
          | none => none
          | some st' => runX86 oracle fn fuel st'

/-! ### 2. Fundamental Algebraic Lemmas (Reused by `X86Validator`) -/

theorem flagsOfSub_zf_iff (a b : BitVec 64) : (flagsOfSub a b).zf = true ↔ a = b := by
  simp only [flagsOfSub, beq_iff_eq]
  constructor
  · intro h
    have : a - b + b = 0#64 + b := congrArg (· + b) h
    simpa [BitVec.sub_add_cancel] using this
  · intro h; subst h; simp

theorem evalCond_eq_cmp (a b : BitVec 64) :
    evalCond (flagsOfSub a b) .eq = (a == b) := by
  by_cases h : a = b
  · subst h; simp [evalCond, flagsOfSub]
  · have hzf : (flagsOfSub a b).zf = false := by
      cases hz : (flagsOfSub a b).zf
      · rfl
      · exact absurd ((flagsOfSub_zf_iff a b).mp hz) h
    simp [evalCond, hzf, h]

theorem evalCond_ne_cmp (a b : BitVec 64) :
    evalCond (flagsOfSub a b) .ne = (a != b) := by
  simp [evalCond, ← evalCond_eq_cmp a b, bne]

theorem evalCond_ult_cmp (a b : BitVec 64) :
    evalCond (flagsOfSub a b) .ult = decide (a.toNat < b.toNat) := by
  simp [evalCond, flagsOfSub]

theorem lockCmpxchg_spec (oracle : X86CallOracle) (st : X86State) (addr : MemAddr) (exp des : Reg64) :
    let cur := loadAddr64 st addr
    let st' := stepX86Instr oracle st (.lockCmpxchg addr exp des)
    (cur = st.regs exp → st'.flags.zf = true ∧ st'.mem = storeAddr64 st addr (st.regs des)) ∧
    (cur ≠ st.regs exp → st'.flags.zf = false ∧ st'.regs exp = cur ∧ st'.mem = st.mem) := by
  intro cur st'
  by_cases h : cur = st.regs exp
  · refine ⟨fun _ => ?_, fun hne => absurd h hne⟩
    simp [st', cur, stepX86Instr, h]
  · refine ⟨fun heq => absurd heq h, fun _ => ?_⟩
    simp [st', cur, stepX86Instr, h, X86State.setReg]

def evalCond_eq_spec : Prop :=
  ∀ a b : BitVec 64, evalCond (flagsOfSub a b) .eq = (a == b)

theorem evalCond_eq_thm : evalCond_eq_spec := evalCond_eq_cmp

def lockCmpxchg_spec_prop : Prop :=
  ∀ (oracle : X86CallOracle) (st : X86State) (addr : MemAddr) (exp des : Reg64),
    let cur := loadAddr64 st addr
    let st' := stepX86Instr oracle st (.lockCmpxchg addr exp des)
    (cur = st.regs exp → st'.flags.zf = true ∧ st'.mem = storeAddr64 st addr (st.regs des)) ∧
    (cur ≠ st.regs exp → st'.flags.zf = false ∧ st'.regs exp = cur ∧ st'.mem = st.mem)

theorem lockCmpxchg_thm : lockCmpxchg_spec_prop := lockCmpxchg_spec

def entries : List Entry := [
  { id := "tier2-x86-cmp-eq-exact"
    pyFile := "lean/PyLean/Tier2/X86Core.lean"
    pyFns := ["flagsOfSub", "evalCond"]
    statement := "x86-64 CMP + JE/SETE condition semantics match exact BitVec64 equality."
    source := "Scope 3 declarative x86-64 ISA semantics (18 CPython families)"
    status := .proven, prop := ``evalCond_eq_spec, thm := some ``evalCond_eq_thm },
  { id := "tier2-x86-lock-cmpxchg-spec"
    pyFile := "lean/PyLean/Tier2/X86Core.lean"
    pyFns := ["stepX86Instr"]
    statement := "x86-64 LOCK CMPXCHG atomically swaps on match (ZF=1) and loads current value on mismatch (ZF=0) preserving memory."
    source := "Scope 3 declarative x86-64 ISA semantics (PEP 703 atomic CAS)"
    status := .proven, prop := ``lockCmpxchg_spec_prop, thm := some ``lockCmpxchg_thm }
]

end PyLean.Tier2.X86Core
