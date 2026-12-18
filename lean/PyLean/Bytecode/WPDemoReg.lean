import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.TryExceptDemo

/-!
Registry entries (`17` entries covering `stat`, `colorsys`, `posixpath`, `fnmatch`, `getopt`,
`_pyio.FileIO`, and `genericpath`) linking the certified CPython 3.15.2 bytecode WP theorems
in `PyLean.Bytecode.WPDemo` and `PyLean.Bytecode.TryExceptDemo` to `coverage/registry.tsv`
and `coverage/methods/*.tsv`.
-/

namespace PyLean.Bytecode.WPDemoReg

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP
open PyLean.Bytecode.WPDemoData
open PyLean.Bytecode.TryExceptDemoData
open PyLean.Bytecode.WPDemo hiding trampolineCode
open PyLean.Bytecode.TryExceptDemo hiding trampolineCode

/-! ## Registered zero-argument `Prop` specifications and proofs -/

def StatSImodeSpec : Prop :=
  (∀ P om f rt rt1 mode res,
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some stat_S_IMODE_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some mode →
    (∀ ctx, om.binaryOp ctx 1 mode (.int 4095)
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok res rt1) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 6) f none rt =
        .ok res { rt1 with pyRecursionRemaining := rt1.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt rt1 mode ev,
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some stat_S_IMODE_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some mode →
    (∀ ctx, om.binaryOp ctx 1 mode (.int 4095)
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .error (.exc ev) rt1) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 4) f none rt =
        .error (.exc ev) (excFinalRt P { f with instrPtr := 4 } ev rt1))

theorem statSImodeSpec_proven : StatSImodeSpec :=
  ⟨fun P om f rt rt1 mode res htr hc hptr hstk hown hrec hpend hf0 hbin =>
      stat_S_IMODE_wp P om f rt rt1 mode res htr hc hptr hstk hown hrec hpend hf0 hbin,
   fun P om f rt rt1 mode ev htr hc hptr hstk hown hrec hpend hf0 hbin =>
      stat_S_IMODE_err_wp P om f rt rt1 mode ev htr hc hptr hstk hown hrec hpend hf0 hbin⟩

def StatSIfmtSpec : Prop :=
  ∀ P om f rt rt1 mode res,
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some stat_S_IFMT_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some mode →
    (∀ ctx, om.binaryOp ctx 1 mode (.int 61440)
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok res rt1) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 6) f none rt =
        .ok res { rt1 with pyRecursionRemaining := rt1.pyRecursionRemaining + 1 }

theorem statSIfmtSpec_proven : StatSIfmtSpec :=
  stat_S_IFMT_wp

def StatSIsdirSpec : Prop :=
  ∀ P om f rt rt1 rt2 fa fn mode ifmtVal sIfdirVal res,
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some stat_S_ISDIR_code →
    P[fn.code]? = some stat_S_IFMT_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    1 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some mode →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "S_IFMT" r = .ok (.ref fa) r) →
    rt.heap[fa]? = some (.func fn) →
    (∀ ctx, om.binaryOp ctx 1 mode (.int 61440)
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 2 } = .ok ifmtVal rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt1 with pyRecursionRemaining := rt1.pyRecursionRemaining + 1 } →
      loadGlobal e "S_IFDIR" r = .ok sIfdirVal r) →
    (∀ ctx, evalCompareOp om ctx 72 ifmtVal sIfdirVal
      { rt1 with pyRecursionRemaining := rt1.pyRecursionRemaining + 1 } = .ok res rt2) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 13) f none rt =
        .ok res { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 }

theorem statSIsdirSpec_proven : StatSIsdirSpec :=
  stat_S_ISDIR_wp

def StatSIsdoorSpec : Prop :=
  ∀ P om f rt,
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some stat_S_ISDOOR_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 4) f none rt = .ok (.bool false) rt

theorem statSIsdoorSpec_proven : StatSIsdoorSpec :=
  stat_S_ISDOOR_wp

