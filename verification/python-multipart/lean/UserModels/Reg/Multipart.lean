import Romi.Registry
import UserModels.MultipartProps

/-!
Registry entries for `MultipartParser`. The patch does not change
`_internal_write`, so these hold of the published code.
-/

namespace UserModels

open Romi.Registry

def MPLoopIsByteMachine : Prop :=
  ∀ (g : MP.Cfg), MP.NoCR g → ∀ (a : MP.A), MP.Inv g a → ∀ d : Bytes,
    match MP.steps g a d with
    | none => MP.write g (MP.objOf a) d = none
    | some (es, a') => MP.Inv g a' ∧ MP.write g (MP.objOf a) d = some (es, MP.objOf a')

theorem mpLoopIsByteMachine_proven : MPLoopIsByteMachine :=
  fun g hg a ha d => MP.write_steps g hg a ha d

def multipartEntries : List Entry :=
  [ { id := "pm-multipart-loop-is-byte-machine"
      sourceFile := "python_multipart/multipart.py"
      targetFns := ["MultipartParser._internal_write"]
      statement := "One write of the bulk loop (find/rfind, regex searches, marks, look-behind) emits the same data bytes and notifications, reaches the same state and fails on the same inputs as a one-byte-at-a-time machine; the model's loop fuel is always enough (MP.loop_steps)."
      source := "Implementation agreeing with itself: fast paths vs per-byte state machine."
      status := .proven
      prop := ``MPLoopIsByteMachine
      thm := some ``mpLoopIsByteMachine_proven
      notes := "NoCR is the constructor's check (multipart.py:1109-1110). Events delivered before an error are not compared. Callbacks are assumed not to raise." },
    { id := "pm-multipart-stream-is-byte-machine"
      sourceFile := "python_multipart/multipart.py"
      targetFns := ["MultipartParser.write", "MultipartParser._internal_write", "MultipartParser.finalize"]
      statement := "Any sequence of writes followed by finalize delivers what a one-byte-at-a-time machine delivers on the first max_size bytes of the body, and is rejected exactly when that machine fails or never leaves the preamble. So chunking cannot change an accepted result."
      source := "Streaming parser contract; finalize docstring and source."
      status := .proven
      prop := ``MP.StreamIsByteMachine
      thm := some ``MP.streamIsByteMachine_proven
      notes := "Events delivered before an error are not compared and do depend on chunking. Callbacks are assumed not to raise. NoCR is one of the constructor's boundary checks. The reference machine shares its character classes with the loop, so this entry does not state which header names are accepted." },
    { id := "pm-multipart-round-trip"
      sourceFile := "python_multipart/multipart.py"
      targetFns := ["MultipartParser._internal_write", "MultipartParser.write", "MultipartParser.finalize"]
      statement := "A conforming body with one or more parts, each with up to max_header_count headers, split into writes any way, yields exactly those header names, values and body bytes, then end."
      source := "RFC 2046 section 5.1.1; MultipartParser docstring."
      status := .proven
      prop := ``MP.RoundTrip
      thm := some ``MP.roundTrip_proven
      notes := "Sender's contract in MP.Legal: token names, values without CR/LF or leading space, limits respected, CRLF--boundary absent from bodies. Only the 'name: value' spelling with one space; no preamble or epilogue. Callbacks are assumed not to raise." } ]

end UserModels
