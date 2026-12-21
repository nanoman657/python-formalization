import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave8g

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/pythonrun.c:1787-1791` (`PyRun_InteractiveLoop`). -/
def c_Python_pythonrun_c_PyRun_InteractiveLoop_L1787_fn : CFunc :=
  { name := "PyRun_InteractiveLoop"
    pyFile := "Python/pythonrun.c"
    lineStart := 1787
    lineEnd := 1791
    params := ["f", "p"]
    body := (.ret (.call "PyRun_InteractiveLoopFlags" [(.var "f"), (.var "p"), (.int 0)])) }

def c_Python_pythonrun_c_PyRun_InteractiveLoop_L1787_spec : Prop :=
  ∀ (h : CHeap) (a_f : CVal) (a_p : CVal),
    callCFuncRet c_Python_pythonrun_c_PyRun_InteractiveLoop_L1787_fn [a_f, a_p] h = (defaultCEnv "PyRun_InteractiveLoopFlags" [a_f, a_p, (.int 0)] h).1

theorem c_Python_pythonrun_c_PyRun_InteractiveLoop_L1787_thm : c_Python_pythonrun_c_PyRun_InteractiveLoop_L1787_spec := by unfold c_Python_pythonrun_c_PyRun_InteractiveLoop_L1787_spec c_Python_pythonrun_c_PyRun_InteractiveLoop_L1787_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-pythonrun-c-PyRun-InteractiveLoop-L1787"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyRun_InteractiveLoop"]
    statement := "PyRun_InteractiveLoop satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pythonrun.c:1787-1791"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyRun_InteractiveLoop_L1787_spec
    thm := some ``c_Python_pythonrun_c_PyRun_InteractiveLoop_L1787_thm }
]

end PyLean.CWP.CWave8g