def ColorsysRgbToYiqSpec : Prop :=
  ∀ P om f rt r g b y i q t1 t2 t3 t4 t5 t6 t7 t8 t9 t10 t11 t12
      r1 r2 r3 r4 r5 r6 r7 r8 r9 r10 r11 r12 r13 r14 r15,
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some colorsys_rgb_to_yiq_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast = #[r, g, b, .null, .null, .null] →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4599075939470750515)) r
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok t1 r1) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4603489467105573601)) g r1 = .ok t2 r2) →
    (∀ ctx, om.binaryOp ctx 0 t1 t2 r2 = .ok t3 r3) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4592590756007337001)) b r3 = .ok t4 r4) →
    (∀ ctx, om.binaryOp ctx 0 t3 t4 r4 = .ok y r5) →
    (∀ ctx, om.binaryOp ctx 10 r y r5 = .ok t5 r6) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4604840546993784750)) t5 r6 = .ok t6 r7) →
    (∀ ctx, om.binaryOp ctx 10 b y r7 = .ok t7 r8) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4598535507515466056)) t7 r8 = .ok t8 r9) →
    (∀ ctx, om.binaryOp ctx 10 t6 t8 r9 = .ok i r10) →
    (∀ ctx, om.binaryOp ctx 10 r y r10 = .ok t9 r11) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602318531202457272)) t9 r11 = .ok t10 r12) →
    (∀ ctx, om.binaryOp ctx 10 b y r12 = .ok t11 r13) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4601057523306793533)) t11 r13 = .ok t12 r14) →
    (∀ ctx, om.binaryOp ctx 0 t10 t12 r14 = .ok q r15) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 38) f none rt =
        .ok (.ref r15.heap.size)
          { r15 with
            heap := r15.heap.push (.tuple #[y, i, q])
            pyRecursionRemaining := r15.pyRecursionRemaining + 1 }

theorem colorsysRgbToYiqSpec_proven : ColorsysRgbToYiqSpec :=
  colorsys_rgb_to_yiq_wp

def ColorsysVSpec : Prop :=
  ∀ P om f rt m1 m2 hue hueMod oneSixth twoThird res r1 rOut k,
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some colorsys_v_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast = #[m1, m2, hue] →
    (∀ ctx, om.binaryOp ctx 6 hue (.float (UInt64.ofNat 4607182418800017408))
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok hueMod r1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = r1 → loadGlobal e "ONE_SIXTH" r = .ok oneSixth r) →
    ColorsysVCase om f m1 m2 hueMod oneSixth twoThird r1 res rOut k →
    ∀ fuel : Nat,
      evalFrame P om (fuel + k) f none rt =
        .ok res { rOut with pyRecursionRemaining := rOut.pyRecursionRemaining + 1 }

theorem colorsysVSpec_proven : ColorsysVSpec :=
  colorsys_v_wp

def ColorsysYiqToRgbSpec : Prop :=
  ∀ P om f rt y i q t1 t2 t3 r0 t4 t5 t6 g0 t7 t8 t9 b0
      r1 r2 r3 r4 r5 r6 r7 r8 r9 r10 r11 r12 lowR lowG lowB hiR hiG hiB rc1 rc2 rc3 rc4 rc5 rc6,
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some colorsys_yiq_to_rgb_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast = #[y, i, q, .null, .null, .null] →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4606703976345377586)) i
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok t1 r1) →
    (∀ ctx, om.binaryOp ctx 0 y t1 r1 = .ok t2 r2) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4603791717925830846)) q r2 = .ok t3 r3) →
    (∀ ctx, om.binaryOp ctx 0 t2 t3 r3 = .ok r0 r4) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4598621754083818298)) i r4 = .ok t4 r5) →
    (∀ ctx, om.binaryOp ctx 10 y t4 r5 = .ok t5 r6) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4603901015759978483)) q r6 = .ok t6 r7) →
    (∀ ctx, om.binaryOp ctx 10 t5 t6 r7 = .ok g0 r8) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4607671262177584182)) i r8 = .ok t7 r9) →
    (∀ ctx, om.binaryOp ctx 10 y t7 r9 = .ok t8 r10) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4610375502138591871)) q r10 = .ok t9 r11) →
    (∀ ctx, om.binaryOp ctx 0 t8 t9 r11 = .ok b0 r12) →
    (∀ ctx, evalCompareOp om ctx 18 r0 (.float (UInt64.ofNat 0)) r12 = .ok (.bool lowR) rc1) →
    (∀ ctx, evalCompareOp om ctx 18 g0 (.float (UInt64.ofNat 0)) rc1 = .ok (.bool lowG) rc2) →
    (∀ ctx, evalCompareOp om ctx 18 b0 (.float (UInt64.ofNat 0)) rc2 = .ok (.bool lowB) rc3) →
    (∀ ctx, evalCompareOp om ctx 148 (if lowR then .float (UInt64.ofNat 0) else r0)
      (.float (UInt64.ofNat 4607182418800017408)) rc3 = .ok (.bool hiR) rc4) →
    (∀ ctx, evalCompareOp om ctx 148 (if lowG then .float (UInt64.ofNat 0) else g0)
      (.float (UInt64.ofNat 4607182418800017408)) rc4 = .ok (.bool hiG) rc5) →
    (∀ ctx, evalCompareOp om ctx 148 (if lowB then .float (UInt64.ofNat 0) else b0)
      (.float (UInt64.ofNat 4607182418800017408)) rc5 = .ok (.bool hiB) rc6) →
    let rFinal := if hiR then .float (UInt64.ofNat 4607182418800017408)
                  else if lowR then .float (UInt64.ofNat 0) else r0
    let gFinal := if hiG then .float (UInt64.ofNat 4607182418800017408)
                  else if lowG then .float (UInt64.ofNat 0) else g0
    let bFinal := if hiB then .float (UInt64.ofNat 4607182418800017408)
                  else if lowB then .float (UInt64.ofNat 0) else b0
    let totalFuel (fuel : Nat) :=
      fuel + 36 +
        (if lowR then 6 else 4) + (if lowG then 6 else 4) + (if lowB then 6 else 4) +
        (if hiR then 6 else 4) + (if hiG then 6 else 4) + (if hiB then 6 else 4)
    ∀ fuel : Nat,
      evalFrame P om (totalFuel fuel) f none rt =
        .ok (.ref rc6.heap.size)
          { rc6 with
            heap := rc6.heap.push (.tuple #[rFinal, gFinal, bFinal])
            pyRecursionRemaining := rc6.pyRecursionRemaining + 1 }

theorem colorsysYiqToRgbSpec_proven : ColorsysYiqToRgbSpec :=
  colorsys_yiq_to_rgb_wp

def PosixpathGetSepSpec : Prop :=
  (∀ P om f rt rt1 rt2 path isinstanceFn bytesCls isBytesVal,
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some posixpath_get_sep_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some path →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "isinstance" r = .ok isinstanceFn r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "bytes" r = .ok bytesCls r) →
    methodParts isinstanceFn { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok none { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
    isFunction isinstanceFn { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok false { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
    (∀ ctx, om.call ctx isinstanceFn [path, bytesCls] []
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok isBytesVal rt1) →
    rt1.pendingExc = .null →
    (∀ ctx, om.isTrue ctx isBytesVal rt1 = .ok true rt2) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 10) f none rt =
        .ok (.bytes [47]) { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt rt1 rt2 path isinstanceFn bytesCls isBytesVal,
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some posixpath_get_sep_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some path →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "isinstance" r = .ok isinstanceFn r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "bytes" r = .ok bytesCls r) →
    methodParts isinstanceFn { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok none { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
    isFunction isinstanceFn { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok false { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
    (∀ ctx, om.call ctx isinstanceFn [path, bytesCls] []
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok isBytesVal rt1) →
    rt1.pendingExc = .null →
    (∀ ctx, om.isTrue ctx isBytesVal rt1 = .ok false rt2) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 10) f none rt =
        .ok (.str "/") { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 })

theorem posixpathGetSepSpec_proven : PosixpathGetSepSpec :=
  ⟨fun P om f rt rt1 rt2 path isinstanceFn bytesCls isBytesVal htr hc hptr hstk hown hrec hpend hf0 hgIs hgBytes hnm hnf hcall hp1 htb =>
      posixpath_get_sep_bytes_wp P om f rt rt1 rt2 path isinstanceFn bytesCls isBytesVal htr hc hptr hstk hown hrec hpend hf0 hgIs hgBytes hnm hnf hcall hp1 htb,
   fun P om f rt rt1 rt2 path isinstanceFn bytesCls isBytesVal htr hc hptr hstk hown hrec hpend hf0 hgIs hgBytes hnm hnf hcall hp1 htb =>
      posixpath_get_sep_str_wp P om f rt rt1 rt2 path isinstanceFn bytesCls isBytesVal htr hc hptr hstk hown hrec hpend hf0 hgIs hgBytes hnm hnf hcall hp1 htb⟩

def FnmatchFnmatchcaseSpec : Prop :=
  ∀ P om f rt rt1 rt2 name pat compilePatFn matchFn matchRes,
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some fnmatch_fnmatchcase_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast = #[name, pat, .null] →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "_compile_pattern" r = .ok compilePatFn r) →
    methodParts compilePatFn { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok none { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
    isFunction compilePatFn { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok false { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
    (∀ ctx, om.call ctx compilePatFn [pat] []
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok matchFn rt1) →
    rt1.pendingExc = .null →
    methodParts matchFn rt1 = .ok none rt1 →
    isFunction matchFn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx matchFn [name] [] rt1 = .ok matchRes rt2) →
    rt2.pendingExc = .null →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 13) f none rt =
        .ok (.bool (!pyIs rt2 matchRes .none))
          { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 }

theorem fnmatchFnmatchcaseSpec_proven : FnmatchFnmatchcaseSpec :=
  fnmatch_fnmatchcase_wp

def GetoptErrorStrSpec : Prop :=
  (∀ P om f rt rt1 self msg,
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some getopt_error_str_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some self →
    (∀ ctx, om.getAttr ctx self "msg"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok msg rt1) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 5) f none rt =
        .ok msg { rt1 with pyRecursionRemaining := rt1.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt rt1 self ev,
    P[f.code]? = some getopt_error_str_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some self →
    (∀ ctx, om.getAttr ctx self "msg"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .error (.exc ev) rt1) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 3) f none rt =
        .error (.exc ev) (excFinalRt P { f with instrPtr := 3 } ev rt1))

theorem getoptErrorStrSpec_proven : GetoptErrorStrSpec :=
  ⟨fun P om f rt rt1 self msg htr hc hptr hstk hown hrec hpend hf0 hattr =>
      getopt_error_str_wp P om f rt rt1 self msg htr hc hptr hstk hown hrec hpend hf0 hattr,
   fun P om f rt rt1 self ev hc hptr hstk hown hrec hpend hf0 hattr =>
      getopt_error_str_err_wp P om f rt rt1 self ev hc hptr hstk hown hrec hpend hf0 hattr⟩

def PyioFileioCheckReadableSpec : Prop :=
  (∀ P om f rt rt1 rt2 self readableVal,
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some pyio_checkReadable_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some self →
    (∀ ctx, om.getAttr ctx self "_readable"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok readableVal rt1) →
    (∀ ctx, om.isTrue ctx readableVal rt1 = .ok true rt2) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 8) f none rt =
        .ok .none { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt rt1 rt2 rt3 rt4 self readableVal unsupOp excObj ev,
    P[f.code]? = some pyio_checkReadable_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some self →
    (∀ ctx, om.getAttr ctx self "_readable"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok readableVal rt1) →
    (∀ ctx, om.isTrue ctx readableVal rt1 = .ok false rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt2 → loadGlobal e "UnsupportedOperation" r = .ok unsupOp r) →
    methodParts unsupOp rt2 = .ok none rt2 →
    isFunction unsupOp rt2 = .ok false rt2 →
    (∀ ctx, om.call ctx unsupOp [.str "File not open for reading"] [] rt2 = .ok excObj rt3) →
    rt3.pendingExc = .null →
    (∀ ctx, doRaise om ctx excObj .null rt3 = .error (.exc ev) rt4) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 9) f none rt =
        .error (.exc ev) (excFinalRt P { f with instrPtr := 30 } ev rt4))

theorem pyioFileioCheckReadableSpec_proven : PyioFileioCheckReadableSpec :=
  ⟨fun P om f rt rt1 rt2 self readableVal htr hc hptr hstk hown hrec hpend hf0 hattr htb =>
      pyio_checkReadable_ok_wp P om f rt rt1 rt2 self readableVal htr hc hptr hstk hown hrec hpend hf0 hattr htb,
   fun P om f rt rt1 rt2 rt3 rt4 self readableVal unsupOp excObj ev hc hptr hstk hown hrec hpend hf0 hattr htb hgU hnm hnf hcall hp3 hraise =>
      pyio_checkReadable_err_wp P om f rt rt1 rt2 rt3 rt4 self readableVal unsupOp excObj ev hc hptr hstk hown hrec hpend hf0 hattr htb hgU hnm hnf hcall hp3 hraise⟩

def PyioFileioCheckWritableSpec : Prop :=
  (∀ P om f rt rt1 rt2 self writableVal,
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some pyio_checkWritable_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some self →
    (∀ ctx, om.getAttr ctx self "_writable"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok writableVal rt1) →
    (∀ ctx, om.isTrue ctx writableVal rt1 = .ok true rt2) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 8) f none rt =
        .ok .none { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt rt1 rt2 rt3 rt4 self writableVal unsupOp excObj ev,
    P[f.code]? = some pyio_checkWritable_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some self →
    (∀ ctx, om.getAttr ctx self "_writable"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok writableVal rt1) →
    (∀ ctx, om.isTrue ctx writableVal rt1 = .ok false rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt2 → loadGlobal e "UnsupportedOperation" r = .ok unsupOp r) →
    methodParts unsupOp rt2 = .ok none rt2 →
    isFunction unsupOp rt2 = .ok false rt2 →
    (∀ ctx, om.call ctx unsupOp [.str "File not open for writing"] [] rt2 = .ok excObj rt3) →
    rt3.pendingExc = .null →
    (∀ ctx, doRaise om ctx excObj .null rt3 = .error (.exc ev) rt4) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 9) f none rt =
        .error (.exc ev) (excFinalRt P { f with instrPtr := 30 } ev rt4))

theorem pyioFileioCheckWritableSpec_proven : PyioFileioCheckWritableSpec :=
  ⟨fun P om f rt rt1 rt2 self writableVal htr hc hptr hstk hown hrec hpend hf0 hattr htb =>
      pyio_checkWritable_ok_wp P om f rt rt1 rt2 self writableVal htr hc hptr hstk hown hrec hpend hf0 hattr htb,
   fun P om f rt rt1 rt2 rt3 rt4 self writableVal unsupOp excObj ev hc hptr hstk hown hrec hpend hf0 hattr htb hgU hnm hnf hcall hp3 hraise =>
      pyio_checkWritable_err_wp P om f rt rt1 rt2 rt3 rt4 self writableVal unsupOp excObj ev hc hptr hstk hown hrec hpend hf0 hattr htb hgU hnm hnf hcall hp3 hraise⟩

def GenericpathExistsSpec : Prop :=
  (∀ P om f rt rt1 rt2 path osMod statFn stVal,
    P[0]? = some TryExceptDemo.trampolineCode →
    P[f.code]? = some genericpath_exists_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some path →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r) →
    (∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1) →
    methodParts statFn rt1 = .ok none rt1 →
    isFunction statFn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx statFn [path] [] rt1 = .ok stVal rt2) →
    rt2.pendingExc = .null →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 11) f none rt =
        .ok (.bool true) { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt rt1 rt2 rt3 rt4 path osMod statFn ev osErrCls valErrCls,
    P[0]? = some TryExceptDemo.trampolineCode →
    P[f.code]? = some genericpath_exists_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some path →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r) →
    (∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1) →
    methodParts statFn rt1 = .ok none rt1 →
    isFunction statFn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx statFn [path] [] rt1 = .error (.exc ev) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2);
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls]) } = .ok () rt3) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2);
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok true rt4) →
    let tbRt := tracebackHere P { f with instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 18) f none rt =
        .ok (.bool false) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt rt1 rt2 rt3 rt4 path osMod statFn ev osErrCls valErrCls,
    P[f.code]? = some genericpath_exists_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some path →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r) →
    (∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1) →
    methodParts statFn rt1 = .ok none rt1 →
    isFunction statFn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx statFn [path] [] rt1 = .error (.exc ev) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2);
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls]) } = .ok () rt3) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2);
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok false rt4) →
    let tbRt := tracebackHere P { f with instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 17) f none rt =
        .error (.exc ev) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 })

