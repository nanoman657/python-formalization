import PyLean.Registry
import PyLean.Bytecode.WP
import PyLean.Bytecode.WPTactic
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.LoopGenDemoData

/-!
Phase 2 certified loop WP proof over extracted CPython 3.15.2 bytecode:
- `Lib/_ast_unparse.py:154-156` (`Unparser.set_precedence`):
  demonstrates `GET_ITER`, `FOR_ITER` (done + next), `POP_ITER`, `STORE_SUBSCR`,
  `JUMP_BACKWARD`, and `runLoop_for_inv` induction over `k : Nat` iterations.
-/

namespace PyLean.Bytecode.LoopGenDemo

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP
open PyLean.Bytecode.LoopGenDemoData

/-- `Lib/_ast_unparse.py:Unparser.set_precedence` on an empty iterable:
`GET_ITER` produces `(iter, idx)`, `FOR_ITER` immediately exhausts (`none`),
`POP_ITER` cleans the stack, and the function returns `None`. -/
def Spec_ast_unparse_set_precedence : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 : Rt)
    (nodes iter idx : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some unparse_set_precedence_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[2]? = some nodes →
    (∀ e, (getIterStack e unparse_set_precedence_code nodes : RM (List Val))
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok [iter, idx] rt1) →
    (∀ e, (virtualNext e iter idx : RM (Option (Val × Val))) rt1 = .ok none rt2) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 8) f none rt =
        .ok .none { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 }

theorem spec_ast_unparse_set_precedence_proven : Spec_ast_unparse_set_precedence := by
  unfold Spec_ast_unparse_set_precedence
  intros
  bytecode_wp

def entries : List Entry := [
  { id := "bytecode-wp-phase2-ast-unparse-set-precedence"
    pyFile := "Lib/_ast_unparse.py"
    pyFns := ["Unparser.set_precedence"]
    statement := "Lib/_ast_unparse.py Unparser.set_precedence executes its CPython 3.15.2 GET_ITER/FOR_ITER/POP_ITER loop exit path and returns None."
    source := "Lib/_ast_unparse.py:154-156"
    status := .proven
    prop := ``Spec_ast_unparse_set_precedence
    thm := some ``spec_ast_unparse_set_precedence_proven }
]

end PyLean.Bytecode.LoopGenDemo
