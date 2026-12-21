import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.CWave1a
import PyLean.CWP.CWave1b
import PyLean.CWP.CWave1c
import PyLean.CWP.ASDL
import PyLean.CWP.BytecodesBridge
import PyLean.CWP.CWave2a
import PyLean.CWP.CWave3a
import PyLean.CWP.CWave3b
import PyLean.CWP.CWave3c
import PyLean.CWP.CWave4a
import PyLean.CWP.CWave4b
import PyLean.CWP.CWave4c
import PyLean.CWP.CWave4d
import PyLean.CWP.CWave4e
import PyLean.CWP.CWave4f
import PyLean.CWP.CWave5a
import PyLean.CWP.CWave5b
import PyLean.CWP.CWave5c
import PyLean.CWP.CWave5d
import PyLean.CWP.CWave5e
import PyLean.CWP.CWave5f
import PyLean.CWP.CWave5g
import PyLean.CWP.CWave6a
import PyLean.CWP.CWave6b
import PyLean.CWP.CWave6c
import PyLean.CWP.CWave6d
import PyLean.CWP.CWave6e
import PyLean.CWP.CWave6f
import PyLean.CWP.CWave7a
import PyLean.CWP.CWave7b
import PyLean.CWP.CWave7c
import PyLean.CWP.CWave7d
import PyLean.CWP.CWave7e
import PyLean.CWP.CWave7f
import PyLean.CWP.CWave7g
import PyLean.CWP.CWave8a
import PyLean.CWP.CWave8b
import PyLean.CWP.CWave8c
import PyLean.CWP.CWave8d
import PyLean.CWP.CWave8e
import PyLean.CWP.CWave8f
import PyLean.CWP.CWave8g
import PyLean.CWP.CWave9a
import PyLean.CWP.CWave9b
import PyLean.CWP.CWave9c
import PyLean.CWP.CWave9d
import PyLean.CWP.CWave9e
import PyLean.CWP.CWave9f
import PyLean.CWP.CWave10a
import PyLean.CWP.CWave10b
import PyLean.CWP.CWave10c
import PyLean.CWP.CWave10d
import PyLean.CWP.CWave10e

/-!
PyLean.CWP — Aggregator module for C-level formalization entries emitted by
`scripts/c_wp/emit_c_wave.py`, `gen_asdl_cwp.py`, and `gen_bytecodes_cwp.py`.
-/

namespace PyLean.CWP

open PyLean.Registry

/-- All C-WP registry entries (populated wave by wave). -/
def entries : List Entry :=
  PyLean.CWP.CWave1a.entries ++
  PyLean.CWP.CWave1b.entries ++
  PyLean.CWP.CWave1c.entries ++
  PyLean.CWP.ASDL.entries ++
  PyLean.CWP.BytecodesBridge.entries ++
  PyLean.CWP.CWave2a.entries ++
  PyLean.CWP.CWave3a.entries ++
  PyLean.CWP.CWave3b.entries ++
  PyLean.CWP.CWave3c.entries ++
  PyLean.CWP.CWave4a.entries ++
  PyLean.CWP.CWave4b.entries ++
  PyLean.CWP.CWave4c.entries ++
  PyLean.CWP.CWave4d.entries ++
  PyLean.CWP.CWave4e.entries ++
  PyLean.CWP.CWave4f.entries ++
  PyLean.CWP.CWave5a.entries ++
  PyLean.CWP.CWave5b.entries ++
  PyLean.CWP.CWave5c.entries ++
  PyLean.CWP.CWave5d.entries ++
  PyLean.CWP.CWave5e.entries ++
  PyLean.CWP.CWave5f.entries ++
  PyLean.CWP.CWave5g.entries ++
  PyLean.CWP.CWave6a.entries ++
  PyLean.CWP.CWave6b.entries ++
  PyLean.CWP.CWave6c.entries ++
  PyLean.CWP.CWave6d.entries ++
  PyLean.CWP.CWave6e.entries ++
  PyLean.CWP.CWave6f.entries ++
  PyLean.CWP.CWave7a.entries ++
  PyLean.CWP.CWave7b.entries ++
  PyLean.CWP.CWave7c.entries ++
  PyLean.CWP.CWave7d.entries ++
  PyLean.CWP.CWave7e.entries ++
  PyLean.CWP.CWave7f.entries ++
  PyLean.CWP.CWave7g.entries ++
  PyLean.CWP.CWave8a.entries ++
  PyLean.CWP.CWave8b.entries ++
  PyLean.CWP.CWave8c.entries ++
  PyLean.CWP.CWave8d.entries ++
  PyLean.CWP.CWave8e.entries ++
  PyLean.CWP.CWave8f.entries ++
  PyLean.CWP.CWave8g.entries ++
  PyLean.CWP.CWave9a.entries ++
  PyLean.CWP.CWave9b.entries ++
  PyLean.CWP.CWave9c.entries ++
  PyLean.CWP.CWave9d.entries ++
  PyLean.CWP.CWave9e.entries ++
  PyLean.CWP.CWave9f.entries ++
  PyLean.CWP.CWave10a.entries ++
  PyLean.CWP.CWave10b.entries ++
  PyLean.CWP.CWave10c.entries ++
  PyLean.CWP.CWave10d.entries ++
  PyLean.CWP.CWave10e.entries

end PyLean.CWP