theorem genericpathExistsSpec_proven : GenericpathExistsSpec :=
  ⟨fun P om f rt rt1 rt2 path osMod statFn stVal htr hc hptr hstk hown hrec hpend hf0 hgO hat hnm hnf hcall hp2 =>
      genericpath_exists_wp P om f rt rt1 rt2 path osMod statFn stVal htr hc hptr hstk hown hrec hpend hf0 hgO hat hnm hnf hcall hp2,
   fun P om f rt rt1 rt2 rt3 rt4 path osMod statFn ev osE valE htr hc hptr hstk hown hrec hpend hf0 hgO hat hnm hnf hcall hgE hgV hval hm =>
      genericpath_exists_caught_wp P om f rt rt1 rt2 rt3 rt4 path osMod statFn ev osE valE htr hc hptr hstk hown hrec hpend hf0 hgO hat hnm hnf hcall hgE hgV hval hm,
   fun P om f rt rt1 rt2 rt3 rt4 path osMod statFn ev osE valE hc hptr hstk hown hrec hpend hf0 hgO hat hnm hnf hcall hgE hgV hval hm =>
      genericpath_exists_reraise_wp P om f rt rt1 rt2 rt3 rt4 path osMod statFn ev osE valE hc hptr hstk hown hrec hpend hf0 hgO hat hnm hnf hcall hgE hgV hval hm⟩

