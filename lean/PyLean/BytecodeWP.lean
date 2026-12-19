import PyLean.Registry
import PyLean.Bytecode.WPTactic
import PyLean.Bytecode.EncodingsReg
import PyLean.Bytecode.WPDemoReg
import PyLean.Bytecode.LoopGenDemo
import PyLean.Bytecode.DomainBridges
import PyLean.Bytecode.Wave1a
import PyLean.Bytecode.Wave1b
import PyLean.Bytecode.Wave2a
import PyLean.Bytecode.Wave2b
import PyLean.Bytecode.Wave3a
import PyLean.Bytecode.Wave3b
import PyLean.Bytecode.Wave4a
import PyLean.Bytecode.Wave4b
import PyLean.Bytecode.Wave5a
import PyLean.Bytecode.Wave5b
import PyLean.Bytecode.Wave5c
import PyLean.Bytecode.Wave6a
import PyLean.Bytecode.Wave6b
import PyLean.Bytecode.Wave7a
import PyLean.Bytecode.Wave7b
import PyLean.Bytecode.Wave7c
import PyLean.Bytecode.Wave7d
import PyLean.Bytecode.Wave7e
import PyLean.Bytecode.Wave7f
import PyLean.Bytecode.Wave7g
import PyLean.Bytecode.Wave8a
import PyLean.Bytecode.Wave8b
import PyLean.Bytecode.Wave8c
import PyLean.Bytecode.Wave8d
import PyLean.Bytecode.Wave8e
import PyLean.Bytecode.Wave8f
import PyLean.Bytecode.Wave8g
import PyLean.Bytecode.Wave8h
import PyLean.Bytecode.Wave8i
import PyLean.Bytecode.Wave8j
import PyLean.Bytecode.Wave9a
import PyLean.Bytecode.Wave9b
import PyLean.Bytecode.Wave9c
import PyLean.Bytecode.Wave9d
import PyLean.Bytecode.Wave9e
import PyLean.Bytecode.Wave9f
import PyLean.Bytecode.Wave9g
import PyLean.Bytecode.Wave9h
import PyLean.Bytecode.Wave9i
import PyLean.Bytecode.Wave9j
import PyLean.Bytecode.Wave10a
import PyLean.Bytecode.Wave10b
import PyLean.Bytecode.Wave10c
import PyLean.Bytecode.Wave10d
import PyLean.Bytecode.Wave10e
import PyLean.Bytecode.Wave10f
import PyLean.Bytecode.Wave10g
import PyLean.Bytecode.Wave10h
import PyLean.Bytecode.Wave10i
import PyLean.Bytecode.Wave10j
import PyLean.Bytecode.Wave10k
import PyLean.Bytecode.Wave10l
import PyLean.Bytecode.Wave10m
import PyLean.Bytecode.Wave10n
import PyLean.Bytecode.Wave10o
import PyLean.Bytecode.Wave10p

/-!
Registry umbrella for CPython 3.15.2 bytecode weakest-precondition (WP) verification
covering 70 charmap codec modules (`350` functions), `17` stdlib demo functions,
Phase-2 loop proof (`LoopGenDemo`), and Phase-3 concrete domain bridges (`DomainBridges`).

Note: the hollow `AutoBatch1..11` single-path execution-certificate entries were removed
after review (`FAITHFUL 0 / HOLLOW 40` on `PROPERTY`). See `scripts/bytecode_wp/check_gates.py`
for the quality lint gates that now reject hollow patterns before registration.
-/

namespace PyLean.BytecodeWP

open PyLean.Registry

def entries : List Entry :=
  PyLean.Bytecode.EncodingsReg.entries ++
  PyLean.Bytecode.WPDemoReg.entries ++
  PyLean.Bytecode.LoopGenDemo.entries ++
  PyLean.Bytecode.DomainBridges.entries ++
  PyLean.Bytecode.Wave10p.entries ++
  PyLean.Bytecode.Wave10o.entries ++
  PyLean.Bytecode.Wave10n.entries ++
  PyLean.Bytecode.Wave10m.entries ++
  PyLean.Bytecode.Wave10l.entries ++
  PyLean.Bytecode.Wave10k.entries ++
  PyLean.Bytecode.Wave10j.entries ++
  PyLean.Bytecode.Wave10i.entries ++
  PyLean.Bytecode.Wave10h.entries ++
  PyLean.Bytecode.Wave10g.entries ++
  PyLean.Bytecode.Wave10f.entries ++
  PyLean.Bytecode.Wave10e.entries ++
  PyLean.Bytecode.Wave10d.entries ++
  PyLean.Bytecode.Wave10c.entries ++
  PyLean.Bytecode.Wave10b.entries ++
  PyLean.Bytecode.Wave10a.entries ++
  PyLean.Bytecode.Wave9j.entries ++
  PyLean.Bytecode.Wave9i.entries ++
  PyLean.Bytecode.Wave9h.entries ++
  PyLean.Bytecode.Wave9g.entries ++
  PyLean.Bytecode.Wave9f.entries ++
  PyLean.Bytecode.Wave9e.entries ++
  PyLean.Bytecode.Wave9d.entries ++
  PyLean.Bytecode.Wave9c.entries ++
  PyLean.Bytecode.Wave9b.entries ++
  PyLean.Bytecode.Wave9a.entries ++
  PyLean.Bytecode.Wave8j.entries ++
  PyLean.Bytecode.Wave8i.entries ++
  PyLean.Bytecode.Wave8h.entries ++
  PyLean.Bytecode.Wave8g.entries ++
  PyLean.Bytecode.Wave8f.entries ++
  PyLean.Bytecode.Wave8e.entries ++
  PyLean.Bytecode.Wave8d.entries ++
  PyLean.Bytecode.Wave8c.entries ++
  PyLean.Bytecode.Wave8b.entries ++
  PyLean.Bytecode.Wave8a.entries ++
  PyLean.Bytecode.Wave7g.entries ++
  PyLean.Bytecode.Wave7f.entries ++
  PyLean.Bytecode.Wave7e.entries ++
  PyLean.Bytecode.Wave7d.entries ++
  PyLean.Bytecode.Wave7c.entries ++
  PyLean.Bytecode.Wave7b.entries ++
  PyLean.Bytecode.Wave7a.entries ++
  PyLean.Bytecode.Wave6b.entries ++
  PyLean.Bytecode.Wave6a.entries ++
  PyLean.Bytecode.Wave5c.entries ++
  PyLean.Bytecode.Wave5b.entries ++
  PyLean.Bytecode.Wave5a.entries ++
  PyLean.Bytecode.Wave4b.entries ++
  PyLean.Bytecode.Wave4a.entries ++
  PyLean.Bytecode.Wave3b.entries ++
  PyLean.Bytecode.Wave3a.entries ++
  PyLean.Bytecode.Wave2b.entries ++
  PyLean.Bytecode.Wave2a.entries ++
  PyLean.Bytecode.Wave1b.entries ++
  PyLean.Bytecode.Wave1a.entries

end PyLean.BytecodeWP