def GenericpathLexistsSpec : Prop :=
  (∀ P om f rt rt1 rt2 path osMod lstatFn stVal,
    P[0]? = some TryExceptDemo.trampolineCode →
    P[f.code]? = some genericpath_lexists_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some path →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r) →
    (∀ ctx, om.getAttr ctx osMod "lstat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok lstatFn rt1) →
    methodParts lstatFn rt1 = .ok none rt1 →
    isFunction lstatFn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx lstatFn [path] [] rt1 = .ok stVal rt2) →
    rt2.pendingExc = .null →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 11) f none rt =
        .ok (.bool true) { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt rt1 rt2 rt3 rt4 path osMod lstatFn ev osErrCls valErrCls,
    P[0]? = some TryExceptDemo.trampolineCode →
    P[f.code]? = some genericpath_lexists_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some path →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r) →
    (∀ ctx, om.getAttr ctx osMod "lstat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok lstatFn rt1) →
    methodParts lstatFn rt1 = .ok none rt1 →
    isFunction lstatFn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx lstatFn [path] [] rt1 = .error (.exc ev) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2);
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls]) } = .ok () rt3) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2);
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok true rt4) →
    let tbRt := tracebackHere P { f with instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 18) f none rt =
        .ok (.bool false) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt rt1 rt2 rt3 rt4 path osMod lstatFn ev osErrCls valErrCls,
    P[f.code]? = some genericpath_lexists_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some path →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r) →
    (∀ ctx, om.getAttr ctx osMod "lstat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok lstatFn rt1) →
    methodParts lstatFn rt1 = .ok none rt1 →
    isFunction lstatFn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx lstatFn [path] [] rt1 = .error (.exc ev) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2);
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls]) } = .ok () rt3) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2);
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok false rt4) →
    let tbRt := tracebackHere P { f with instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 17) f none rt =
        .error (.exc ev) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 })

theorem genericpathLexistsSpec_proven : GenericpathLexistsSpec :=
  ⟨fun P om f rt rt1 rt2 path osMod lstatFn stVal htr hc hptr hstk hown hrec hpend hf0 hgO hat hnm hnf hcall hp2 =>
      genericpath_lexists_wp P om f rt rt1 rt2 path osMod lstatFn stVal htr hc hptr hstk hown hrec hpend hf0 hgO hat hnm hnf hcall hp2,
   fun P om f rt rt1 rt2 rt3 rt4 path osMod lstatFn ev osE valE htr hc hptr hstk hown hrec hpend hf0 hgO hat hnm hnf hcall hgE hgV hval hm =>
      genericpath_lexists_caught_wp P om f rt rt1 rt2 rt3 rt4 path osMod lstatFn ev osE valE htr hc hptr hstk hown hrec hpend hf0 hgO hat hnm hnf hcall hgE hgV hval hm,
   fun P om f rt rt1 rt2 rt3 rt4 path osMod lstatFn ev osE valE hc hptr hstk hown hrec hpend hf0 hgO hat hnm hnf hcall hgE hgV hval hm =>
      genericpath_lexists_reraise_wp P om f rt rt1 rt2 rt3 rt4 path osMod lstatFn ev osE valE hc hptr hstk hown hrec hpend hf0 hgO hat hnm hnf hcall hgE hgV hval hm⟩

def GenericpathIsfileSpec : Prop :=
  (∀ P om f rt rt1 rt2 rt3 rt4 rt5 path osMod statFn stVal statMod sIsRegFn modeVal res,
    P[0]? = some TryExceptDemo.trampolineCode →
    P[f.code]? = some genericpath_isfile_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast = #[path, .null] →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r) →
    (∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1) →
    methodParts statFn rt1 = .ok none rt1 →
    isFunction statFn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx statFn [path] [] rt1 = .ok stVal rt2) →
    rt2.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt2 → loadGlobal e "stat" r = .ok statMod r) →
    (∀ ctx, om.getAttr ctx statMod "S_ISREG" rt2 = .ok sIsRegFn rt3) →
    (∀ ctx, om.getAttr ctx stVal "st_mode" rt3 = .ok modeVal rt4) →
    methodParts sIsRegFn rt4 = .ok none rt4 →
    isFunction sIsRegFn rt4 = .ok false rt4 →
    (∀ ctx, om.call ctx sIsRegFn [modeVal] [] rt4 = .ok res rt5) →
    rt5.pendingExc = .null →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 16) f none rt =
        .ok res { rt5 with pyRecursionRemaining := rt5.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt rt1 rt2 rt3 rt4 path osMod statFn ev osErrCls valErrCls,
    P[0]? = some TryExceptDemo.trampolineCode →
    P[f.code]? = some genericpath_isfile_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast = #[path, .null] →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r) →
    (∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1) →
    methodParts statFn rt1 = .ok none rt1 →
    isFunction statFn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx statFn [path] [] rt1 = .error (.exc ev) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2);
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls]) } = .ok () rt3) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2);
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok true rt4) →
    let tbRt := tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 18) f none rt =
        .ok (.bool false) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt rt1 rt2 rt3 rt4 path osMod statFn ev osErrCls valErrCls,
    P[f.code]? = some genericpath_isfile_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast = #[path, .null] →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r) →
    (∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1) →
    methodParts statFn rt1 = .ok none rt1 →
    isFunction statFn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx statFn [path] [] rt1 = .error (.exc ev) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2);
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls]) } = .ok () rt3) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2);
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok false rt4) →
    let tbRt := tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 17) f none rt =
        .error (.exc ev) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 })

theorem genericpathIsfileSpec_proven : GenericpathIsfileSpec :=
  ⟨fun P om f rt rt1 rt2 rt3 rt4 rt5 path osMod statFn stVal statMod sIsRegFn modeVal res htr hc hptr hstk hown hrec hpend hf hgO hatS hnmS hnfS hcS hp2 hgS hatR hatM hnmR hnfR hcR hp5 =>
      genericpath_isfile_wp P om f rt rt1 rt2 rt3 rt4 rt5 path osMod statFn stVal statMod sIsRegFn modeVal res htr hc hptr hstk hown hrec hpend hf hgO hatS hnmS hnfS hcS hp2 hgS hatR hatM hnmR hnfR hcR hp5,
   fun P om f rt rt1 rt2 rt3 rt4 path osMod statFn ev osE valE htr hc hptr hstk hown hrec hpend hf hgO hat hnm hnf hcS hgE hgV hval hm =>
      genericpath_isfile_caught_wp P om f rt rt1 rt2 rt3 rt4 path osMod statFn ev osE valE htr hc hptr hstk hown hrec hpend hf hgO hat hnm hnf hcS hgE hgV hval hm,
   fun P om f rt rt1 rt2 rt3 rt4 path osMod statFn ev osE valE hc hptr hstk hown hrec hpend hf hgO hat hnm hnf hcS hgE hgV hval hm =>
      genericpath_isfile_reraise_wp P om f rt rt1 rt2 rt3 rt4 path osMod statFn ev osE valE hc hptr hstk hown hrec hpend hf hgO hat hnm hnf hcS hgE hgV hval hm⟩

def GenericpathIsdirSpec : Prop :=
  (∀ P om f rt rt1 rt2 rt3 rt4 rt5 sArg osMod statFn stVal statMod sIsDirFn modeVal res,
    P[0]? = some TryExceptDemo.trampolineCode →
    P[f.code]? = some genericpath_isdir_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast = #[sArg, .null] →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r) →
    (∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1) →
    methodParts statFn rt1 = .ok none rt1 →
    isFunction statFn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx statFn [sArg] [] rt1 = .ok stVal rt2) →
    rt2.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt2 → loadGlobal e "stat" r = .ok statMod r) →
    (∀ ctx, om.getAttr ctx statMod "S_ISDIR" rt2 = .ok sIsDirFn rt3) →
    (∀ ctx, om.getAttr ctx stVal "st_mode" rt3 = .ok modeVal rt4) →
    methodParts sIsDirFn rt4 = .ok none rt4 →
    isFunction sIsDirFn rt4 = .ok false rt4 →
    (∀ ctx, om.call ctx sIsDirFn [modeVal] [] rt4 = .ok res rt5) →
    rt5.pendingExc = .null →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 16) f none rt =
        .ok res { rt5 with pyRecursionRemaining := rt5.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt rt1 rt2 rt3 rt4 sArg osMod statFn ev osErrCls valErrCls,
    P[0]? = some TryExceptDemo.trampolineCode →
    P[f.code]? = some genericpath_isdir_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast = #[sArg, .null] →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r) →
    (∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1) →
    methodParts statFn rt1 = .ok none rt1 →
    isFunction statFn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx statFn [sArg] [] rt1 = .error (.exc ev) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2);
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls]) } = .ok () rt3) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2);
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok true rt4) →
    let tbRt := tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 18) f none rt =
        .ok (.bool false) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt rt1 rt2 rt3 rt4 sArg osMod statFn ev osErrCls valErrCls,
    P[f.code]? = some genericpath_isdir_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast = #[sArg, .null] →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r) →
    (∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1) →
    methodParts statFn rt1 = .ok none rt1 →
    isFunction statFn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx statFn [sArg] [] rt1 = .error (.exc ev) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2);
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls]) } = .ok () rt3) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2);
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok false rt4) →
    let tbRt := tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 17) f none rt =
        .error (.exc ev) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 })

theorem genericpathIsdirSpec_proven : GenericpathIsdirSpec :=
  ⟨fun P om f rt rt1 rt2 rt3 rt4 rt5 sArg osMod statFn stVal statMod sIsDirFn modeVal res htr hc hptr hstk hown hrec hpend hf hgO hatS hnmS hnfS hcS hp2 hgS hatD hatM hnmD hnfD hcD hp5 =>
      genericpath_isdir_wp P om f rt rt1 rt2 rt3 rt4 rt5 sArg osMod statFn stVal statMod sIsDirFn modeVal res htr hc hptr hstk hown hrec hpend hf hgO hatS hnmS hnfS hcS hp2 hgS hatD hatM hnmD hnfD hcD hp5,
   fun P om f rt rt1 rt2 rt3 rt4 sArg osMod statFn ev osE valE htr hc hptr hstk hown hrec hpend hf hgO hat hnm hnf hcS hgE hgV hval hm =>
      genericpath_isdir_caught_wp P om f rt rt1 rt2 rt3 rt4 sArg osMod statFn ev osE valE htr hc hptr hstk hown hrec hpend hf hgO hat hnm hnf hcS hgE hgV hval hm,
   fun P om f rt rt1 rt2 rt3 rt4 sArg osMod statFn ev osE valE hc hptr hstk hown hrec hpend hf hgO hat hnm hnf hcS hgE hgV hval hm =>
      genericpath_isdir_reraise_wp P om f rt rt1 rt2 rt3 rt4 sArg osMod statFn ev osE valE hc hptr hstk hown hrec hpend hf hgO hat hnm hnf hcS hgE hgV hval hm⟩

def GenericpathIslinkSpec : Prop :=
  (∀ P om f rt rt1 rt2 rt3 rt4 rt5 path osMod lstatFn stVal statMod sIsLnkFn modeVal res,
    P[0]? = some TryExceptDemo.trampolineCode →
    P[f.code]? = some genericpath_islink_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast = #[path, .null] →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r) →
    (∀ ctx, om.getAttr ctx osMod "lstat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok lstatFn rt1) →
    methodParts lstatFn rt1 = .ok none rt1 →
    isFunction lstatFn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx lstatFn [path] [] rt1 = .ok stVal rt2) →
    rt2.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt2 → loadGlobal e "stat" r = .ok statMod r) →
    (∀ ctx, om.getAttr ctx statMod "S_ISLNK" rt2 = .ok sIsLnkFn rt3) →
    (∀ ctx, om.getAttr ctx stVal "st_mode" rt3 = .ok modeVal rt4) →
    methodParts sIsLnkFn rt4 = .ok none rt4 →
    isFunction sIsLnkFn rt4 = .ok false rt4 →
    (∀ ctx, om.call ctx sIsLnkFn [modeVal] [] rt4 = .ok res rt5) →
    rt5.pendingExc = .null →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 16) f none rt =
        .ok res { rt5 with pyRecursionRemaining := rt5.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt rt1 rt2 rt3 rt4 path osMod lstatFn ev osErrCls valErrCls attrErrCls,
    P[0]? = some TryExceptDemo.trampolineCode →
    P[f.code]? = some genericpath_islink_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast = #[path, .null] →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r) →
    (∀ ctx, om.getAttr ctx osMod "lstat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok lstatFn rt1) →
    methodParts lstatFn rt1 = .ok none rt1 →
    isFunction lstatFn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx lstatFn [path] [] rt1 = .error (.exc ev) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "AttributeError" r = .ok attrErrCls r) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2);
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls, attrErrCls]) } = .ok () rt3) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2);
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok true rt4) →
    let tbRt := tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 19) f none rt =
        .ok (.bool false) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt rt1 rt2 rt3 path osMod ev osErrCls valErrCls attrErrCls,
    P[0]? = some TryExceptDemo.trampolineCode →
    P[f.code]? = some genericpath_islink_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast = #[path, .null] →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r) →
    (∀ ctx, om.getAttr ctx osMod "lstat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .error (.exc ev) rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 8 } ev rt1) →
      loadGlobal e "OSError" r = .ok osErrCls r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 8 } ev rt1) →
      loadGlobal e "ValueError" r = .ok valErrCls r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 8 } ev rt1) →
      loadGlobal e "AttributeError" r = .ok attrErrCls r) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 8 } ev rt1);
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls, attrErrCls]) } = .ok () rt2) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 8 } ev rt1);
      givenMatches ev 8 (.ref excRt.heap.size) rt2 = .ok true rt3) →
    let tbRt := tracebackHere P { f with fast := #[path, .null], instrPtr := 8 } ev rt1
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt3
    ∀ fuel : Nat,
      evalFrame P om (fuel + 16) f none rt =
        .ok (.bool false) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt rt1 rt2 rt3 rt4 path osMod lstatFn ev osErrCls valErrCls attrErrCls,
    P[f.code]? = some genericpath_islink_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast = #[path, .null] →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r) →
    (∀ ctx, om.getAttr ctx osMod "lstat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok lstatFn rt1) →
    methodParts lstatFn rt1 = .ok none rt1 →
    isFunction lstatFn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx lstatFn [path] [] rt1 = .error (.exc ev) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "AttributeError" r = .ok attrErrCls r) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2);
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls, attrErrCls]) } = .ok () rt3) →
    (let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2);
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok false rt4) →
    let tbRt := tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 18) f none rt =
        .error (.exc ev) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 })

theorem genericpathIslinkSpec_proven : GenericpathIslinkSpec :=
  ⟨fun P om f rt rt1 rt2 rt3 rt4 rt5 path osMod lstatFn stVal statMod sIsLnkFn modeVal res htr hc hptr hstk hown hrec hpend hf hgO hatL hnmL hnfL hcL hp2 hgS hatK hatM hnmK hnfK hcK hp5 =>
      genericpath_islink_wp P om f rt rt1 rt2 rt3 rt4 rt5 path osMod lstatFn stVal statMod sIsLnkFn modeVal res htr hc hptr hstk hown hrec hpend hf hgO hatL hnmL hnfL hcL hp2 hgS hatK hatM hnmK hnfK hcK hp5,
   fun P om f rt rt1 rt2 rt3 rt4 path osMod lstatFn ev osE valE attrE htr hc hptr hstk hown hrec hpend hf hgO hat hnm hnf hcL hgE hgV hgA hval hm =>
      genericpath_islink_caught_wp P om f rt rt1 rt2 rt3 rt4 path osMod lstatFn ev osE valE attrE htr hc hptr hstk hown hrec hpend hf hgO hat hnm hnf hcL hgE hgV hgA hval hm,
   fun P om f rt rt1 rt2 rt3 path osMod ev osE valE attrE htr hc hptr hstk hown hrec hpend hf hgO hat hgE hgV hgA hval hm =>
      genericpath_islink_attr_caught_wp P om f rt rt1 rt2 rt3 path osMod ev osE valE attrE htr hc hptr hstk hown hrec hpend hf hgO hat hgE hgV hgA hval hm,
   fun P om f rt rt1 rt2 rt3 rt4 path osMod lstatFn ev osE valE attrE hc hptr hstk hown hrec hpend hf hgO hat hnm hnf hcL hgE hgV hgA hval hm =>
      genericpath_islink_reraise_wp P om f rt rt1 rt2 rt3 rt4 path osMod lstatFn ev osE valE attrE hc hptr hstk hown hrec hpend hf hgO hat hnm hnf hcL hgE hgV hgA hval hm⟩

/-! ## Registry entries (`17` functions across 7 stdlib modules) -/

def entries : List Entry := [
  { id := "bcwp-stat-s-imode", pyFile := "Lib/stat.py", pyFns := ["S_IMODE"]
    statement := "CPython 3.15.2 bytecode WP for stat.S_IMODE(mode) covering normal masking (mode & 0o7777) and binaryOp exception propagation."
    source := "Lib/stat.py:21-25 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``StatSImodeSpec, thm := some ``statSImodeSpec_proven },
  { id := "bcwp-stat-s-ifmt", pyFile := "Lib/stat.py", pyFns := ["S_IFMT"]
    statement := "CPython 3.15.2 bytecode WP for stat.S_IFMT(mode) returning mode & 0o170000."
    source := "Lib/stat.py:27-31 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``StatSIfmtSpec, thm := some ``statSIfmtSpec_proven },
  { id := "bcwp-stat-s-isdir", pyFile := "Lib/stat.py", pyFns := ["S_ISDIR"]
    statement := "CPython 3.15.2 inter-procedural bytecode WP for stat.S_ISDIR(mode) calling stat.S_IFMT(mode) in-frame and comparing against S_IFDIR."
    source := "Lib/stat.py:50-52 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``StatSIsdirSpec, thm := some ``statSIsdirSpec_proven },
  { id := "bcwp-stat-s-isdoor", pyFile := "Lib/stat.py", pyFns := ["S_ISDOOR"]
    statement := "CPython 3.15.2 bytecode WP for stat.S_ISDOOR(mode) unconditionally returning False."
    source := "Lib/stat.py:78-80 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``StatSIsdoorSpec, thm := some ``statSIsdoorSpec_proven },
  { id := "bcwp-colorsys-rgb-to-yiq", pyFile := "Lib/colorsys.py", pyFns := ["rgb_to_yiq"]
    statement := "CPython 3.15.2 bytecode WP for colorsys.rgb_to_yiq(r, g, b) tracking all 15 float ops and tuple construction."
    source := "Lib/colorsys.py:40-44 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``ColorsysRgbToYiqSpec, thm := some ``colorsysRgbToYiqSpec_proven },
  { id := "bcwp-colorsys-v", pyFile := "Lib/colorsys.py", pyFns := ["_v"]
    statement := "CPython 3.15.2 unified 4-branch bytecode WP for colorsys._v(m1, m2, hue)."
    source := "Lib/colorsys.py:109-117 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``ColorsysVSpec, thm := some ``colorsysVSpec_proven },
  { id := "bcwp-colorsys-yiq-to-rgb", pyFile := "Lib/colorsys.py", pyFns := ["yiq_to_rgb"]
    statement := "CPython 3.15.2 all-64-branch bytecode WP for colorsys.yiq_to_rgb(y, i, q) combining linear transform with 6 clamping diamonds."
    source := "Lib/colorsys.py:46-67 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``ColorsysYiqToRgbSpec, thm := some ``colorsysYiqToRgbSpec_proven },
  { id := "bcwp-posixpath-get-sep", pyFile := "Lib/posixpath.py", pyFns := ["_get_sep"]
    statement := "CPython 3.15.2 bytecode WP for posixpath._get_sep(path) covering both bytes (b'/') and str ('/') branches."
    source := "Lib/posixpath.py:43-47 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``PosixpathGetSepSpec, thm := some ``posixpathGetSepSpec_proven },
  { id := "bcwp-fnmatch-fnmatchcase", pyFile := "Lib/fnmatch.py", pyFns := ["fnmatchcase"]
    statement := "CPython 3.15.2 bytecode WP for fnmatch.fnmatchcase(name, pat) calling _compile_pattern(pat) and returning match(name) is not None."
    source := "Lib/fnmatch.py:85-92 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``FnmatchFnmatchcaseSpec, thm := some ``fnmatchFnmatchcaseSpec_proven },
  { id := "bcwp-getopt-error-str", pyFile := "Lib/getopt.py", pyFns := ["GetoptError.__str__"]
    statement := "CPython 3.15.2 bytecode WP for getopt.GetoptError.__str__(self) covering normal self.msg lookup and exception propagation."
    source := "Lib/getopt.py:44-45 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``GetoptErrorStrSpec, thm := some ``getoptErrorStrSpec_proven },
  { id := "bcwp-pyio-fileio-check-readable", pyFile := "Lib/_pyio.py", pyFns := ["FileIO._checkReadable"]
    statement := "CPython 3.15.2 bytecode WP for _pyio.FileIO._checkReadable(self) covering truthy return None and falsy UnsupportedOperation raise."
    source := "Lib/_pyio.py:1677-1679 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``PyioFileioCheckReadableSpec, thm := some ``pyioFileioCheckReadableSpec_proven },
  { id := "bcwp-pyio-fileio-check-writable", pyFile := "Lib/_pyio.py", pyFns := ["FileIO._checkWritable"]
    statement := "CPython 3.15.2 bytecode WP for _pyio.FileIO._checkWritable(self, msg=None) covering truthy return None and falsy UnsupportedOperation raise."
    source := "Lib/_pyio.py:1681-1683 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``PyioFileioCheckWritableSpec, thm := some ``pyioFileioCheckWritableSpec_proven },
  { id := "bcwp-genericpath-exists", pyFile := "Lib/genericpath.py", pyFns := ["exists"]
    statement := "CPython 3.15.2 bytecode WP for genericpath.exists(path) covering normal return True, caught (OSError, ValueError) return False, and reraise with excInfo restoration."
    source := "Lib/genericpath.py:17-23 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``GenericpathExistsSpec, thm := some ``genericpathExistsSpec_proven },
  { id := "bcwp-genericpath-lexists", pyFile := "Lib/genericpath.py", pyFns := ["lexists"]
    statement := "CPython 3.15.2 bytecode WP for genericpath.lexists(path) covering normal return True, caught (OSError, ValueError) return False, and reraise with excInfo restoration."
    source := "Lib/genericpath.py:27-33 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``GenericpathLexistsSpec, thm := some ``genericpathLexistsSpec_proven },
  { id := "bcwp-genericpath-isfile", pyFile := "Lib/genericpath.py", pyFns := ["isfile"]
    statement := "CPython 3.15.2 bytecode WP for genericpath.isfile(path) covering normal stat.S_ISREG return, caught (OSError, ValueError) return False, and reraise with excInfo restoration."
    source := "Lib/genericpath.py:37-43 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``GenericpathIsfileSpec, thm := some ``genericpathIsfileSpec_proven },
  { id := "bcwp-genericpath-isdir", pyFile := "Lib/genericpath.py", pyFns := ["isdir"]
    statement := "CPython 3.15.2 bytecode WP for genericpath.isdir(s) covering normal stat.S_ISDIR return, caught (OSError, ValueError) return False, and reraise with excInfo restoration."
    source := "Lib/genericpath.py:49-55 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``GenericpathIsdirSpec, thm := some ``genericpathIsdirSpec_proven },
  { id := "bcwp-genericpath-islink", pyFile := "Lib/genericpath.py", pyFns := ["islink"]
    statement := "CPython 3.15.2 bytecode WP for genericpath.islink(path) covering normal stat.S_ISLNK return, caught os.lstat call exception, caught os.lstat AttributeError lookup, and reraise with excInfo restoration."
    source := "Lib/genericpath.py:61-67 (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``GenericpathIslinkSpec, thm := some ``genericpathIslinkSpec_proven }
]

end PyLean.Bytecode.WPDemoReg
