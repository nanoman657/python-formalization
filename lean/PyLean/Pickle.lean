import PyLean.Registry
import PyLean.Pickle.Diff
import PyLean.Pickle.SaveLongProps
import PyLean.Pickle.LongLineProps
import PyLean.Pickle.IntNarrow
import PyLean.Pickle.LongShortest
import PyLean.Pickle.TextRoundtrip
import PyLean.Pickle.OpenProps
import PyLean.Pickle.EncProps
import PyLean.Pickle.EncFrame
import PyLean.Pickle.EncRecProps
import PyLean.Pickle.CountedLong
import PyLean.Pickle.EncPins
import PyLean.Pickle.DecProps
import PyLean.Pickle.ToolsGen
import PyLean.Pickle.ToolsExact
import PyLean.Pickle.ToolsSteps
import PyLean.Pickle.ToolsDis
import PyLean.Pickle.ToolsOpt
import PyLean.Pickle.DecChunk
import PyLean.Pickle.DecTwins
import PyLean.Pickle.Marshal.LongProps
import PyLean.Pickle.Marshal.FuelWrite
import PyLean.Pickle.Marshal.FuelRead
import PyLean.Pickle.Marshal.Utf8Fuel
import PyLean.Pickle.Marshal.CodeAllowed
import PyLean.Pickle.Marshal.NoDisallowed
import PyLean.Pickle.Marshal.AuditHook
import PyLean.Pickle.Marshal.SetOrder
import PyLean.Pickle.Marshal.RoundTrips
import PyLean.Pickle.Marshal.ReaderContainers
import PyLean.Pickle.Marshal.ReaderLists
import PyLean.Pickle.Marshal.ReaderDicts
import PyLean.Pickle.Marshal.ReaderSets
import PyLean.Pickle.Marshal.ReaderStr
import PyLean.Pickle.Marshal.ReaderFrozenDicts
import PyLean.Pickle.Marshal.ReaderTupleSlice
import PyLean.Pickle.Marshal.NestedRoundTrip
import PyLean.Pickle.Marshal.NestedLeaves
import PyLean.Pickle.Marshal.SharedRoundTrip
import PyLean.Pickle.Marshal.SharedListRoundTrip
import PyLean.Pickle.Marshal.SelfListRoundTrip
import PyLean.Pickle.Marshal.SharedTupleRoundTrip
import PyLean.Pickle.Marshal.SharedShortTupleRoundTrip
import PyLean.Pickle.Marshal.SharedDictRoundTrip
import PyLean.Pickle.Marshal.SelfDictRoundTrip
import PyLean.Pickle.Marshal.Cycle2RoundTrip
import PyLean.Pickle.Marshal.SharedSetRoundTrip
import PyLean.Pickle.Marshal.SharedFrozensetRoundTrip
import PyLean.Pickle.Marshal.CycleListTupleRoundTrip
import PyLean.Pickle.Marshal.CycleListTupleLongRoundTrip
import PyLean.Pickle.Marshal.CycleTupleListRoundTrip
import PyLean.Pickle.Marshal.Cycle3RoundTrip
import PyLean.Pickle.Marshal.CycleListDictRoundTrip
import PyLean.Pickle.Marshal.CycleDictListRoundTrip
import PyLean.Pickle.Marshal.CycleDictTupleRoundTrip
import PyLean.Pickle.Marshal.CycleTupleDictRoundTrip
import PyLean.Pickle.Marshal.SharedLeavesRoundTrip
import PyLean.Pickle.Marshal.RingRoundTrip
import PyLean.Pickle.Marshal.SharedInternedStrRoundTrip
import PyLean.Pickle.Marshal.SharedBytesRoundTrip
import PyLean.Pickle.Marshal.SharedFloatStrRoundTrip
import PyLean.Pickle.Marshal.SharedComplexUnicodeRoundTrip
import PyLean.Pickle.Marshal.SharedListsRoundTrip
import PyLean.Pickle.Marshal.SharedContainersRoundTrip
import PyLean.Pickle.Marshal.SharedLongStrRoundTrip
import PyLean.Pickle.Marshal.SharedFrozensetsRoundTrip
import PyLean.Pickle.Marshal.SharedGraphRoundTrip
import PyLean.Pickle.Marshal.MixedSharingRoundTrip
import PyLean.Pickle.Marshal.SharedEmptyTupleDict
import PyLean.Pickle.Marshal.SharedSingletonsDict
import PyLean.Pickle.Marshal.ReaderTextFloats
import PyLean.Pickle.Marshal.ReaderTypes
import PyLean.Pickle.Marshal.WriterTypes
import PyLean.Pickle.Marshal.WriterContainers
import PyLean.Pickle.Marshal.CrashProps
import PyLean.Pickle.Marshal.Pieces
import PyLean.Pickle.Marshal.FileFlag
import PyLean.Pickle.Marshal.FloatText
import PyLean.Pickle.Marshal.ReadLong
import PyLean.Pickle.Marshal.RefProps
import PyLean.Pickle.Marshal.WfProps
import PyLean.Pickle.Marshal.ReadFloatStr
import PyLean.Pickle.Marshal.FloatAscii
import PyLean.Pickle.Marshal.Entry
import PyLean.Binary64.D2bProof
import PyLean.Binary64.QuoremGap
import PyLean.Binary64.QuoremProof
import PyLean.Binary64.B2dGap
import PyLean.Binary64.B2dProof
import PyLean.Binary64.RatioGap
import PyLean.Binary64.RatioProof
import PyLean.Binary64.RatioBound
import PyLean.Binary64.RatioEq
import PyLean.Pickle.Marshal.FixedDigitsBig
import PyLean.Pickle.Marshal.FixedDigitsVal
import PyLean.Pickle.Marshal.FixedDigitsSpec
import PyLean.Pickle.Marshal.S1Top
import PyLean.Pickle.Marshal.StrtodExits
import PyLean.Pickle.Marshal.StrtodFast
import PyLean.Binary64.DtoaLimbs
import PyLean.Pickle.Marshal.DtoaGlue
import PyLean.Pickle.Marshal.DtoaMono
import PyLean.Pickle.Marshal.DtoaSmall
import PyLean.Pickle.Marshal.DtoaStart
import PyLean.Pickle.Marshal.DtoaFinal
import PyLean.Pickle.Marshal.MixedDictWitness

/-!
`Lib/pickle.py` vs `Modules/_pickle.c`, CPython 3.15.2, on plain data: None,
bool, int, str, bytes, bytearray, tuple, list, dict, set and frozenset, under
protocols 0-5. Floats, custom classes, reduce and anything that runs code are
out of scope. The encoder mirrors (`EncRec.lean`) carry both recursion limits (C stack room,
Python frames) and the `protocol` and `buffer_callback` arguments; `fix_imports=False`, file
output, `fast` mode, `persistent_id`, `reducer_override` and subclasses are out of scope. The memo is modelled with object identity; cyclic objects are
difftested on the decoding side only.
-/

namespace PyLean.Pickle

open PyLean.Registry
open PyLean.Pickle.Marshal (MarshalLongPathsAgree marshalLongPathsAgree_proven MarshalIntRoundtrip
  marshalIntRoundtrip_proven MarshalDumpsStackSafe marshalDumpsStackSafe_refuted MarshalLoadsNoCrash
  marshalLoadsNoCrash_refuted WriterStrings writerStrings_proven WriterFloats writerFloats_proven
  WriterComplete writerComplete_proven ReaderLong64 readerLong64_proven ReaderFloats readerFloats_proven
  ReaderBytes readerBytes_proven ReaderInts readerInts_proven
  RefSlots refSlots_proven FileDump fileDump_proven FileLoad fileLoad_proven FileLoadBytes fileLoadBytes_proven
  MarshalFloatStrRoundtrip RPyLongErrors rPyLongErrors_proven WPyLongBytes wPyLongBytes_proven
  WRefBehaviour wRef_behaviour_proven WRefTwice wRefTwice_proven WInitRefs wInitRefs_proven
  RRefBehaviour rRefBehaviour_proven WReserve wReserve_proven ReaderFloatStr readerFloatStr_proven
  WriterFloatStr writerFloatStr_proven DtoaDigitsAscii dtoaDigitsAscii_proven WriterFloatStrBytes writerFloatStrBytes_proven SmallIntPathAscii smallIntPathAscii_proven ReadObjectOutcomes readObjectOutcomes_proven ReaderAudit readerAudit_proven ReadEntryPoint
  readEntryPoint_proven WriteEntryPoint writeEntryPoint_proven DumpsOutcomes dumpsOutcomes_proven)
open PyLean.Pickle.Marshal (SharedFrozensetsRoundTrip sharedFrozensetsRoundTrip_proven SharedLongStrRoundTrip sharedLongStrRoundTrip_proven SharedTuplesRoundTrip sharedTuplesRoundTrip_proven SharedDictsRoundTrip sharedDictsRoundTrip_proven SharedSetsRoundTrip sharedSetsRoundTrip_proven SharedListsRoundTrip sharedListsRoundTrip_proven SharedComplexRoundTrip sharedComplexRoundTrip_proven SharedUnicodeRoundTrip sharedUnicodeRoundTrip_proven SharedFloatsRoundTrip sharedFloatsRoundTrip_proven SharedStrRoundTrip sharedStrRoundTrip_proven SharedBytesRoundTrip sharedBytesRoundTrip_proven SharedInternedStrRoundTrip sharedInternedStrRoundTrip_proven RingRoundTrip ringRoundTrip_proven SharedLeavesRoundTrip sharedLeavesRoundTrip_proven CycleTupleDictRoundTrip cycleTupleDictRoundTrip_proven CycleDictTupleRoundTrip cycleDictTupleRoundTrip_proven CycleDictListRoundTrip cycleDictListRoundTrip_proven CycleListDictRoundTrip cycleListDictRoundTrip_proven Cycle3RoundTrip cycle3RoundTrip_proven CycleTupleListRoundTrip cycleTupleListRoundTrip_proven CycleListTupleLongRoundTrip cycleListTupleLongRoundTrip_proven CycleListTupleRoundTrip cycleListTupleRoundTrip_proven SharedFrozensetRoundTrip sharedFrozensetRoundTrip_proven SharedSetRoundTrip sharedSetRoundTrip_proven Cycle2RoundTrip cycle2RoundTrip_proven SelfDictRoundTrip selfDictRoundTrip_proven SharedDictRoundTrip sharedDictRoundTrip_proven SharedShortTupleRoundTrip sharedShortTupleRoundTrip_proven SharedTupleRoundTrip sharedTupleRoundTrip_proven SelfListRoundTrip selfListRoundTrip_proven SharedListRoundTrip sharedListRoundTrip_proven SharedRoundTrip sharedRoundTrip_proven ReaderTextFloats readerTextFloats_proven CodeRoundTrip codeRoundTrip_proven NestedLeaves nestedLeaves_proven NestedRoundTrips nestedRoundTrips_proven ReaderTupleSlice readerTupleSlice_proven ReaderFrozenDicts readerFrozenDicts_proven ReaderStr readerStr_proven ReaderSets readerSets_proven ReaderDicts readerDicts_proven ReaderLists readerLists_proven ReaderTuples readerTuples_proven LeafRoundTrips leafRoundTrips_proven WriterSets writerSets_proven WriterMappings writerMappings_proven AuditHookOutcomes auditHookOutcomes_proven NeverDisallowed neverDisallowed_proven WriterContainers writerContainers_proven WriterTypes writerTypes_proven CodeAllowedOnly codeAllowedOnly_proven RObjectTypeCodes rObjectTypeCodes_proven DumpsFuelAdequate dumpsFuelAdequate_proven LoadsFuelAdequate loadsFuelAdequate_proven
  StrtodFuel Utf8Fuel utf8Fuel_proven)
open PyLean.Binary64 (DtoaBigDigits dtoaBigDigits_proven)

def entries : List Entry := [
  { id := "marshal-writer-strings", pyFile := "Python/marshal.c"
    pyFns := ["w_string", "w_pstring", "w_short_pstring"]
    statement := "w_string writes its bytes; w_pstring writes the 32-bit little-endian length, then the bytes, for every length up to SIZE32_MAX, and is UNMARSHALLABLE above it; w_short_pstring writes the length modulo 256 (Py_SAFE_DOWNCAST), then the bytes."
    source := "invariant: the three bodies, Python/marshal.c:173-195, :229-240"
    status := .proven, prop := ``WriterStrings, thm := some ``writerStrings_proven
    notes := "The hypotheses are the byte invariant (every element below 256) and the SIZE32_MAX bound that w_pstring checks. Longer w_short_pstring strings truncate by design." },
  { id := "marshal-writer-floats", pyFile := "Python/marshal.c"
    pyFns := ["w_float_bin", "w_float_str"]
    statement := "w_float_bin writes the eight little-endian bytes of the IEEE bits; w_float_str writes the 17-digit 'g' text as a short pstring."
    source := "invariant: the two bodies, Python/marshal.c:360-380"
    status := .proven, prop := ``WriterFloats, thm := some ``writerFloats_proven
    notes := "The text hypothesis (every character below 256) holds because the formatter writes ASCII. The round trip of the text is a separate open property, marshal-float-str-roundtrip. When the formatter model gives no text, the Binary64 dtoa model ran out of fuel, reported as modelFuel (never a Python outcome); C's NULL there is an allocation failure (marshal.c:374-377, WFERR_NOMEMORY), which the model does not have." },
  { id := "marshal-writer-complete", pyFile := "Python/marshal.c"
    pyFns := ["w_complete"]
    statement := "w_complete returns at once with no table, below version 3, or for a uniquely referenced value; otherwise it clears the mark bit of the table entry for the value, and only that entry."
    source := "invariant: Python/marshal.c:438-456"
    status := .proven, prop := ``WriterComplete, thm := some ``writerComplete_proven
    notes := "Uniqueness is the writer's oracle (WCfg.unique); the case of a uniquely referenced object returns early and is not stated here." },
  { id := "marshal-reader-long64", pyFile := "Python/marshal.c"
    pyFns := ["r_long64"]
    statement := "r_long64 reads back every signed 64-bit value from its eight little-endian bytes; on a short input it raises EOFError (the bytes message, or on a file, EOF read where not expected)."
    source := "invariant: Python/marshal.c:999-1008"
    status := .proven, prop := ``ReaderLong64, thm := some ``readerLong64_proven
    notes := "Read-only: marshal.dumps never writes TYPE_INT64, so this is the only route to a 64-bit int." },
  { id := "marshal-reader-bytes", pyFile := "Python/marshal.c"
    pyFns := ["r_string", "r_byte"]
    statement := "r_string reads exactly the n bytes asked for and r_byte one byte; at the end of the input each raises EOFError, with the bytes-path message or, on a file, 'EOF read where not expected'."
    source := "invariant (a read consumes exactly its bytes); Python/marshal.c:867-932, :935-959"
    status := .proven, prop := ``ReaderBytes, thm := some ``readerBytes_proven
    notes := "A file whose read() returns more bytes than asked ('read() returned too much data') is not modelled. The MemoryError of the buffer is out of scope." },
  { id := "marshal-reader-ints", pyFile := "Python/marshal.c"
    pyFns := ["r_short", "r_long"]
    statement := "r_short and r_long read back every signed 16- and 32-bit value from its little-endian bytes; on a short input each raises EOFError (the bytes message, or on a file, EOF read where not expected)."
    source := "invariant (round trip with the sign extension); Python/marshal.c:962-995"
    status := .proven, prop := ``ReaderInts, thm := some ``readerInts_proven
    notes := "The sign extension is C's x |= -(x & bit), which is signed 16 and signed 32 here." },
  { id := "marshal-reader-floats", pyFile := "Python/marshal.c"
    pyFns := ["r_float_bin", "r_float_str"]
    statement := "r_float_bin reads back every eight-byte pattern as the float with those bits, and raises EOFError on a short input; r_float_str reads a length byte and that many bytes, and gives PyOS_string_to_double of the text."
    source := "invariant: Python/marshal.c:1116-1143"
    status := .proven, prop := ``ReaderFloats, thm := some ``readerFloats_proven
    notes := "Credits the readers only; the text parse is the Binary64 model's PyOS_string_to_double, and its correctness is the open Binary64 properties." },
  { id := "marshal-refs", pyFile := "Python/marshal.c"
    pyFns := ["r_ref_reserve", "r_ref_insert"]
    statement := "r_ref_reserve appends a placeholder and returns its index, or raises ValueError at the index limit, and returns 0 without FLAG_REF; r_ref_insert stores the object at its index, and returns it unchanged without FLAG_REF."
    source := "invariant: Python/marshal.c:1147-1179"
    status := .proven, prop := ``RefSlots, thm := some ``refSlots_proven
    notes := "The index limit 0x7ffffffe is the C check at :1151." },
  { id := "marshal-file-dump", pyFile := "Python/marshal.c"
    pyFns := ["marshal_dump_impl"]
    statement := "marshal.dump(value, file) passes exactly the bytes of marshal.dumps to file.write and returns its result; when dumps raises, file.write is not called."
    source := "marshal.dump, Doc/library/marshal.rst; Python/marshal.c:2014-2028"
    status := .proven, prop := ``FileDump, thm := some ``fileDump_proven
    notes := "dumps is _PyMarshal_WriteObjectToString with its audit event marshal.dumps (WCfg.audit), so a hook that raises ends marshal.dump before file.write. The file is abstract: write is any Py-valued function of the bytes, so it can raise, and its exception is the result. Its result type is generic in the model (Unit here)." },
  { id := "marshal-file-load", pyFile := "Python/marshal.c"
    pyFns := ["marshal_load_impl"]
    statement := "marshal.load(file) raises TypeError naming the type when file.read(0) is not bytes."
    source := "marshal.load, Doc/library/marshal.rst; Python/marshal.c:2051-2066"
    status := .proven, prop := ``FileLoad, thm := some ``fileLoad_proven
    notes := "The bytes case is marshal-file-load-bytes. Type names are not truncated at 100 characters." },
  { id := "marshal-file-load-bytes", pyFile := "Python/marshal.c"
    pyFns := ["marshal_load_impl"]
    statement := "marshal.load(file) on a file whose read(0) gives bytes returns what marshal.loads returns on the same bytes, except that a short read raises EOFError 'EOF read where not expected' rather than 'marshal data too short'."
    source := "marshal.load, Doc/library/marshal.rst; Python/marshal.c:2067-2090, :926-927"
    status := .proven, prop := ``FileLoadBytes, thm := some ``fileLoadBytes_proven
    notes := "Scope precondition NewCodeNoShort: the code constructor's newCode error is never EOFError (_PyCode_New raises ValueError or TypeError). Without it the statement is false for an adversarial newCode that raises EOFError, since toFileErr then rewrites that message in the file run only. The model reads the file with RSt.readable set, which changes only that message. The stream's read() returning too much data is not modelled." },
  { id := "marshal-float-str-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["w_float_str", "r_float_str"]
    statement := "For every finite float x, marshal.loads of the version-1 marshal.dumps of x is x, sign of zero included."
    source := "marshal format (version 1 floats are text), Doc/library/marshal.rst; Python/marshal.c:371-380, :1127-1143"
    status := .open, prop := ``MarshalFloatStrRoundtrip
    notes := "Open. Reduced, not proven: PyLean.Pickle.Marshal.FloatText.marshalFloatStrRoundtrip_of (standard axioms only) proves it from two open facts, strtod-correctly-rounded (Binary64.lean) and marshal-format-text-accurate17 below. Proven there: dumps_float and loads_float for version 1, the PyOS_string_to_double wrapper, and the value step (FloatRound.ofRat_eq_of_close), with zero handled apart. The version-2 binary round trip is separate and not stated here." },
  { id := "marshal-format-text-accurate17", pyFile := "Python/pystrtod.c"
    pyFns := ["PyOS_double_to_string"]
    statement := "For every finite float x, PyOS_double_to_string(x, 'g', 17) succeeds, its text is 1 to 255 ASCII bytes that strtod reads in full with the sign of x, and its unsigned decimal value is within |x| / (2 * 10^16) of |x|."
    source := "Python/marshal.c:371-380 (the 17-digit text); Python/pystrtod.c:1253-1308; Python/dtoa.c mode 2 (correctly rounded to 17 significant digits)"
    status := .open, prop := ``PyLean.Pickle.Marshal.FloatText.FormatTextAccurate17
    notes := "Open: the mode-2 dtoa and the layout of format_float_short are not proven. The bound is the 17-digit rounding error and is what ofRat_eq_of_close needs. Checked, not proven: the model's text equals CPython's '%.17g' on 14 sample doubles (including -0, subnormals, 1e+100), each parse consumes the whole text with the right sign, and the bound was tested with exact rationals on every decade 10^k for a binary64 in the one window where it could fail (none). Random sampling on the local python3 found no violation." },
  { id := "marshal-long-paths-agree", pyFile := "Python/marshal.c"
    pyFns := ["w_PyLong", "w_short", "w_long"]
    statement := "For every nonzero int that fits a C long, w_PyLong's value path and its digit-array path write the same bytes from every writer state."
    source := "invariant: fast path vs slow path", status := .proven
    prop := ``MarshalLongPathsAgree, thm := some ``marshalLongPathsAgree_proven
    notes := "Both are shown to write the signed short count and then the base-2**15 digits (longPayload); the digit path splits each 30-bit digit into two shorts and the top digit into as many as it needs." },
  { id := "marshal-int-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["marshal_dumps_impl", "_PyMarshal_WriteObjectToString", "w_object", "w_ref", "w_PyLong",
      "w_short", "w_long", "marshal_loads_impl", "read_object", "r_byte", "r_string", "r_short", "r_long",
      "r_PyLong", "r_ref"]
    statement := "For every int x with |x| < 2**(15*(2**31-1)), every version, allow_code, uniqueness of the object and reader allocation cap, given room for one C frame, marshal.dumps succeeds and marshal.loads of its bytes returns x as a fresh object."
    source := "marshal round trip, Doc/library/marshal.rst", status := .proven
    prop := ``MarshalIntRoundtrip, thm := some ``marshalIntRoundtrip_proven
    notes := "Runs the int branches of w_complex_object and r_object (TYPE_INT, TYPE_LONG, with and without FLAG_REF); those two rows are not credited here since their other branches are not covered. The size bound is w_PyLong's own limit (SIZE32_MAX shorts)." },
  { id := "marshal-reader-long", pyFile := "Python/marshal.c"
    pyFns := ["r_PyLong"]
    statement := "r_PyLong reads a signed 32-bit count n and then |n| shorts, and gives the same value, position and exception as a flat loop over those shorts: EOFError on a short buffer, ValueError 'bad marshal data (long size out of range)' for n = -2**31, '(digit out of range in long)' for a short of 0x8000 or more, '(unnormalized long data)' for a zero last short, on every reader state."
    source := "invariant (reader accepts what the writer writes and rejects the rest); Python/marshal.c:1012-1059, :1063-1113"
    status := .proven, prop := ``RPyLongErrors, thm := some ``rPyLongErrors_proven
    notes := "The model groups shorts into 30-bit digits as _w_digits32 does; the statement's reference side (longSpec) is one loop over |n| shorts, so the digit grouping is checked. Spelled-out clauses: the count -2**31, a bad digit after k valid shorts, and a zero last short for either sign. Difftest: loads of random and grammar-built streams (pickle_marshal_diff.py), with the n = 2**31-1 count and every digit boundary." },
  { id := "marshal-w-pylong", pyFile := "Python/marshal.c"
    pyFns := ["w_PyLong"]
    statement := "w_PyLong writes byte 108 + flag ('l' with FLAG_REF if w_ref set it), then the signed count and the base-2**15 digits; zero is 'l' and a zero count; a count past SIZE32_MAX is unmarshallable. Through dumps, for an int outside 32 bits the first byte is 0xec exactly when version >= 3 and the object is not uniquely referenced, else 0x6c."
    source := "marshal format (TYPE_LONG, FLAG_REF), Python/marshal.c:299-357, :383-435; Lib/test/test_marshal.py"
    status := .proven, prop := ``WPyLongBytes, thm := some ``wPyLongBytes_proven
    notes := "Pins the flag byte that MarshalIntRoundtrip and MarshalLongPathsAgree do not (a w_PyLong that drops the flag would pass both). The count-past-SIZE32_MAX clause needs an int of 2**(15*2**31) magnitude and is model-only." },
  { id := "marshal-w-ref", pyFile := "Python/marshal.c"
    pyFns := ["w_ref"]
    statement := "w_ref from any writer state: no table or version < 3 writes nothing (flag 0); a uniquely referenced object that is not an interned str is not entered; an object in the table without the bit-31 mark writes TYPE_REF ('r') and its 32-bit index; one with the mark is the recursion error (unmarshallable object); an object not in a full table (0x7fffffff entries) is 'too many objects'; otherwise it is entered at the next index, with bit 31 for code, slice and frozendict, and FLAG_REF is requested."
    source := "marshal format (TYPE_REF, FLAG_REF), Doc/library/marshal.rst; Python/marshal.c:383-435"
    status := .proven, prop := ``WRefBehaviour, thm := some ``wRef_behaviour_proven
    notes := "The 'too many objects' clause needs 2**31 objects and is model-only. The recursion error text is replaced by 'unmarshallable object' in _PyMarshal_WriteObjectToString, as CPython 3.15.2 shows (a slice that contains a list that contains it). The uniquely-referenced early return is the writer's oracle (WCfg.unique); the difftest keeps every object alive, so that clause is not difftested." },
  { id := "marshal-w-ref-twice", pyFile := "Python/marshal.c"
    pyFns := ["w_ref"]
    statement := "An object written twice in a row from version 3 on is entered at the first index and then written as TYPE_REF with that index; a code object, slice or frozendict written again before w_complete is the recursion error."
    source := "marshal format (TYPE_REF), Doc/library/marshal.rst; Python/marshal.c:383-435"
    status := .proven, prop := ``WRefTwice, thm := some ``wRefTwice_proven
    notes := "Built on marshal-w-ref. Difftest: marshal.dumps of shared sub-objects at versions 3-6 and of recursive lists (pickle_marshal_diff.py dumps cases)." },
  { id := "marshal-w-init-refs", pyFile := "Python/marshal.c"
    pyFns := ["w_init_refs"]
    statement := "The writer starts with empty output and a reference table that exists exactly when version >= 3, and marshal.dumps runs the walk from that state; below version 3, w_ref never writes TYPE_REF or FLAG_REF; from version 3 a shared object is entered as the first table entry with FLAG_REF requested."
    source := "marshal format versions, Doc/library/marshal.rst (version 3 added object references); Python/marshal.c:786-798"
    status := .proven, prop := ``WInitRefs, thm := some ``wInitRefs_proven
    notes := "The failure of _Py_hashtable_new_full (PyErr_NoMemory) is an allocation failure the model does not have." },
  { id := "marshal-r-ref", pyFile := "Python/marshal.c"
    pyFns := ["r_ref"]
    statement := "A flagged int is registered at index refs.length, and a later TYPE_REF to that index returns the same object (same heap address) without allocating; TYPE_REF to a negative index, an index past the table or an unfilled placeholder is ValueError 'bad marshal data (invalid reference)'; a registered index returns the object and consumes five bytes."
    source := "marshal format (TYPE_REF, FLAG_REF), Doc/library/marshal.rst; Python/marshal.c:1186-1196, :1728-1743"
    status := .proven, prop := ``RRefBehaviour, thm := some ``rRefBehaviour_proven
    notes := "The R_REF macro with a NULL object is the caller's error path (the exception is already set) and PyList_Append failure is an allocation failure; neither is in the model. Difftest: loads of streams with flagged objects and TYPE_REF to valid, placeholder and missing slots." },
  { id := "marshal-w-reserve", pyFile := "Python/marshal.c"
    pyFns := ["w_reserve", "w_string"]
    statement := "On a bytes writer, w_reserve returns 0 without a new error when ptr is NULL; otherwise the new size is size + max(delta, needed) with delta = size + 1024 up to 16 MiB and size / 8 above, it is NOMEMORY exactly when that sum exceeds PY_SSIZE_T_MAX, a grown buffer holds the needed bytes, and WFERR_NOMEMORY is MemoryError. w_byte and w_string write nothing once ptr is NULL, append without w_reserve while the buffer has room (w_byte: ptr != end; w_string: n <= end - ptr, nothing for n == 0), and otherwise reserve 1 (w_byte) or n - (end - ptr) (w_string): a grown buffer takes the bytes, a refused _PyBytes_Resize makes ptr NULL with no error code and writes nothing, and the PY_SSIZE_T_MAX overflow is WFERR_NOMEMORY."
    source := "invariant (the writer's buffer always has room for the bytes written); Python/marshal.c:124-127, :138-170, :173-195, :1959-1979"
    status := .proven, prop := ``PyLean.Pickle.Marshal.Wf.WfReserveRow, thm := some ``PyLean.Pickle.Marshal.Wf.wfReserveRow_proven
    notes := "Mirrors the bytes writer in WriteWf.lean: the writer state is the buffer size (50 at :1937), ptr (= output length) and a NULL-ptr flag, and wByte/wString call wReserveM, which is wReserve plus the _PyBytes_Resize step. The allocator is a stated abstraction: _PyBytes_Resize to a size above an optional limit fails, and no limit (the default) never fails. The theorems quantify over every writer state and every limit; the NOMEMORY outcome needs a buffer of about 2**62 bytes, so it is a model-only branch. The FILE* branch (w_flush, excluded C-API writers) is not modelled, and the walk stops at the first error code where C goes on to the end of the frame (a later W_SIZE in the same frame could overwrite NOMEMORY; unreachable below 2**62 bytes). The abstract writer of Write.lean (output as one list) is the same walk on an allocator that never fails, and Diff.lean checks on every case that the two give the same dumps. Earlier review (HOLLOW): wReserve was used by nothing and omitted the _PyBytes_Resize failure; both are now in the walk." },
  { id := "marshal-dumps-end", pyFile := "Python/marshal.c"
    pyFns := ["_PyMarshal_WriteObjectToString", "PyMarshal_WriteObjectToString", "marshal_dumps_impl"]
    statement := "marshal.dumps raises MemoryError when the 50-byte result cannot be allocated, or when the walk ends with no error code and a resize failed; an error code set by the walk decides the exception even when a resize failed before it; otherwise it returns the bytes written."
    source := "Python/marshal.c:1936-1983, :2112-2117"
    status := .proven, prop := ``PyLean.Pickle.Marshal.Wf.WfDumpsEnd, thm := some ``PyLean.Pickle.Marshal.Wf.wfDumpsEnd_proven
    notes := "The end of _PyMarshal_WriteObjectToString on the writer of WriteWf.lean (a NULL str with wf.error == WFERR_OK returns NULL with the pending MemoryError; an error code replaces it). The final shrinking _PyBytes_Resize is taken not to fail (the allocator abstraction refuses only sizes above the limit, and the shrink is below the buffer). The set branch's nested writers use the same allocator; their NULL return becomes WFERR_UNMARSHALLABLE (:674-678)." },
  { id := "marshal-dumps-resize-refused-memoryerror", pyFile := "Python/marshal.c"
    pyFns := ["marshal_dumps_impl", "_PyMarshal_WriteObjectToString", "w_object", "w_complex_object", "w_ref",
      "w_reserve", "w_string", "w_long", "w_pstring", "w_init_refs"]
    statement := "If a _PyBytes_Resize of the output buffer is refused during marshal.dumps, marshal.dumps raises MemoryError."
    source := "invariant (an allocation failure is reported as MemoryError, not replaced by another error); Python/marshal.c:163-166, :1980-1983"
    status := .refuted
    prop := ``PyLean.Pickle.Marshal.Wf.ResizeRefusedRaisesMemoryError
    thm := some ``PyLean.Pickle.Marshal.Wf.resizeRefusedRaisesMemoryError_refuted
    bug := some "pickle-marshal-dumps-resize-failure-masked"
    notes := "[bytes of 100 bytes, object()] on an allocator that refuses sizes above 100: the bytes object makes w_reserve fail (ptr NULL, no error code), the walk goes on, object() sets WFERR_UNMARSHALLABLE and :1962-1979 replaces the pending MemoryError with ValueError('unmarshallable object'). Reproduced on 3.15.2 with RLIMIT_AS. python/cpython#156942 (closed 2026-09-18), fixed on main by gh-156944 for 3.16 only, not backported." },
  { id := "marshal-reader-float-str", pyFile := "Python/marshal.c"
    pyFns := ["r_float_str"]
    statement := "r_float_str with no byte left is EOFError 'EOF read where not expected'; a length byte n with fewer than n bytes after it is EOFError ('marshal data too short' on bytes, 'EOF read where not expected' on a file); otherwise it reads the n bytes and gives what PyOS_string_to_double gives for the text and a NUL: its ValueError 'could not convert string to float' on a parse failure (the empty text, abc, 0x1p3, a leading or trailing space) or its value."
    source := "marshal format (TYPE_FLOAT, TYPE_COMPLEX at version 1); Python/marshal.c:1127-1143, Python/pystrtod.c:298-331"
    status := .proven, prop := ``ReaderFloatStr, thm := some ``readerFloatStr_proven
    notes := "The model's `none` from PyOS_string_to_double is the Binary64 model's strtod fuel, reported as modelFuel (never a Python outcome); C has no such branch, and 3.15.2 gives ValueError for every parse failure, which is the `.error` side already. The message embeds the text, so it carries the ~ prefix. Texts with an embedded NUL are read up to the NUL (b'1.5\\x00zz' is 1.5 on 3.15.2): covered by the difftest (FLOAT_TEXT), not by a theorem." },
  { id := "marshal-writer-float-str-bytes", pyFile := "Python/marshal.c"
    pyFns := ["w_float_str"]
    statement := "w_float_str writes the length of the 17-digit 'g' text modulo 256 and then the text one byte per character, each character modulo 256 (C stores char), with no hypothesis on the characters."
    source := "Python/marshal.c:371-380 (w_short_pstring of PyOS_double_to_string(v, 'g', 17, 0, NULL))"
    status := .proven, prop := ``WriterFloatStrBytes, thm := some ``writerFloatStrBytes_proven
    notes := "The hypothesis of marshal-writer-floats (every character below 256) is not needed for this statement. It does not say the text is ASCII: that is marshal-writer-float-str, and the two statements agree exactly when every character is below 256. When the formatter model gives no text, the Binary64 dtoa model ran out of fuel, reported as modelFuel (never a Python outcome); C's NULL there is an allocation failure (marshal.c:374-377, WFERR_NOMEMORY), which the model does not have." },
  { id := "marshal-writer-float-str", pyFile := "Python/marshal.c"
    pyFns := ["w_float_str"]
    statement := "w_float_str writes the length of the 17-digit 'g' text modulo 256 and then the text, every byte of it ASCII (below 128)."
    source := "invariant (the text is ASCII, so the byte writers see no wide character); Python/marshal.c:371-380"
    status := .proven, prop := ``WriterFloatStr, thm := some ``writerFloatStr_proven
    notes := "Proven unconditionally (no hypothesis on the digit codes): writerFloatStr_of_digits reduces it to DtoaDigitsAscii, which dtoaDigitsAscii_proven proves. The formatter adds only ASCII itself (sign, '.', 'e', the zero padding, the exponent digits), so the 17-digit text has every byte below 128 and the one-byte length never wraps. When the formatter model gives no text, the Binary64 dtoa model ran out of fuel, reported as modelFuel (never a Python outcome); C's NULL there is an allocation failure (marshal.c:374-377, WFERR_NOMEMORY), which the model does not have." },
  { id := "marshal-dtoa-smallint-ascii", pyFile := "Python/dtoa.c"
    pyFns := ["_Py_dg_dtoa"]
    statement := "For every double dd for which _Py_dg_dtoa(dd, 2, 17) takes the small-integer path (dd finite and nonzero, d2b gives be >= 0, and the log10 estimate k is at most Int_max = 14), every digit character it returns is below 128."
    source := "invariant (dtoa returns digit strings); Python/dtoa.c:2501-2541, :2262-2290"
    status := .proven, prop := ``SmallIntPathAscii, thm := some ``smallIntPathAscii_proven
    notes := "Proven. PyLean.Pickle.Marshal.smallStart_proven: on this path |dd| is at most 20*10^k (denormals are below 16; for a normal number the mantissa lies in [1,2], the binary64 estimate of dtoa.c:2400 is monotone in it, bounded below by its value at mantissa 1 which the kernel tabulates for 4 <= i1 <= 1023, and the correction u < 10^k1 only lowers k by one). PyLean.Binary64.small_digits2 then shows every digit the loop emits is below 128 using only that rounding is monotone and 20, L+2, 2*10^j, 20*10^j are representable: no integrality of the running value is needed." },
  { id := "marshal-dtoa-digits-ascii", pyFile := "Python/dtoa.c"
    pyFns := ["_Py_dg_dtoa"]
    statement := "For every double and mode 2 with 17 digits, every digit character _Py_dg_dtoa returns is an ASCII character (48 plus a digit below 10, or the letters of Infinity and NaN)."
    source := "invariant (dtoa returns digit strings); Python/dtoa.c:2197-2814"
    status := .proven, prop := ``DtoaDigitsAscii, thm := some ``dtoaDigitsAscii_proven
    notes := "Proven. Special values and zero are fixed ASCII; the multiple-precision path gives digits below 116 (marshal-dtoa-bigint-digits); the quick path is not taken (ilim 17 is above Quick_max 14); the small-integer path is marshal-dtoa-smallint-ascii." },
  { id := "marshal-read-object", pyFile := "Python/marshal.c"
    pyFns := ["read_object"]
    statement := "read_object on empty data is EOFError 'EOF read where object expected'; a TYPE_NULL byte (with or without FLAG_REF) is TypeError 'NULL object in marshal data for object'; r_object at depth 2000 or more refuses any type byte with ValueError 'recursion limit exceeded', and one level below it reads TYPE_NONE."
    source := "invariant (every walk ends in a value or an exception); Python/marshal.c:1786-1804, :1208-1223"
    status := .proven, prop := ``ReadObjectOutcomes, thm := some ``readObjectOutcomes_proven
    notes := "The statements are about the walk with no audit hook installed (loadsCore, readObjectCore); the hook is marshal-read-audit. The 'readobject called with exception set' diagnostic (:1789-1792) never fires from the three callers, which call it with no exception set. The depth limit is also hit by real data (2001 nested lists), which the difftest grammar generator builds." },
  { id := "marshal-read-audit", pyFile := "Python/marshal.c"
    pyFns := ["read_object", "marshal_loads_impl", "PyMarshal_ReadObjectFromString", "marshal_load_impl"]
    statement := "read_object raises the audit event marshal.loads with all the bytes given (trailing bytes included) when reading from memory, and marshal.load with no arguments when reading a file, before it reads anything: a hook that raises ends marshal.loads, PyMarshal_ReadObjectFromString and marshal.load (after its read(0) check) with the hook's exception, and a hook that returns gives the walk with no hook."
    source := "invariant (the event's failure path, Python/marshal.c:1793-1801); sys.audit, Doc/library/sys.rst; audit events table"
    status := .proven, prop := ``ReaderAudit, thm := some ``readerAudit_proven
    notes := "The hook is Cfg.audit on LoadEv (default: none installed, which is every difftest case). Checked with an audit hook on python3 3.15.2: marshal.loads(data + b'xyz') raises 'marshal.loads' with all of data + b'xyz'; marshal.loads(b'') raises it with b''; marshal.load calls read(0) and then raises 'marshal.load' with (); a hook raising KeyError makes marshal.loads and marshal.load raise that KeyError." },
  { id := "marshal-read-entry", pyFile := "Python/marshal.c"
    pyFns := ["PyMarshal_ReadObjectFromString"]
    statement := "PyMarshal_ReadObjectFromString(str, len) is marshal.loads(str, allow_code=True): it never gives 'unmarshalling code objects is disallowed', which marshal.loads(..., allow_code=False) gives for a TYPE_CODE byte; the lone byte 'c' reads on and is EOFError 'marshal data too short'."
    source := "C API, Doc/c-api/marshal.rst; Python/marshal.c:1907-1925"
    status := .proven, prop := ``ReadEntryPoint, thm := some ``readEntryPoint_proven
    notes := "Replaces the exclusion 'Python code cannot reach it': ctypes.pythonapi.PyMarshal_ReadObjectFromString calls it, and the difftest does (fn marshal_pyload, 12% of the loads cases, compared with the model's loads with code allowed). A negative len is outside the C API contract and not modelled." },
  { id := "marshal-write-entry", pyFile := "Python/marshal.c"
    pyFns := ["PyMarshal_WriteObjectToString"]
    statement := "PyMarshal_WriteObjectToString(x, version) is marshal.dumps(x, version, allow_code=True): a code object that marshal.dumps(..., allow_code=False) refuses with 'marshalling code objects is disallowed' is written as TYPE_CODE with its counts and fields."
    source := "C API, Doc/c-api/marshal.rst; Python/marshal.c:1986-1989"
    status := .proven, prop := ``WriteEntryPoint, thm := some ``writeEntryPoint_proven
    notes := "Replaces the exclusion 'Python code cannot reach it': ctypes.pythonapi.PyMarshal_WriteObjectToString calls it, and the difftest does (fn marshal_pydump, 12% of the dumps cases). The difftest heap has no code objects, so the code-allowed difference is proven, not difftested; the proof covers a code object whose object fields are all None." },
  { id := "marshal-dumps-outcomes", pyFile := "Python/marshal.c"
    pyFns := ["_PyMarshal_WriteObjectToString", "marshal_dumps_impl"]
    statement := "marshal.dumps raises ValueError 'unmarshallable object' for an object of an unsupported type, ValueError 'object too deeply nested to marshal' from depth 2000, ValueError 'marshalling code objects is disallowed' for a code object with allow_code=False, MemoryError for NOMEMORY and RuntimeError 'set changed size during iteration' for SET_CHANGED_SIZE; and None, StopIteration, Ellipsis, False and True are the single bytes N, S, ., F, T, a bytes object is 's' with the flag, its 32-bit length and its bytes, and a float from version 2 is 'g' with the flag and its eight bytes."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:1929-1983, :2112-2117"
    status := .proven, prop := ``DumpsOutcomes, thm := some ``dumpsOutcomes_proven
    notes := "dumpsFuel sufficiency (fuel enough for every input) is not claimed here: the statements are about objects the walk finishes in a few frames, or about one w_object step, so they do not depend on it; that proof belongs to another session. SET_CHANGED_SIZE is only reachable through an audit hook that mutates the set during the nested dumps event: WCfg.audit models that hook (marshal-audit-hook); with no hook installed no walk produces it. The mapping and the unmarshallable, code and nesting errors are difftested by the dumps cases (the generator builds an object() inside a list, 1998-2001 nested lists, and nested frozensets)." },
  { id := "marshal-dtoa-bigint-digits", pyFile := "Python/dtoa.c"
    pyFns := []
    statement := "On the multiple-precision path of _Py_dg_dtoa (dtoaBig), for every mode other than 0 and 3, so for mode 2 with 17 digits, every digit character is below 116: the quotient digit of quorem comes from the top limbs alone, with the dividend's limbs below 2**32 and the divisor's top limb at least 2**26 (dshift leaves four leading zero bits)."
    source := "invariant (dtoa returns digit strings); Python/dtoa.c:1141-1205, :1128-1135, :2543-2787"
    status := .proven, prop := ``DtoaBigDigits, thm := some ``dtoaBigDigits_proven
    notes := "Shrinks marshal-dtoa-digits-ascii: for 17 digits the floating-point quick path is not taken (ilim 17 is above Quick_max 14), so what remains open there is the small-integer path (smallIntDigits: be >= 0 and k <= 14), whose digit trunc(u / 10**k) is below 80 only if the log10 estimate k is at most one too large, a floating-point error argument. That d2b(u) has limbs below 2**32, the hypothesis on the starting bigint, is proven separately (PyLean.Binary64.limbs32_d2b). Not proven here: the assembly of the three paths into one statement about _Py_dg_dtoa (an attempt on the nested matches of _Py_dg_dtoa hit simp's step limit and was dropped). No pyFns are credited: the Python/dtoa.c rows belong to the Binary64 module." },
  { id := "marshal-audit-hook", pyFile := "Python/marshal.c"
    pyFns := ["_PyMarshal_WriteObjectToString", "w_complex_object"]
    statement := "With an audit hook on the event marshal.dumps: a hook that raises on the outermost call ends marshal.dumps with that exception; a hook that does nothing there gives the walk; a hook that raises on an element of a set being walked is replaced by ValueError 'unmarshallable object'; a hook that removes an element of the set the loop has not met yet, or adds one in a slot after the cursor, ends in RuntimeError 'set changed size during iteration'; and a change the loop does not see (an element already met removed, one added before the cursor) is no error: when the loop meets as many atoms as the set had when counted, the bytes are '<', that count and the bytes of the entries met, sorted."
    source := "Python/marshal.c:1929-1983 (PySys_Audit at :1933), :654-713 (the loop's two checks at :667-671 and :698-702); sys.audit, Doc/library/sys.rst"
    status := .proven, prop := ``AuditHookOutcomes, thm := some ``auditHookOutcomes_proven
    notes := "The hook is WCfg.audit (default: none installed, which is every difftest case); a hook that changes the set answers mutate with the entries _PySet_NextEntryRef meets after that element (setEntries), since which entries those are depends on the hash table. A frozenset cannot change; a hook that changes some other set, or __buffer__ code, is out of scope. Checked with an audit hook on python3 3.15.2: {1} with the hook removing 1 gives bytes (one element, 1); {1, 2} with the hook on 1 removing 2 gives RuntimeError; {1} with the hook adding 2 gives RuntimeError; {1} with the hook adding 0 (a slot before the cursor) gives bytes with count 1, the set then holding 0 and 1; {1, 2} with the hook removing the element met gives bytes with both. The raise and the two RuntimeError statements are for one- and two-element sets, for every element and hook; the bytes statement is for every set of atoms. The walk's theorems (dumps_obj_ok, DumpsOutcomes, ...) are about dumpsCore, the walk with no hook installed; marshal-dumps-fuel covers both." },
  { id := "marshal-read-entry-never-disallowed", pyFile := "Python/marshal.c"
    pyFns := ["PyMarshal_ReadObjectFromString", "r_object", "read_object"]
    statement := "For every input and every reader configuration whose code constructor does not itself raise it, PyMarshal_ReadObjectFromString never gives ValueError 'unmarshalling code objects is disallowed': it fixes allow_code = 1, and every other error r_object raises has another class or message."
    source := "C API, Doc/c-api/marshal.rst; Python/marshal.c:1590, :1907-1925"
    status := .proven, prop := ``NeverDisallowed, thm := some ``neverDisallowed_proven
    notes := "Proven by walking rObject, readTuple, fillSlots, dictLoop, setLoop and codeField (NoDisallowed.lean, NoErr over the reader) with allow_code = 1: the guard at TYPE_CODE is dead, and the errors of the byte readers, the size checks, the reference list, the hash and compare helpers, the UTF-8 decoder and strtod are all other exceptions. The only assumption is the abstract Cfg.newCode (_PyCode_Validate, _PyCode_New), which models CPython functions that never raise that message. Together with marshal-read-entry-allow-code (the allow_code = 0 run is this run or that error) this is the all-input content of the C entry point." },
  { id := "marshal-read-entry-allow-code", pyFile := "Python/marshal.c"
    pyFns := ["PyMarshal_ReadObjectFromString", "r_object", "read_object"]
    statement := "For every input and reader configuration, marshal.loads(data, allow_code=False) either gives exactly what PyMarshal_ReadObjectFromString (allow_code=True) gives, or raises ValueError 'unmarshalling code objects is disallowed': the allow_code flag changes nothing else about what r_object reads."
    source := "C API, Doc/c-api/marshal.rst; Python/marshal.c:1590, :1907-1925"
    status := .proven, prop := ``CodeAllowedOnly, thm := some ``codeAllowedOnly_proven
    notes := "Proved by walking both readers together (CodeAllowed.lean, relation Alt closed under the monad): the two runs are the same computation until TYPE_CODE, and the false run raises there. It does not say the allow_code=True run cannot raise that message: the abstract Cfg.newCode (_PyCode_Validate, _PyCode_New) is an input and could, in the model, return any error; CPython's does not. The statement replaces single examples (the lone byte c) as the all-input content of the C entry point." },
  { id := "marshal-r-object-codes", pyFile := "Python/marshal.c"
    pyFns := ["r_object"]
    statement := "r_object: a code whose low seven bits are none of the thirty accepted type codes is ValueError 'bad marshal data (unknown type code)' for every following byte and every fuel; N, S, ., F, T with or without FLAG_REF read one byte, give None, StopIteration, Ellipsis, False, True and register nothing; TYPE_STRING with a 32-bit length reads one new bytes object with those bytes, a short ASCII string (z, Z) reads one new str, and a binary float (g) reads its eight bytes as one new float, each registered exactly when FLAG_REF is set."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:1199-1783"
    status := .proven, prop := ``RObjectTypeCodes, thm := some ``rObjectTypeCodes_proven
    notes := "Per-type content of r_object for the code table. The payloads of the other codes are covered by the family entries (marshal-reader-ints, -long64, -floats, -bytes, marshal-r-ref, the int round trip); the containers of atoms (marshal-reader-tuples, -tuple-slice, -lists, -dicts, -frozendicts, -sets) and every str (marshal-reader-str, marshal-leaf-roundtrips) have their own entries; text floats and complex numbers are marshal-reader-text-floats (composition only), and code objects and containers of containers are marshal-code-roundtrip and marshal-nested-roundtrip." },
  { id := "marshal-w-complex-types", pyFile := "Python/marshal.c"
    pyFns := ["w_complex_object", "w_object", "_PyMarshal_WriteObjectToString", "w_string", "w_pstring", "w_short_pstring", "w_float_bin", "w_ref"]
    statement := "For every str (code points up to 0x10FFFF, lengths within SIZE32_MAX), bytearray and complex object, marshal.dumps writes: for a str, z or Z (ASCII under 256 characters from version 4; interned is Z), a or A (longer ASCII), t (interned, version 3 and up) or u, with FLAG_REF if w_ref asked for it, then a one-byte length and the ASCII, a 32-bit length and the ASCII, or the 32-bit length of the UTF-8 bytes and those; for a bytearray, s, the 32-bit length and the bytes; for a complex number from version 2, y and the two little-endian doubles."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:500-776"
    status := .proven, prop := ``WriterTypes, thm := some ``writerTypes_proven
    notes := "Per-type content of w_complex_object for the leaf types the earlier entries do not cover (bytes, float, int are marshal-dumps-outcomes and marshal-w-pylong); tuples, lists, dicts, sets, frozensets and slices of atoms are marshal-w-containers, -w-sets and -w-mappings; code objects, and containers of containers, have no per-type statement beyond their bodies being walked by marshal-dumps-fuel. Version 0 and 1 complex numbers (text) are in marshal-reader-text-floats." },
  { id := "marshal-reader-text-floats", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_float_str"]
    statement := "TYPE_FLOAT ('f', or 0xe6) reads one r_float_str and allocates one float; TYPE_COMPLEX ('x', or 0xf8) reads two and allocates one complex number (the heap and the reference list as r_float_str left them); an exception of the first or second r_float_str is the exception of r_object. And w_complex_object of a complex number below version 2 is 'x', w_float_str of the real part and of the imaginary part."
    source := "marshal format (versions 0 and 1 write floats as text), Doc/library/marshal.rst; Python/marshal.c:1278-1330, :500-776"
    status := .proven, prop := ``ReaderTextFloats, thm := some ``readerTextFloats_proven
    notes := "Compositional: the numeric content of r_float_str and w_float_str (PyOS_string_to_double, the 17-digit text) is the open part (marshal-float-str-roundtrip), and the statements take what r_float_str does as hypotheses, for every outcome; so the failure paths of the two arms are stated, and the composition cannot be satisfied by an arm that ignores r_float_str. The text round trip of a float or complex number stays open with marshal-float-str-roundtrip." },
  { id := "marshal-code-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref"]
    statement := "For a code object of the heap with six 32-bit integer fields and ten object fields (code, consts, names, localsplusnames, localspluskinds, filename, name, qualname, linetable, exceptiontable) that are each a tree of atoms, tuples, lists, ints, bytes, floats, complex numbers or strings with no shared object, written with allow_code=True and read by a reader that allows code and whose code constructor accepts the fields it is given: marshal.dumps writes exactly TYPE_CODE, the six integers and the fields in the order of w_complex_object, and marshal.loads of those bytes reads the code object (allocated after everything its fields allocate) and returns it."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:1592-1726, :715-745"
    status := .proven, prop := ``CodeRoundTrip, thm := some ``codeRoundTrip_proven
    notes := "The reader walks the sixteen reads of the TYPE_CODE branch in order (rLong, codeField) with the specification of each field, and the writer walks w_complex_object's code branch with the writes of each field and wComplete. The code constructor is abstract (Cfg.newCode, _PyCode_New): the hypothesis is that it accepts the fields, which the heap read provides it with at the moment of the call (the whole heap read so far). Nested code objects (a code object in consts) are covered by marshal-nested-roundtrip, where a code object is a node of the trees (Rt.code), so a module's code object with its functions' code objects as constants round-trips under the same preconditions (no sharing). FLAG_REF on the code object and shared constants (every interned str, small ints, the constants tuple of a compiled module) are sharing cases, not covered." },
  { id := "marshal-shared-frozensets-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, for a list (not shared) of any length whose items are references to non-empty frozensets of atoms stored in the order the writer writes them (ascending bytes), written by a writer whose audit hook passes every element, with reference counts above one and any pattern of repetition, marshal.dumps writes '[', the count, and for each item '>' with FLAG_REF (190), the count and the elements' bytes at its first visit, or TYPE_REF with the table index of its first visit at every later one; marshal.loads of those bytes reads a list whose slots are the addresses of the distinct frozensets in order of first visit, with the same sharing as the input."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1532-1551, :1535-1590"
    status := .proven, prop := ``SharedFrozensetsRoundTrip, thm := some ``sharedFrozensetsRoundTrip_proven
    notes := "The frozenset instance of the generic shared-item loops, which now pass the leaf's read the fact that the reference table is not full (the frozenset branch reserves its entry first). Checked against CPython 3.15.2: marshal.dumps([f1, f2, f1], 4) with f1 = frozenset([None, True]) and f2 = frozenset([False]) is [91,3,0,0,0, 190,2,0,0,0,78,84, 190,1,0,0,0,70, 114,0,0,0,0] and the first and third loaded items are identical."
  },
  { id := "marshal-shared-graph-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, for any finite object graph of lists, ints and constants (None, StopIteration, Ellipsis, False, True) where every heap object is shared (reference count above one), including arbitrary cycles, marshal.dumps writes the depth-first traversal with FLAG_REF at each first visit and TYPE_REF at each repeat visit, and marshal.loads of those bytes returns the renumbered root and a heap equal to the written objects renumbered in first-visit order."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :500-776, :1186-1196, :1199-1783"
    status := .proven, prop := ``PyLean.Pickle.Marshal.SharedGraphRoundTrip, thm := some ``PyLean.Pickle.Marshal.sharedGraphRoundTrip_proven
    notes := "Generalizes RingRoundTrip and the fixed-shape cycle theorems to arbitrary finite graphs V of lists, ints and constants with arbitrary sharing and cycles: dfsVal computes the exact bytes and first-visit order P, and loads produces P.map (fun a => renumObj P (h.get a)). Checked against CPython 3.15.2: a=[]; b=[]; x=int('100001'); a.extend([b, x, None]); b.extend([a, x]); marshal.dumps(a, 4) is [219, 3, 0, 0, 0, 219, 2, 0, 0, 0, 114, 0, 0, 0, 0, 233, 161, 134, 1, 0, 114, 2, 0, 0, 0, 78] and loads restores the cycle and shared int."
  },
  { id := "marshal-mixed-sharing-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, for any tree (or DAG) of lists, ints and constants where each heap object is independently either unique (written without FLAG_REF, not registered in the reference table) or shared (written with FLAG_REF on first visit and TYPE_REF on subsequent visits), marshal.dumps writes the mixed-sharing walk bytes and marshal.loads of those bytes returns the corresponding loaded root and heap with sharing preserved."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :500-776, :1186-1196, :1199-1783"
    status := .proven, prop := ``PyLean.Pickle.Marshal.MixedSharingRoundTrip, thm := some ``PyLean.Pickle.Marshal.mixedSharingRoundTrip_proven
    notes := "Covers arbitrary trees (MixTree) mixing unique and shared lists, ints and constants: mixVal tracks the next loaded heap address separately from the shared-object reference table P. Checked against CPython 3.15.2: y=int('100001'); marshal.dumps([[y, None], [y, int('100002')]], 4) is [91, 2, 0, 0, 0, 91, 2, 0, 0, 0, 233, 161, 134, 1, 0, 78, 91, 2, 0, 0, 0, 114, 0, 0, 0, 0, 105, 162, 134, 1, 0] and loads preserves y's identity across both sublists."
  },
  { id := "marshal-shared-empty-tuple-dict", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "For every version 3 or later and every tree or KD-keyed dict (including empty-tuple keys, nested tuples containing empty tuples, and tuples with cross-type-equal earlier items) under CPython's real sharing of the empty-tuple singleton (WGoodE: wcfg.unique Val.emptyTuple = false while all other objects are unique): marshal.dumps registers () with FLAG_REF on its first occurrence ([169, 0] from version 4, [168, 0, 0, 0, 0] at version 3) and emits TYPE_REF ([114, 0, 0, 0, 0]) on every subsequent occurrence, and marshal.loads of those bytes recovers the root and heap."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:412-436, :1426-1459, :1745-1771"
    status := .proven, prop := ``PyLean.Pickle.Marshal.SharedEmptyTupleDictRoundTrip, thm := some ``PyLean.Pickle.Marshal.sharedEmptyTupleDictRoundTrip_proven
    notes := "Threads the 1-bit empty-tuple reference table state (refsOf/tableOf, RSpec.okS, WritesS, RtS, PairsOkS, dictLoopMS_specs) through KD-keyed dicts and nested tuples. Witnesses sharedEmptyTupDict_v4_witness and sharedEmptyTupDict_v3_witness match CPython 3.15.2 bytes for {(): None, ((), 100001): True} at versions 4 ([123, 169, 0, 78, 41, 2, 114, 0, 0, 0, 0, 105, 161, 134, 1, 0, 84, 48]) and 3 ([123, 168, 0, 0, 0, 0, 78, 40, 2, 0, 0, 0, 114, 0, 0, 0, 0, 105, 161, 134, 1, 0, 84, 48])."
  },
  { id := "marshal-shared-singletons-dict", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "For every version 3 or later and every graph of atoms, ints, bytes, floats, non-interned strings, empty and non-empty tuples, lists, and KD-keyed dicts (including empty-tuple keys, nested tuples, cross-type-equal earlier items, shared containers, and cycles through lists/dicts) under an arbitrary wcfg.unique predicate where shared objects are registered with FLAG_REF on first visit and referenced via TYPE_REF on subsequent visits: marshal.dumps writes the exact reference-table-threaded bytes and marshal.loads recovers the root and heap."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:412-436, :1426-1459, :1745-1771"
    status := .proven, prop := ``PyLean.Pickle.Marshal.SharedSingletonsDictRoundTrip, thm := some ``PyLean.Pickle.Marshal.sharedSingletonsDictRoundTrip_proven
    notes := "Generalizes marshal-shared-empty-tuple-dict to arbitrary reference tables (RSpec.okR, WritesR, RtR, PairsOkR, dictLoopMR_specs), adding floats (floatLeafS), non-interned strings (strLeafS), lists (listSpec_okR, RtR.lst), shared ints (intRefSpec, RtR.intRefFirst), shared FLAG_REF containers (tupleSRefSpec, tupleLRefSpec, listRefSpec, dictMSRefSpec; RtR.tupSRef/tupLRef/lstRef/dictMSRef), and general TYPE_REF backreferences (backrefSpec, RtR.backref), including cycles through lists and dicts. Witnesses edgeTupDict_v4_witness ({(): None, ((), 100001): True, (True, 100001): False, (1, 100002): None}, 40 bytes) and cyclicEmptyTupDict_v4_witness (d={}; d[()]=d, [251, 169, 0, 114, 0, 0, 0, 0, 48]) match CPython 3.15.2 at version 4."
  },
  { id := "marshal-shared-long-str-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 4 or later, for a list (not shared) of any length whose items are references to ASCII strings of 256 characters or more that are not interned and not cached singletons, with reference counts above one and any pattern of repetition, marshal.dumps writes '[', the count, and for each item 'a' with FLAG_REF (225), a 32-bit length and the characters at its first visit, or TYPE_REF with the table index of its first visit at every later one; marshal.loads of those bytes reads a list whose slots are the addresses of the distinct strings in order of first visit, with the same sharing as the input."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1355-1387, :1535-1590"
    status := .proven, prop := ``SharedLongStrRoundTrip, thm := some ``sharedLongStrRoundTrip_proven
    notes := "The long ASCII string instance of the generic shared-item loops (strL_W, strL_R). Checked against CPython 3.15.2: marshal.dumps([s, t, s], 4) with s a 300-character and t a 256-character string built at run time starts [91,3,0,0,0, 225,44,1,0,0, 97, ...] and ends with TYPE_REF 0, and the first and third loaded items are identical."
  },
  { id := "marshal-shared-tuples-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 4 or later, for a list (not shared) of any length whose items are references to tuples of 1 to 255 atoms with reference counts above one, with any pattern of repetition, marshal.dumps writes '[', the count, and for each item ')' with FLAG_REF (169), a one-byte count and the atoms' bytes at its first visit, or TYPE_REF with the table index of its first visit at every later one; marshal.loads of those bytes reads a list whose slots are the addresses of the distinct tuples in order of first visit with the same sharing as the input and each distinct object holding its contents."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1426-1459, :1535-1590"
    status := .proven, prop := ``SharedTuplesRoundTrip, thm := some ``sharedTuplesRoundTrip_proven
    notes := "Instance of the generic shared-item loops (tup_W from marshal-shared-short-tuple-roundtrip, tup_R from rObject_smalltuple). Checked against CPython 3.15.2: marshal.dumps([t1, t2, t1], 4) with t1 = (None, True) and t2 = (False,) is [91,3,0,0,0, 169,2,78,84, 169,1,70, 114,0,0,0,0] and the first and third loaded items are identical."
  },
  { id := "marshal-shared-dicts-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, for a list (not shared) of any length whose items are references to dicts whose keys are distinct atoms and whose values are atoms, with reference counts above one and any pattern of repetition, marshal.dumps writes '[', the count, and for each item '{' with FLAG_REF (251), the pairs' bytes and the NULL byte at its first visit, or TYPE_REF with the table index of its first visit at every later one; marshal.loads of those bytes reads a list whose slots are the addresses of the distinct dicts in order of first visit with the same sharing as the input and each distinct object holding its contents."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1488-1537, :1535-1590"
    status := .proven, prop := ``SharedDictsRoundTrip, thm := some ``sharedDictsRoundTrip_proven
    notes := "Instance of the generic shared-item loops (dict_W from marshal-shared-dict-roundtrip, dict_R from rObject_dict). Checked against CPython 3.15.2: marshal.dumps([d1, d2, d1], 4) with d1 = {None: True} and d2 = {False: None} is [91,3,0,0,0, 251,78,84,48, 251,70,78,48, 114,0,0,0,0] and the first and third loaded items are identical."
  },
  { id := "marshal-shared-sets-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, for a list (not shared) of any length whose items are references to sets of atoms stored in the order the writer writes them (ascending bytes), written by a writer whose audit hook passes every element, with reference counts above one and any pattern of repetition, marshal.dumps writes '[', the count, and for each item '<' with FLAG_REF (188), the count and the elements' bytes at its first visit, or TYPE_REF with the table index of its first visit at every later one; marshal.loads of those bytes reads a list whose slots are the addresses of the distinct sets in order of first visit with the same sharing as the input and each distinct object holding its contents."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1532-1551, :1535-1590"
    status := .proven, prop := ``SharedSetsRoundTrip, thm := some ``sharedSetsRoundTrip_proven
    notes := "Instance of the generic shared-item loops (set_node_writes_flag from marshal-shared-set-roundtrip, set_R from rObject_set). Checked against CPython 3.15.2: marshal.dumps([s1, s2, s1], 4) with s1 = {None, True} and s2 = {False} is [91,3,0,0,0, 188,2,0,0,0,78,84, 188,1,0,0,0,70, 114,0,0,0,0] and the first and third loaded items are identical."
  },
  { id := "marshal-shared-lists-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, for a list (not shared) of any length whose items are references to lists of atoms (None, StopIteration, Ellipsis, False, True) with reference counts above one, with any pattern of repetition, marshal.dumps writes '[', the count, and for each item '[' with FLAG_REF (219), its count and its atoms' bytes at its first visit, or TYPE_REF with the table index of its first visit at every later one; marshal.loads of those bytes reads a list whose slots are the addresses of the distinct lists in order of first visit, with the same sharing as the input and each distinct list holding its atoms."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1535-1590"
    status := .proven, prop := ``SharedListsRoundTrip, thm := some ``sharedListsRoundTrip_proven
    notes := "Shared containers (not only leaves) in a list: a list of atoms adds one heap object and one reference entry, so it is a leaf of the generic shared-item loops (list_W from marshal-shared-list-roundtrip, list_R from rObject_list), with the fuel the inner list's read needs passed as the generic loops' F0. Checked against CPython 3.15.2: marshal.dumps([l1, l2, l1], v) with l1 = [None, True] and l2 = [False] at versions 3 and 4 is [91,3,0,0,0, 219,2,0,0,0,78,84, 219,1,0,0,0,70, 114,0,0,0,0], and the first and third loaded items are identical. Tuples, dicts and sets of atoms as shared items need only their own writer and reader lemmas. A shared container whose items are themselves shared objects is the tree case, not covered."
  },
  { id := "marshal-shared-complex-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, for a list (not shared) of any length whose items are references to complex objects with reference counts above one, with any pattern of repetition, marshal.dumps writes '[', the count, and for each item 'y' with FLAG_REF (249) and the sixteen bytes of the two doubles at its first visit, or TYPE_REF with the table index of its first visit at every later one; marshal.loads of those bytes reads a list whose slots are the addresses of the distinct complex numbers in order of first visit, with the same sharing as the input."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1264-1292, :1535-1590"
    status := .proven, prop := ``SharedComplexRoundTrip, thm := some ``sharedComplexRoundTrip_proven
    notes := "The complex instance of the generic shared-leaf loops (complex_W, complex_R). Checked against CPython 3.15.2: marshal.dumps([z, w, z], 4) with z = complex(1.5, 2.5) and w = complex(3, 4) starts [91,3,0,0,0, 249, ...] and ends [114,0,0,0,0]; the first and third loaded items are identical."
  },
  { id := "marshal-shared-unicode-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, for a list (not shared) of any length whose items are references to strings that are written as 'u' (every string at version 3, a non-ASCII string from version 4; any code points up to U+10FFFF, lone surrogates included), not interned and not cached singletons, with reference counts above one and any pattern of repetition, marshal.dumps writes '[', the count, and for each item 'u' with FLAG_REF (245), the 32-bit UTF-8 byte count and the UTF-8 bytes at its first visit, or TYPE_REF with the table index of its first visit at every later one; marshal.loads of those bytes reads a list whose slots are the addresses of the distinct strings in order of first visit, with the same sharing as the input."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1389-1423, :1535-1590"
    status := .proven, prop := ``SharedUnicodeRoundTrip, thm := some ``sharedUnicodeRoundTrip_proven
    notes := "The unicode instance of the generic shared-leaf loops (uni_W, uni_R; the decoder round trip is marshal-reader-str). Checked against CPython 3.15.2: marshal.dumps([s, t, s], v) with s = ''.join(['é', 'x']) and t = ''.join(['ü', 'y', 'z']) at versions 3 and 4 is [91,3,0,0,0, 245,3,0,0,0,195,169,120, 245,4,0,0,0,195,188,121,122, 114,0,0,0,0], and the first and third loaded items are identical."
  },
  { id := "marshal-shared-floats-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, for a list (not shared) of any length whose items are references to float objects with reference counts above one, with any pattern of repetition, marshal.dumps writes '[', the count, and for each item 'g' with FLAG_REF (231) and the eight bytes of the double at its first visit, or TYPE_REF with the table index of its first visit at every later one; marshal.loads of those bytes reads a list whose slots are the addresses of the distinct floats in order of first visit. Two slots are the same object exactly when the two items were, and the object at an item's slot is the float of that item."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1237-1262, :1535-1590"
    status := .proven, prop := ``SharedFloatsRoundTrip, thm := some ``sharedFloatsRoundTrip_proven
    notes := "The float instance of the generic shared-leaf loops (marshal-shared-interned-str-roundtrip): float_W (the binary float branch of w_complex_object with the flag byte set) and float_R (r_object's TYPE_BINARY_FLOAT branch, flagged). Checked against CPython 3.15.2: marshal.dumps([x, y, x], 4) with x = float('1.5') and y = float('2.5') is [91,3,0,0,0, 231,0,0,0,0,0,0,248,63, 231,0,0,0,0,0,0,4,64, 114,0,0,0,0] and the first and third loaded items are identical. Below version 3 there is no reference table, so a repeated float is written twice."
  },
  { id := "marshal-shared-str-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 4 or later, for a list (not shared) of any length whose items are references to ASCII strings of fewer than 256 characters that are not interned and not one of the cached singletons (the empty string and the Latin-1 characters), with reference counts above one and any pattern of repetition, marshal.dumps writes '[', the count, and for each item 'z' with FLAG_REF (250), the length and the characters at its first visit, or TYPE_REF with the table index of its first visit at every later one; marshal.loads of those bytes reads a list whose slots are the addresses of the distinct strings in order of first visit. Two slots are the same object exactly when the two items were, and the object at an item's slot is the string of that item."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1355-1387, :1535-1590"
    status := .proven, prop := ``SharedStrRoundTrip, thm := some ``sharedStrRoundTrip_proven
    notes := "The non-interned string instance of the generic shared-leaf loops: strN_W and strN_R. The cached singletons are excluded because w_ref treats them as interned. Checked against CPython 3.15.2: marshal.dumps([s, t, s], 4) with s = ''.join(['a', 'bc']) and t = ''.join(['d', 'e', 'f']) is [91,3,0,0,0, 250,3,97,98,99, 250,3,100,101,102, 114,0,0,0,0] and the first and third loaded items are identical."
  },
  { id := "marshal-shared-bytes-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, for a list (not shared) of any length whose items are references to bytes objects with reference counts above one, with any pattern of repetition, marshal.dumps writes '[', the count, and for each item 's' with FLAG_REF (243), the 32-bit length and the bytes at its first visit, or TYPE_REF with the table index of its first visit at every later one; marshal.loads of those bytes reads a list whose slots are the addresses of the distinct bytes objects in order of first visit, in a heap of the list and one bytes object for each distinct object. Two slots are the same object exactly when the two items were, and the object at an item's slot is the bytes of that item."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1330-1345, :1535-1590"
    status := .proven, prop := ``SharedBytesRoundTrip, thm := some ``sharedBytesRoundTrip_proven
    notes := "The bytes instance of the generic shared-leaf loops (marshal-shared-interned-str-roundtrip): bytes_W (the body of w_complex_object's bytes branch with the flag byte set) and bytes_R (r_object's TYPE_STRING branch, flagged). Checked against CPython 3.15.2: marshal.dumps([a, b, a, a], 3) with a = bytes([1, 2]) and b = bytes([3]) is [91,4,0,0,0, 243,2,0,0,0,1,2, 243,1,0,0,0,3, 114,0,0,0,0, 114,0,0,0,0] and a is the first, third and fourth loaded item."
  },
  { id := "marshal-shared-interned-str-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 4 or later, for a list (not shared) of any length whose items are references to interned ASCII strings of fewer than 256 characters, with any pattern of repetition, marshal.dumps writes '[', the count, and for each item 'Z' with FLAG_REF, the length and the characters at its first visit (an interned string is registered in the reference table whatever its reference count), or TYPE_REF with the table index of its first visit at every later one; marshal.loads of those bytes reads a list whose slots are the addresses of the distinct strings in order of first visit, in a heap of the list and one interned string for each distinct string. Two slots are the same object exactly when the two items were, and the object at an item's slot is the interned string of that item."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1355-1387, :1535-1590"
    status := .proven, prop := ``SharedInternedStrRoundTrip, thm := some ``sharedInternedStrRoundTrip_proven
    notes := "marshal-shared-leaves-roundtrip made generic in the leaf kind: wItemsG and fillG take, for each address, the bytes the leaf is written with at its first visit (FLAG_REF set), a writer lemma for that body and a reader lemma for it, and the pool invariants of the int version carry over; wObject_first_h and wObject_second_h state the first and later visits with the condition of w_ref (unique and not interned) as a hypothesis, which an interned string never meets. Instantiated here for short ASCII interned strings (strI_W, strI_R: 'Z' + 128 with the one-byte length). Checked against CPython 3.15.2: marshal.dumps([a, b, a], 4) with a = sys.intern('ab') and b = sys.intern('cd') is [91,3,0,0,0, 218,2,97,98, 218,2,99,100, 114,0,0,0,0] and the loaded first and third items are identical. The other leaf types (long strings, bytes, floats, complex numbers) and non-interned strings shared by reference count need only their own writer and reader lemmas with FLAG_REF set; the loop proofs are done. Not covered: sharing inside a larger tree."
  },
  { id := "marshal-ring-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, for any n >= 1, a ring of n lists (list i holds just list (i+1) mod n; n = 1 is a list that contains itself), all with a reference count above one, is written as '[' with FLAG_REF and the count 1 for each of the n lists in order, then TYPE_REF and the table index 0; marshal.loads of those bytes reads n lists, list i holding list (i+1) mod n. The writer needs n + 1 C frames (and n + 1 within MAX_MARSHAL_STACK_DEPTH)."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1535-1590"
    status := .proven, prop := ``RingRoundTrip, thm := some ``ringRoundTrip_proven
    notes := "The cycle of every length, by induction on the number of lists still to be written or read: the writer's table has i entries when list i is visited (ring_w, ring_node: wObject_shared_first_dep with the body written after its own entry), and the reader's heap holds the i + 1 lists allocated so far, none of their slots filled, when list i's item is read (ring_fill); the innermost TYPE_REF finds entry 0. Includes marshal-self-list-roundtrip (n = 1), marshal-cycle2-roundtrip (n = 2) and marshal-cycle3-roundtrip (n = 3). Checked against CPython 3.15.2 for n = 1, 2, 4, 7 at versions 3 and 5 (all lists kept alive by another reference): the bytes are [219, 1,0,0,0] n times and then [114, 0,0,0,0], and walking n items from the loaded list returns it. The same cycle with the interior lists referenced once is written without FLAG_REF on them and is not this statement (unique true for them). Not covered: rings through tuples or dicts of any length, rings with extra items."
  },
  { id := "marshal-shared-leaves-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, for a list (not shared) of any length whose items are references to int objects with reference counts above one, with any pattern of repetition, marshal.dumps writes '[', the count, and for each item the int with FLAG_REF at its first visit or TYPE_REF with the table index of its first visit at every later one; marshal.loads of those bytes reads a list whose slots are the addresses of the distinct ints in order of first visit, in a heap of the list and one int for each distinct object. Two slots are the same object exactly when the two items were, and the object at an item's slot is the int of that item."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1535-1590"
    status := .proven, prop := ``SharedLeavesRoundTrip, thm := some ``sharedLeavesRoundTrip_proven
    notes := "Generalizes marshal-shared-roundtrip (the same int twice) to any sharing pattern: the writer's table is threaded through the item loop (wItems_shared, by induction over the items, with the pool of first visits as the loop invariant: tblFrom), the reader's reference table and heap grow in step as the item loop reads flagged ints and back-references (fill_shared, poolRefs, poolObjs), and the loaded list's slots are determined by the pool (slotsOf, slotsOf_eq, sharing_preserved). Checked against CPython 3.15.2: marshal.dumps([x, y, x, x, y]) with x = 10**20 and y = 10**21 (versions 3 and 4) writes the two ints with FLAG_REF and then TYPE_REF 0, 0, 1, and the loaded items satisfy r[0] is r[2] is r[3] and r[1] is r[4]. Only int leaves: strings and the other leaf types follow the same pattern (the entry of marshal-nested-leaves has the per-type reads and writes) but are not stated, nor is sharing of containers inside a larger tree."
  },
  { id := "marshal-cycle-tuple-dict-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 4 or later, a cycle through a tuple and a dict dumped from the tuple (d = {}; t = (d,); d[None] = t; dumps(t)), both with a reference count above one, is written as ')' with FLAG_REF, the count 1, '{' with FLAG_REF, the key's byte, TYPE_REF and the table index 0, and the NULL byte; marshal.loads of those bytes reads a tuple whose one item is a dict whose one value is that tuple."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1426-1459, :1488-1537"
    status := .proven, prop := ``CycleTupleDictRoundTrip, thm := some ``cycleTupleDictRoundTrip_proven
    notes := "marshal-cycle-list-dict-roundtrip with a tuple at the root: the reader registers the root tuple at allocation, so the dict's value (a TYPE_REF to index 0) finds the tuple while it is still being filled. Checked against CPython 3.15.2: marshal.dumps(t) at versions 4 and 5 is [169, 1, 251, 78, 114, 0,0,0,0, 48] and t[0][None] is t after loading."
  },
  { id := "marshal-cycle-dict-tuple-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 4 or later, a cycle through a dict and a tuple dumped from the dict (d = {}; t = (d,); d[None] = t; dumps(d)), both with a reference count above one, is written as '{' with FLAG_REF, the key's byte, ')' with FLAG_REF, the count 1, TYPE_REF and the table index 0, and the NULL byte; marshal.loads of those bytes reads a dict whose one value is a tuple whose one item is that dict."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1426-1459, :1488-1537"
    status := .proven, prop := ``CycleDictTupleRoundTrip, thm := some ``cycleDictTupleRoundTrip_proven
    notes := "marshal-cycle-dict-list-roundtrip with a tuple as the dict's value: the reader's TYPE_SMALL_TUPLE branch registers the tuple when it allocates it, so the TYPE_REF to the dict inside it finds the (still empty) dict. Checked against CPython 3.15.2: marshal.dumps(d) at versions 4 and 5 is [251, 78, 169, 1, 114, 0,0,0,0, 48] and d[None][0] is d after loading."
  },
  { id := "marshal-cycle-dict-list-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, a cycle through a dict and a list dumped from the dict (d = {}; a = [d]; d[None] = a; dumps(d)), both with a reference count above one, is written as '{' with FLAG_REF, the key's byte, '[' with FLAG_REF, the count 1, TYPE_REF and the table index 0, and the NULL byte; marshal.loads of those bytes reads a dict whose one value is a list whose one item is that dict."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1488-1537, :1535-1590"
    status := .proven, prop := ``CycleDictListRoundTrip, thm := some ``cycleDictListRoundTrip_proven
    notes := "marshal-cycle-list-dict-roundtrip with the dict at the root: inside the dict's item loop the value is read as a list (registered at allocation) whose own item is a TYPE_REF to the dict, which is still empty; PyDict_SetItem then stores the list. Checked against CPython 3.15.2: marshal.dumps(d) at versions 3 and 4 is [251, 78, 219, 1,0,0,0, 114, 0,0,0,0, 48] and d[None][0] is d after loading."
  },
  { id := "marshal-cycle-list-dict-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, a cycle through a list and a dict (d = {}; a = [d]; d[None] = a; dumps(a)), both with a reference count above one, is written as '[' with FLAG_REF, the count 1, '{' with FLAG_REF, the key's byte, TYPE_REF and the table index 0, and the NULL byte; marshal.loads of those bytes reads a list whose one item is a dict whose one value is that list."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1488-1537, :1535-1590"
    status := .proven, prop := ``CycleListDictRoundTrip, thm := some ``cycleListDictRoundTrip_proven
    notes := "marshal-cycle2-roundtrip with the inner object a dict (marshal-self-dict-roundtrip is the dict that contains itself): the reader registers the dict at allocation, reads the key, then the value through TYPE_REF to the list still being filled, and calls PyDict_SetItem with the list as the value (only keys are hashed). Checked against CPython 3.15.2: marshal.dumps(a) at versions 3 and 4 is [219, 1,0,0,0, 251, 78, 114,0,0,0,0, 48] and a[0][None] is a after loading. Not covered: dict keys that take part in the cycle (unhashable), cycles through sets, longer cycles."
  },
  { id := "marshal-cycle3-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, a cycle through three lists (a = []; b = [a]; c = [b]; a.append(c); dumps(a)), all with a reference count above one, is written as '[' with FLAG_REF and the count 1 three times, then TYPE_REF and the table index 0; marshal.loads of those bytes reads three lists, each holding the next and the last holding the first."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1535-1590"
    status := .proven, prop := ``Cycle3RoundTrip, thm := some ``cycle3RoundTrip_proven
    notes := "marshal-cycle2-roundtrip one level deeper: the writer's table has three entries when the last item finds entry 0 (wObject_shared_first_dep nested three times), the reader's refs table has three entries when the innermost TYPE_REF reads entry 0 (the fills are cyc3C_fill, cyc3B_fill, cyc3A_fill). Needs room for four C frames in the writer. Checked against CPython 3.15.2: marshal.dumps(a) at versions 3 and 4 is [219, 1,0,0,0, 219, 1,0,0,0, 219, 1,0,0,0, 114, 0,0,0,0] and a[0][0][0] is a after loading. Longer cycles follow the same pattern, one more nesting each; the statement for every length n is not stated."
  },
  { id := "marshal-cycle-tuple-list-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 4 or later, a cycle through a tuple and a list dumped from the tuple (l = []; t = (l,); l.append(t); dumps(t)), both with a reference count above one, is written as ')' with FLAG_REF, the count 1, '[' with FLAG_REF, the count 1, then TYPE_REF and the table index 0; marshal.loads of those bytes reads a tuple whose one item is a list whose one item is that tuple."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1426-1459, :1535-1590"
    status := .proven, prop := ``CycleTupleListRoundTrip, thm := some ``cycleTupleListRoundTrip_proven
    notes := "marshal-cycle-list-tuple-roundtrip with the tuple at the root: the reader registers the root tuple at allocation (r_ref in readTuple, before its item is read), so the list's TYPE_REF finds it while it is still being built. Checked against CPython 3.15.2: marshal.dumps(t) at versions 4 and 5 is [169, 1, 219, 1,0,0,0, 114, 0,0,0,0] and t[0][0] is t after loading."
  },
  { id := "marshal-cycle-list-tuple-long-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 (where tuples have no short form), a cycle through a list and a tuple (l = []; t = (l,); l.append(t)), both with a reference count above one, is written as '[' with FLAG_REF, the count 1, '(' with FLAG_REF and a 32-bit count 1, then TYPE_REF and the table index 0; marshal.loads of those bytes reads a list whose one item is a tuple whose one item is that list."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1426-1459, :1535-1590"
    status := .proven, prop := ``CycleListTupleLongRoundTrip, thm := some ``cycleListTupleLongRoundTrip_proven
    notes := "The long tuple form of marshal-cycle-list-tuple-roundtrip: the writer's header is '(' + flag and a 32-bit count, the reader's TYPE_TUPLE branch reads the count (rLong, checkSize) and then allocates and registers the tuple. Checked against CPython 3.15.2: marshal.dumps(l, 3) is [219, 1,0,0,0, 168, 1,0,0,0, 114, 0,0,0,0] and l[0][0] is l after loading. At version 4 and later a tuple of fewer than 256 items always takes the short form, so this is the version 3 case."
  },
  { id := "marshal-cycle-list-tuple-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 4 or later, a cycle through a list and a tuple (l = []; t = (l,); l.append(t)), both with a reference count above one, is written as '[' with FLAG_REF, the count 1, ')' with FLAG_REF, the count 1, then TYPE_REF and the table index 0; marshal.loads of those bytes reads a list whose one item is a tuple whose one item is that list: the heap has the list and the tuple and each holds the other."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1426-1459, :1535-1590"
    status := .proven, prop := ``CycleListTupleRoundTrip, thm := some ``cycleListTupleRoundTrip_proven
    notes := "marshal-cycle2-roundtrip with the inner object a tuple: the reader's TYPE_SMALL_TUPLE branch allocates the tuple and registers it (r_ref) before reading its item, which is what lets a tuple take part in a cycle at all, and the writer registers it before its items. Checked against CPython 3.15.2: marshal.dumps(l) at versions 4 and 5 is [219, 1,0,0,0, 169, 1, 114, 0,0,0,0] and l[0][0] is l after loading. Not covered: the tuple as the root (the reader then reserves the slot first), longer cycles, long-form tuples."
  },
  { id := "marshal-shared-frozenset-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, a list of two items that are the same non-empty frozenset of atoms, stored in the order the writer writes them (ascending bytes) and written by a writer whose audit hook passes every element, the list not shared and the frozenset shared, is written as '[', the count 2, the frozenset with FLAG_REF ('>' with the high bit, the count and the elements' bytes in ascending order), then TYPE_REF and the index 0; marshal.loads of those bytes reads a list whose two slots are the one frozenset (the same heap address), in a heap of just the list and that frozenset."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1532-1551, :1535-1590"
    status := .proven, prop := ``SharedFrozensetRoundTrip, thm := some ``sharedFrozensetRoundTrip_proven
    notes := "marshal-shared-set-roundtrip for a frozenset: the writer's branch is the same as for a set with the byte 62 for '>' (fset_node_writes_flag), and the reader's TYPE_FROZENSET branch (marshal-reader-sets) registers the reference entry before the elements are read. The empty frozenset is excluded (it is the singleton, a value not a heap object, marshal-reader-sets). Checked against CPython 3.15.2: marshal.dumps([s, s], 4) with s = frozenset([False, None, True]) is [91,2,0,0,0, 190,3,0,0,0,70,78,84, 114,0,0,0,0] and the loaded items are identical. Not covered: sets of non-atoms, an order other than the writer's."
  },
  { id := "marshal-shared-set-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, a list of two items that are the same set of atoms, stored in the order the writer writes them (ascending bytes) and written by a writer whose audit hook passes every element, the list not shared and the set shared, is written as '[', the count 2, the set with FLAG_REF ('<' with the high bit, the count and the elements' bytes in ascending order), then TYPE_REF and the index 0; marshal.loads of those bytes reads a list whose two slots are the one set (the same heap address), in a heap of just the list and that set."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1532-1551, :1535-1590"
    status := .proven, prop := ``SharedSetRoundTrip, thm := some ``sharedSetRoundTrip_proven
    notes := "As marshal-shared-list-roundtrip for the set branch of w_complex_object (the key-sorting pass and the audit hook of marshal-writer-sets, now with the FLAG_REF byte and the table left unchanged: set_node_writes_flag) and the TYPE_SET branch of r_object (marshal-reader-sets). Checked against CPython 3.15.2: marshal.dumps([s, s], 4) with s = {False, None, True} is [91,2,0,0,0, 188,3,0,0,0,70,78,84, 114,0,0,0,0] and the loaded items are identical. Not covered: a shared frozenset (TYPE_FROZENSET '>', 0xbe with FLAG_REF), a set whose order is not the writer's, a set that contains a shared object."
  },
  { id := "marshal-cycle2-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, a cycle through two lists (a = []; b = [a]; a.append(b)), both with a reference count above one, is written as '[' with FLAG_REF, the count 1, '[' with FLAG_REF, the count 1, then TYPE_REF and the table index 0; marshal.loads of those bytes reads a list a whose one item is a list b whose one item is a: the heap has the two lists and each holds the other."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1535-1590"
    status := .proven, prop := ``Cycle2RoundTrip, thm := some ``cycle2RoundTrip_proven
    notes := "The first cycle through more than one object. The writer's table gets a, then b, before either body's items are written, and the innermost item finds a's entry (wObject_shared_first_dep threads the table through a body written after the entry was added); the reader's refs table gets a, then b, as each list is allocated, and the TYPE_REF inside b's item loop finds a while a is still being filled. Checked against CPython 3.15.2: marshal.dumps(a) at versions 3 and 4 is [219, 1,0,0,0, 219, 1,0,0,0, 114, 0,0,0,0] and a[0][0] is a after loading. Not covered: longer cycles, cycles through tuples or dicts, a cycle with other items around it, and objects shared inside a larger tree."
  },
  { id := "marshal-self-dict-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, a dict that contains itself as the value of an atom key (d = {}; d[None] = d), which has a reference count above one, is written as '{' with FLAG_REF, the key's byte, TYPE_REF and the table index 0, and the NULL byte; marshal.loads of those bytes reads a dict whose one value is the dict itself, in a heap of just that dict."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1488-1537"
    status := .proven, prop := ``SelfDictRoundTrip, thm := some ``selfDictRoundTrip_proven
    notes := "As marshal-self-list-roundtrip for a dict: the writer registers the dict before its pairs, so the value finds the entry; the reader registers the dict when it is allocated, so TYPE_REF finds it inside the item loop, and PyDict_SetItem is called with the atom key and the dict as value (only keys are hashed). Checked against CPython 3.15.2: marshal.dumps(d) at versions 3 and 4 is [251, 78, 114,0,0,0,0, 48] and the loaded dict contains itself. Not covered: a dict key that is the dict (it is unhashable), other values around the cycle, cycles through several objects."
  },
  { id := "marshal-shared-dict-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, a list of two items that are the same dict, whose keys are distinct atoms and whose values are atoms, the list not shared and the dict shared, is written as '[', the count 2, the dict with FLAG_REF ('{' with the high bit, the pairs and the NULL byte '0'), then TYPE_REF and the index 0; marshal.loads of those bytes reads a list whose two slots are the one dict (the same heap address), in a heap of just the list and that dict."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1488-1537, :1535-1590"
    status := .proven, prop := ``SharedDictRoundTrip, thm := some ``sharedDictRoundTrip_proven
    notes := "As marshal-shared-list-roundtrip for the dict branch of w_complex_object (key and value by pairs, then the NULL terminator) and of r_object (the dict is allocated and registered before its pairs are read; marshal-reader-dicts is the item loop). Checked against CPython 3.15.2: marshal.dumps([d, d], 3) with d = {None: True, False: None} is [91,2,0,0,0, 251,78,84,70,78,48, 114,0,0,0,0], and the loaded items are identical. Not covered: a dict with non-atom keys or values, a shared set or frozenset, and a dict that contains itself."
  },
  { id := "marshal-shared-short-tuple-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 4 or later, a list of two items that are the same tuple of 1 to 255 atoms, the list not shared and the tuple shared, is written as '[', the count 2, the tuple with FLAG_REF (')' with the high bit, a one-byte count and the atoms), then TYPE_REF and the index 0; marshal.loads of those bytes reads a list whose two slots are the one tuple (the same heap address), in a heap of just the list and that tuple."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1426-1459, :1535-1590"
    status := .proven, prop := ``SharedShortTupleRoundTrip, thm := some ``sharedShortTupleRoundTrip_proven
    notes := "The short form of marshal-shared-tuple-roundtrip: the writer's header is the two bytes ')' + flag and the count, the reader's is TYPE_SMALL_TUPLE with one count byte. Checked against CPython 3.15.2: marshal.dumps([t, t], 4) with t = (None, True) is [91,2,0,0,0, 169,2,78,84, 114,0,0,0,0] and the loaded items are identical."
  },
  { id := "marshal-shared-tuple-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, a list of two items that are the same non-empty tuple of atoms, written in the long tuple form (version 3, or a tuple of 256 or more items), the list not shared and the tuple shared, is written as '[', the count 2, the tuple with FLAG_REF ('(' with the high bit, a 32-bit count and the atoms), then TYPE_REF and the index 0; marshal.loads of those bytes reads a list whose two slots are the one tuple (the same heap address), in a heap of just the list and that tuple."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1426-1459, :1535-1590"
    status := .proven, prop := ``SharedTupleRoundTrip, thm := some ``sharedTupleRoundTrip_proven
    notes := "As marshal-shared-list-roundtrip, for the tuple branch of w_complex_object and the TYPE_TUPLE branch of r_object (the tuple is allocated, registered by r_ref, then its items are read). The short form from version 4 (')' and a one-byte count, 0xa9 with FLAG_REF) is marshal-shared-short-tuple-roundtrip; this statement fixes the long form. Checked against CPython 3.15.2: marshal.dumps([t, t], 3) with t = (None, True) is [91,2,0,0,0, 168,2,0,0,0,78,84, 114,0,0,0,0], at version 4 [91,2,0,0,0, 169,2,78,84, 114,0,0,0,0], and a 300-item tuple at version 4 uses the long form; the loaded items are identical. The empty tuple is a singleton, not a shared object."
  },
  { id := "marshal-self-list-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, a list that contains itself (l = []; l.append(l)), which has a reference count above one, is written as '[' with FLAG_REF, the count 1, then TYPE_REF and the table index 0; marshal.loads of those bytes reads a list whose one slot is the list itself, in a heap of just that list."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1199-1231, :1535-1590"
    status := .proven, prop := ``SelfListRoundTrip, thm := some ``selfListRoundTrip_proven
    notes := "The case that the table exists for: the writer registers the list (w_ref) before w_complex_object writes its items, so the item, which is the list, finds its own entry, and the reader's r_ref registers the list when it is allocated, before fillSlots reads the item, so the reference to index 0 finds the list while it is still being built. Checked against CPython 3.15.2: marshal.dumps(l) at versions 3, 4 and 5 is [219, 1,0,0,0, 114, 0,0,0,0] and the loaded list contains itself; at version 2 there is no table and dumps raises ValueError 'object too deeply nested to marshal' (the depth limit). Not covered: a cycle through several objects, a tuple or dict cycle, and the version 2 failure, which is the depth bound in marshal-dumps-stack-safe."
  },
  { id := "marshal-shared-list-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, a list of two items that are the same list of atoms (None, StopIteration, Ellipsis, False, True; any length within SIZE32_MAX and the reader's allocation cap), the outer list not shared and the inner one shared (reference count above one), is written as '[', the count 2, the inner list with FLAG_REF ('[' with the high bit, count and atoms), then TYPE_REF ('r') and the table index 0; marshal.loads of those bytes reads an outer list whose two slots are the one inner list (the same heap address), in a heap of just the two lists."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1199-1231, :1535-1590"
    status := .proven, prop := ``SharedListRoundTrip, thm := some ``sharedListRoundTrip_proven
    notes := "Sharing of a container, where the int case (marshal-shared-roundtrip) shares a leaf. The writer registers the inner list in the table before writing its items (w_ref sets the flag and the entry, then w_complex_object writes the items), and the second visit finds the entry; the reader's r_ref registers the list when it is allocated, before the items are read, so index 0 is the inner list and the heap is [outer, inner]. Checked against CPython 3.15.2: marshal.dumps([l, l]) with l = [None, True] at versions 3, 4 and 5 is [91,2,0,0,0, 219,2,0,0,0,78,84, 114,0,0,0,0] and the two loaded items are identical; at version 2 the list is written twice. Not covered: a shared container with items that are themselves containers, shared objects deeper in a tree (the table index counts every flagged object read before), a list that contains itself, and shared tuples, dicts and sets. An empty inner list is covered (count 0)."
  },
  { id := "marshal-shared-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref", "r_ref"]
    statement := "At version 3 or later, a list of two items that are the same int object (an int with reference count above one, the list itself not shared) is written as '[', the count 2, the int with FLAG_REF set, then TYPE_REF ('r') and the table index 0; marshal.loads of those bytes reads a list whose two slots are the one int object (the same heap address), in a heap of the list and that int."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:383-435, :462-497, :1186-1196, :1199-1231, :1535-1590"
    status := .proven, prop := ``SharedRoundTrip, thm := some ``sharedRoundTrip_proven
    notes := "The first statement about sharing, and the only one: the writer's first visit of the int finds no table entry, writes it with FLAG_REF and registers it (w_ref, flag set, index 0); the second finds the entry and writes TYPE_REF and the index (wObject_shared_first, wObject_shared_second). The reader registers the int when it reads it (r_ref with the flag) and TYPE_REF reads the entry back, so the second slot is the same address (shared_fill). The list is the root with no FLAG_REF. Checked against CPython 3.15.2: marshal.dumps([10**20]*2) at versions 3, 4 and 5 is [91, 2,0,0,0, 236, ...int bytes..., 114, 0,0,0,0] and the two items of the loaded list are identical; at version 2 there is no FLAG_REF and the int is written twice. Not covered: sharing of other types or of containers (a shared tuple or list), a shared object that is itself a node of a tree (the table index then counts every flagged object read before it), a reference to an object still being built (a self-containing list), strings interned or cached (marshal-w-ref), shared objects in dicts, sets and code objects, and TYPE_REF errors (marshal-r-ref)." },
  { id := "marshal-nested-leaves", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref"]
    statement := "In a heap, an int, bytes, float (from version 2), complex (from version 2) or str (neither interned nor one of the cached singletons) object is a leaf of a tree with the sizes the writer allows, so the nested round trip (marshal-nested-roundtrip) holds for any tuple or list that has them as items, with no object shared."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:500-776, :1199-1783"
    status := .proven, prop := ``NestedLeaves, thm := some ``nestedLeaves_proven
    notes := "Each leaf is one r_object call that reads one new heap object and one w_complex_object call with no items; the per-type statements (marshal-int-roundtrip, marshal-r-object-codes, marshal-leaf-roundtrips, marshal-reader-str) give the two halves and this entry puts them in the shape the tree theorems need (LeafSpec). An interned str is excluded, and so are the cached singletons (the empty string and the Latin-1 characters), because w_ref treats them as interned and writes FLAG_REF and a table entry (marshal-w-ref); a nested tree of such strings is a sharing case, not covered. Dicts, sets and code objects are not leaves of these trees (a code object whose fields are trees is marshal-code-roundtrip). A worked example (nested_witness in NestedLeaves.lean) fixes the bytes and the heap read for ((None, True), [False, 100000])." },
  { id := "marshal-nested-roundtrip", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "w_ref"]
    statement := "For every value that is a tree of atoms (None, StopIteration, Ellipsis, False, True), tuples (written ')' with a byte count from version 4 below 256 items, '(' with a 32-bit count otherwise; the empty tuple included) and lists ('['), each within SIZE32_MAX and the reader's allocation cap, sets and non-empty frozensets of atoms stored in the order the writer writes them (ascending bytes), dicts whose keys are atoms, non-interned strings, ints, bytes, floats (from version 2) or tuples (the empty tuple included, nested tuples too) of constants, ints, floats, non-interned strings and bytes in any mixture, pairwise different as Python values (False and True are the integers 0 and 1, so an int key 0 or 1 excludes False or True) (the NULL byte ends the item loop) and whose values are such trees, and code objects (written with allow_code, read by a reader that allows code, whose code constructor accepts the fields) whose ten object fields are such trees, no object being shared (so w_ref writes no FLAG_REF) and no audit hook acting on a set's elements, with ints, bytes, floats, complex numbers and strings as further leaves (marshal-nested-leaves), and nested at most as deep as the writer's C stack and MAX_MARSHAL_STACK_DEPTH allow: marshal.dumps writes exactly the bytes of the tree, marshal.loads of those bytes gives the root in a heap that realizes a tree with the same shape and the same atoms, and the reader reads each subtree from any state with the fuel and depth it needs."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:462-497, :500-776, :1199-1783"
    status := .proven, prop := ``NestedRoundTrips, thm := some ``nestedRoundTrips_proven
    notes := "The first statement about containers of containers: a tree is described by an inductive realization predicate (Rt) whose constructors carry the size limits, with a reader specification (RSpec: bytes, objects appended to the heap, the value returned, fuel, depth) that composes; the item loop fillSlots is walked for items that have specifications (fillSlots_specs), and rt_writes walks wObject over the tree. Documented preconditions: no shared object (every object has reference count 1, so FLAG_REF is never written; a tree with a shared subtree writes TYPE_REF and is not covered), the empty tuple is covered as a singleton value (Rt.emptyTup), and the heap read is not the heap written but a tree of the same shape. A code object is a node (marshal-code-roundtrip states it with the bytes), and so is a set of atoms (set_node_writes, setSpec_ok; the writer's sort pass is the identity on a list already in byte order) and a dict with atom keys (dictLoop_specs is its item loop, PyDict_SetItem finding no equal key among distinct atoms). A dict whose keys are non-interned strings is a node too (dictLoopS_specs: the keys read so far stay references to str objects of distinct texts, so PyDict_SetItem appends; the heap is laid out key, value, key, value, and the dict's writer walk is the flat walk of the items by pairs_forM_eq); a dict with tuple keys, or with a mixture of atom and str keys, is not covered; nor are sets in an order other than the writer's. A non-empty frozenset of atoms is a node too (fset_node_writes, fsetSpec_ok: the reader's frozenset branch reserves its reference entry, so the specification now carries the precondition that the reference table is not full, RSpec.ok), checked against CPython 3.15.2: marshal.dumps((frozenset({None, True}), [frozenset({False, None, True})]), 4) is [169, 2, 62, 2,0,0,0, 78, 84, 91, 1,0,0,0, 62, 3,0,0,0, 70, 78, 84]. Dict keys may mix the singleton constants, non-interned strings, ints, bytes, floats and non-empty tuples of constants, ints, floats, strings and bytes (Rt.dictM, KD, dictLoopM_specs): the key kinds must be pairwise separate (KDsep: different, and no integer value in common, since False == 0 and True == 1 make {0: x, False: y} one entry, which CPython confirms), a constant is compared with an existing key by identity or number, a str or bytes by its text, an int by value, a float by IEEE equality (a float and an int by the exact comparison, so 1.0 and True are one key, and a NaN equals nothing, not even another NaN of the same bits at another address), a tuple item by item (pyEq_KD, thirty-six kind pairs; the hash and equality stacks must allow two levels, 2 <= hashStack and eqStack, for the tuple's items), and the heap holds a str, int or bytes key's object, or a tuple key's object followed by its items, before the value's objects; the key's own reader specification now counts in the dict's fuel and depth, so a nested key is possible; mixedDict_witness fixes the bytes of {None: False, 'ab': None, 100000: ..., b'xy': True, True: StopIteration, (None, True, 100001, 'cd', 0.5): None} (CPython 3.15.2: [123, 78, 70, 122, 2, 97, 98, 78, 105, 160, 134, 1, 0, 46, 115, 2, 0, 0, 0, 120, 121, 84, 84, 83, 41, 5, 78, 84, 105, 161, 134, 1, 0, 122, 2, 99, 100, 103, 0, 0, 0, 0, 0, 0, 224, 63, 78, 48] at version 4, the string as 'u' with a 32-bit length at version 3). Tuple keys may now hold nested tuples as items to any depth (TI.t, TIsep/TSep, kdDepth + 1 <= hashStack and eqStack), with nestedTupDict_witness fixing the bytes of {((None, 100001), True): False, ((None, 100002), True): None} (CPython 3.15.2: [123, 41, 2, 41, 2, 78, 105, 161, 134, 1, 0, 84, 70, 41, 2, 41, 2, 78, 105, 162, 134, 1, 0, 84, 78, 48] at version 4). Two tuple keys are accepted as separate when their lengths differ or some position holds separate items (TSep: TIsep at the position, a nested tuple by TSep, any other item by KDsep), however equal the earlier items are across types: tuple_richcompare finds the first position whose items differ (PyObject_RichCompareBool(Py_EQ)) and compares only that, so (True, 100001) and (1, 100002) are two keys because 100001 and 100002 differ, while (1, 2.0) and (True, 2) have no separating position and stay excluded (CPython loads {(1, 2.0): 1, (True, 2): 2} as one entry). The empty tuple is a key and a tuple item too (TI.t [], the singleton value Val.emptyTuple, written '(' or ')' with a count of 0 and read without allocating: emptyTupleSpec, Rt.emptyTup, wObject_emptyTuple_writes); edgeTupDict_witness fixes the bytes of {(): None, ((), 100001): True, (True, 100001): False, (1, 100002): None} (CPython 3.15.2: [123, 40,0,0,0,0, 78, 40,2,0,0,0, 40,0,0,0,0, 105,161,134,1,0, 84, 40,2,0,0,0, 84, 105,161,134,1,0, 70, 40,2,0,0,0, 105,1,0,0,0, 105,162,134,1,0, 78, 48] at version 2, four entries). The empty tuple is a singleton that CPython always shares: from version 3 marshal.dumps(()) is [169, 0] (FLAG_REF, checked on 3.15.2) and a dict holding it as a key or item writes TYPE_REF for its second occurrence, so the unshared hypothesis (WGood: every object has reference count 1) cannot hold of a real empty tuple from version 3; the empty-tuple cases are therefore applicable to CPython only below version 3 (edgeTupDict_witness is at version 2), and at versions 3 and above they describe the model with the singleton treated as unshared. The witness has the tuple key (None, True, 100001, 'cd', 0.5); a one-byte bytes item is a cached singleton that CPython writes with FLAG_REF, which the unshared model excludes. Two keys of the same float value, NaN included, are excluded by the separation hypothesis, which asks for different kinds. floatKey_witness fixes the bytes of {0.5: None, 100000: True} (CPython 3.15.2: [123, 103, 0, 0, 0, 0, 0, 0, 224, 63, 78, 105, 160, 134, 1, 0, 84, 48] at version 4)." },
  { id := "marshal-reader-tuple-slice", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString"]
    statement := "TYPE_TUPLE ('(', or 0xa8 with FLAG_REF) with a 32-bit count n and n atoms reads one new tuple, consuming 5 + n bytes; a count of 0 (with '(' or ')', or their FLAG_REF forms) reads the empty-tuple singleton, registered when FLAG_REF is set and allocating nothing. TYPE_SLICE (':', or 0xba) followed by three atoms (the reference slot reserved before them, so the reference table must have room) reads one new slice of the three, consuming 4 bytes. And marshal.loads (marshal.dumps v) = v at every version for a tuple of atoms that the writer does not write with ')' (every tuple below version 4, one of 256 or more items from version 4), for the empty tuple (which loads as the singleton, with an empty heap), and for a slice of atoms from version 5."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:1426-1459, :1745-1771"
    status := .proven, prop := ``ReaderTupleSlice, thm := some ``readerTupleSlice_proven
    notes := "Completes the tuple of atoms round trip begun in marshal-reader-tuples (small tuples from version 4): large tuples, the empty tuple, whose singleton is a value rather than a heap object, and slices. A slice with a NULL part (which returns NULL without an exception) and slices of non-atoms are not stated." },
  { id := "marshal-reader-frozendicts", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString"]
    statement := "TYPE_FROZENDICT ('}', or 0xfd with FLAG_REF) followed by n pairs of atoms with pairwise distinct keys and the NULL terminator builds the dict as for TYPE_DICT and then a new frozendict with its items (PyFrozenDict_New), consuming 2n + 2 bytes; the reference slot reserved before the items is filled with the frozendict, not the dict. The scratch dict stays on the heap at the address before the frozendict. And marshal.loads (marshal.dumps d) = d for such a frozendict at version 6 or later: the heap read is the scratch dict at address 0 and the frozendict at address 1, which is the result."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:1488-1537"
    status := .proven, prop := ``ReaderFrozenDicts, thm := some ``readerFrozenDicts_proven
    notes := "Same loop as marshal-reader-dicts; the difference is r_ref_reserve before the loop and r_ref_insert after PyFrozenDict_New, so FLAG_REF registers the frozendict. The model keeps the scratch dict on the heap (it is garbage in C), so the loaded heap has two objects. Duplicate keys and non-atom keys are not stated." },
  { id := "marshal-reader-str", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString"]
    statement := "TYPE_UNICODE ('u', or 0xf5 with FLAG_REF) and TYPE_INTERNED ('t', or 0xf4) with a 32-bit byte count and the UTF-8 (surrogatepass) bytes of a string of code points read one new str holding that string, interned for 't', consuming 5 + n bytes and registering it exactly when FLAG_REF is set; the code points are any up to 0x10FFFF, lone surrogates included. And marshal.loads (marshal.dumps s) = s for every str that the writer does not write as ASCII (every str at versions 0 to 3, a non-ASCII one from version 4), at every version: the heap read is exactly the str, at address 0, interned only if it was written with 't' (from version 3, for an interned str)."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:1389-1423"
    status := .proven, prop := ``ReaderStr, thm := some ``readerStr_proven
    notes := "readUnicode is walked for every length. The decoder meets the three bytes of a lone surrogate (ED A0..BF xx) as an invalid continuation byte and the surrogatepass handler reads the surrogate back, so the round trip covers every code point, not only the scalar values; the proof is utf8Loop_sp over the UnicodeObj decoder, with the encoding of a surrogate checked for all 2048 of them. Together with marshal-leaf-roundtrips (ASCII from version 4) every str round-trips. Text versions 0 and 1 of the other leaf types, and the interning of a repeated string in a larger object (w_ref) are not stated." },
  { id := "marshal-reader-sets", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString"]
    statement := "TYPE_SET ('<', or 0xbc with FLAG_REF) and TYPE_FROZENSET ('>', or 0xbe) with a 32-bit count n (within SIZE32_MAX) and n pairwise distinct atoms read one new set (frozenset) holding those atoms in order, consuming 5 + n bytes and registering it exactly when FLAG_REF is set (the hash and comparison stack depths must allow one frame; for a non-empty frozenset the reference table must have room); an empty frozenset is a new empty frozenset. And marshal.loads (marshal.dumps s) is, for such a set or frozenset s at any version with no audit hook acting on its elements, the set at address 0 with the same elements in some order (the writer sorts the elements by their dumps)."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:1535-1590"
    status := .proven, prop := ``ReaderSets, thm := some ``readerSets_proven
    notes := "The counted loop (setLoop) is walked for every count: each element is read, PySet_Add hashes it (hashCk) and compares it with the elements already present (pyEq), and an atom differs from every other atom, so it is appended. The round trip is up to order because w_complex_object sorts set elements by their dumps (marshal-w-sets). Sets with a repeated element (the second is dropped), non-atom elements (tuples, strings, frozensets, whose hash and comparison can recurse) are not stated." },
  { id := "marshal-reader-dicts", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString"]
    statement := "TYPE_DICT ('{', or 0xfb with FLAG_REF) followed by n pairs of atoms with pairwise distinct keys and the NULL terminator reads one new dict holding those pairs in order, from any heap and reference list, consuming 2n + 2 bytes and registering the dict exactly when FLAG_REF is set (the hash and comparison stack depths must allow one frame); and marshal.loads (marshal.dumps d) = d for such a dict at every version: the heap read is exactly the dict, at address 0."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:1488-1537"
    status := .proven, prop := ``ReaderDicts, thm := some ``readerDicts_proven
    notes := "The item loop (dictLoop) is walked for every number of pairs: each key and value is read, PyDict_SetItem hashes the key (hashCk) and compares it with the keys already present (pyEq), and an atom differs from every other atom, so the pair is appended. Duplicate keys (the second replaces the first), non-atom keys (tuples, strings, whose hash and comparison can recurse) and TYPE_FROZENDICT are not stated; the NULL ends the loop without an exception, which is the terminator used here." },
  { id := "marshal-reader-lists", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString"]
    statement := "TYPE_LIST ('[', or 0xdb with FLAG_REF) with a 32-bit count n (any length within SIZE32_MAX and the allocation cap) and n atoms reads one new list whose slots are those atoms, from any heap and reference list, consuming 5 + n bytes and registering the list exactly when FLAG_REF is set; and marshal.loads (marshal.dumps l) = l for such a list at every version: the heap read is exactly the list, at address 0."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:1457-1470"
    status := .proven, prop := ``ReaderLists, thm := some ``readerLists_proven
    notes := "Same item loop as tuples (marshal-reader-tuples), with the count read as a 32-bit int and checked (checkSize) and the MemoryError of the allocation cap; the empty list is included." },
  { id := "marshal-reader-tuples", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object", "marshal_dumps_impl", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString"]
    statement := "TYPE_SMALL_TUPLE (')', or 0xa9 with FLAG_REF) with a one-byte count n (1 to 255, within the allocation cap) and n atoms reads one new tuple whose slots are those atoms, from any heap and reference list, consuming 2 + n bytes and registering the tuple exactly when FLAG_REF is set; and marshal.loads (marshal.dumps t) = t for such a tuple at version 4 or later: the heap read is exactly the tuple, at address 0."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:1408-1456, :1432-1456"
    status := .proven, prop := ``ReaderTuples, thm := some ``readerTuples_proven
    notes := "The item loop (fillSlots) and the tuple allocation (readTuple) are walked for every length, with the slots filled one by one (setSlot) in a heap where other objects can be anywhere. The first container round trip: tuples of containers need a statement up to sharing of the heap; lists, dicts, sets and frozensets of atoms are marshal-reader-lists, -dicts and -sets." },
  { id := "marshal-leaf-roundtrips", pyFile := "Python/marshal.c"
    pyFns := ["marshal_dumps_impl", "marshal_loads_impl", "r_object", "w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "read_object", "w_ref", "r_ref", "r_float_bin", "r_string", "r_byte", "r_long"]
    statement := "marshal.loads (marshal.dumps v) = v for the five atoms (None, StopIteration, Ellipsis, False, True) at every version, and for bytes, binary float (from version 2) short and long ASCII str (from version 4) and binary complex (from version 2) objects of every value, every version they are written at, every sharing and every reader configuration: the heap read is exactly the object, at address 0 (a one-character or empty str comes back interned, as CPython caches them)."
    source := "marshal round trip, Doc/library/marshal.rst"
    status := .proven, prop := ``LeafRoundTrips, thm := some ``leafRoundTrips_proven
    notes := "Composes the writer statements (dumps_bytes, dumps_float, dumps_str) with the reader's per-type statements (marshal-r-object-codes); ints are marshal-int-roundtrip. Strings with non-ASCII characters (UTF-8) are marshal-reader-str, and containers of atoms are marshal-reader-tuples, -tuple-slice, -lists, -dicts, -frozendicts and -sets; containers of containers and the text (version 0 and 1) floats and complex numbers have no round trip yet; containers need an equivalence of heaps up to sharing." },
  { id := "marshal-w-sets", pyFile := "Python/marshal.c"
    pyFns := ["w_complex_object", "w_object", "_PyMarshal_WriteObjectToString"]
    statement := "For every set or frozenset of atoms (None, StopIteration, Ellipsis, False, True) of at most SIZE32_MAX elements, with no audit hook acting on its elements and room for two C frames, marshal.dumps writes '<' (set) or '>' (frozenset) with FLAG_REF if w_ref asked for it, a 32-bit count and the elements' bytes in ascending byte order (the order of sorted(v, key=marshal.dumps)), as a permutation of the atoms' bytes."
    source := "marshal format and reproducible builds (bpo-37596), Python/marshal.c:635-714"
    status := .proven, prop := ``WriterSets, thm := some ``writerSets_proven
    notes := "The sort-key pass of w_complex_object is walked: the nested writer's dump of each atom is one byte, the main loop is evaluated for every list, and the model's insertion sort (SetSort.lean) is shown to return a permutation in ascending byte order. Sets of other objects (the keys are longer dumps, compared by memcmp then length) are not stated." },
  { id := "marshal-w-mappings", pyFile := "Python/marshal.c"
    pyFns := ["w_complex_object", "w_object", "_PyMarshal_WriteObjectToString", "w_complete"]
    statement := "For every dict (any length) whose keys and values are atoms, with room for two C frames, marshal.dumps writes '{' (FLAG_REF if w_ref asked for it), each key's and value's byte in order and '0'; a frozendict (from version 6) is the same with '}'; a slice (from version 5) is ':' and the bytes of start, stop and step."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:593-630, :740-775"
    status := .proven, prop := ``WriterMappings, thm := some ``writerMappings_proven
    notes := "Containers of atoms only (the dict, set and slice forms are marshal-w-sets and -w-mappings): containers of containers, and code objects, have no per-type statement beyond marshal-dumps-fuel and the code object with None fields (marshal-write-entry)." },
  { id := "marshal-w-containers", pyFile := "Python/marshal.c"
    pyFns := ["w_complex_object", "w_object", "_PyMarshal_WriteObjectToString", "w_long"]
    statement := "For every tuple or list of atoms (NULL, None, StopIteration, Ellipsis, False, True) of at most SIZE32_MAX items, with room for two C frames, marshal.dumps writes the header and then each atom's byte in order: a tuple is ')' and a count byte from version 4 below 256 items, '(' and a 32-bit count otherwise, a list is '[' and a 32-bit count, with FLAG_REF if w_ref asked for it."
    source := "marshal format, Doc/library/marshal.rst; Python/marshal.c:500-776"
    status := .proven, prop := ``WriterContainers, thm := some ``writerContainers_proven
    notes := "Container per-type content, for atoms as items: the item loop of w_complex_object is walked for every length. Containers of containers and code objects have no per-type statement yet beyond marshal-dumps-fuel; dicts, frozendicts, slices and sets (whose sort-key pass is the interesting part) are marshal-w-mappings and marshal-w-sets." },
  { id := "marshal-dumps-fuel", pyFile := "Python/marshal.c"
    pyFns := ["w_object", "w_complex_object", "_PyMarshal_WriteObjectToString", "marshal_dumps_impl", "w_float_str", "w_ref", "w_complete", "w_PyLong"]
    statement := "With cfg.stack frames of C stack, marshal.dumps never ends in the model's fuel exhaustion (modelFuel, which is not a Python outcome): for every heap, value, version and allow_code the fuel 3 * stack + 6 that dumps passes is enough; a w_object call with 3 * (stack - cstack) + 1 units, a w_complex_object call with 3 * (stack - cstack) + 3, the nested writer a set's sort keys start with 3 * (stack - cstack) + 2, and the 17-digit float formatter (every double) never run out."
    source := "invariant (no model artefact reaches the Python-visible outcome); Python/marshal.c:462-776, :1929-1983, :2112-2117"
    status := .proven, prop := ``DumpsFuelAdequate, thm := some ``dumpsFuelAdequate_proven
    notes := "Proven by walking every arm of wObject and wComplexObject (FuelWrite.lean, tactic nf_w over NoErr.lean) with the invariant 'cstack <= stack and 3 * (stack - cstack) + 1 <= fuel'; the bound is the C stack, not the depth limit, since a walk through sets restarts the depth (marshal-dumps-stack-safe). The only model call outside the walk with fuel of its own is the Binary64 dtoa model: FloatTotal.lean proves `_Py_dg_dtoa dd 2 17` is never none (the digit loop of dtoaBig in mode 2 stops after at most 17 digits, with fuel 1300). A wrong writer would not satisfy this unless it never exhausted its fuel; a walk with fuel one unit shorter per level would." },
  { id := "marshal-loads-fuel", pyFile := "Python/marshal.c"
    pyFns := ["r_object", "marshal_loads_impl", "read_object"]
    statement := "Assuming the Binary64 strtod model never runs out of fuel on a text of at most 255 bytes (marshal-strtod-fuel, open), and that the code constructor the reader is given is a CPython function that does not produce model fuel exhaustion, marshal.loads never ends in modelFuel on any input: the fuel 4 * len + 8 is enough, because every r_object call reads a byte first. A hashing or comparison recursion deeper than the C stack is RecursionError."
    source := "invariant (no model artefact reaches the Python-visible outcome); Python/marshal.c:1199-1783, :1786-1806, :2135-2153"
    status := .proven, prop := ``LoadsFuelAdequate, thm := some ``loadsFuelAdequate_proven
    notes := "Conditional: proven for every reader configuration and input given StrtodFuel (a named open entry) and that Cfg.newCode never yields modelFuel; the UTF-8 decoder's fuel is proven (marshal-utf8-fuel). FuelRead.lean walks rObject, readTuple, fillSlots, dictLoop, setLoop and codeField with the measure: rObject with 3 * r + 1 units of fuel started with r bytes left never runs out and reads at least one byte, the loops decrease fuel by one per item while the bytes left decrease by at least one. The model change that made this provable: the fuel of hashCk and pyEq used to be 2 * |heap| + 4, which is neither the C stack nor provably enough; it is now Cfg.hashStack / Cfg.eqStack and exhaustion is RecursionError. CPython 3.15.2 does raise RecursionError for a chain of about 130,000 tuples that refer to each other through TYPE_REF (hash) or 100,000 (compare) on an 8 MB stack; the old model returned the value." },
  { id := "marshal-strtod-fuel", pyFile := "Python/marshal.c"
    pyFns := []
    statement := "For every text of at most 255 bytes, the Binary64 model of PyOS_string_to_double (the text and a NUL) returns a result, not an exhausted loop fuel: its correction loop has fuel 64."
    source := "invariant (model fuel); Python/marshal.c:1127-1143, Python/dtoa.c:1387-2110"
    status := .open, prop := ``StrtodFuel
    notes := "Open: it is the termination of the correctly-rounded strtod loop, a numerical claim about the Binary64 model (open there too: strtod-correctly-rounded). Exercised by the difftest (random and edge float texts at version 1, 50000 cases per seed, no model fuel exhaustion)." },
  { id := "marshal-utf8-fuel", pyFile := "Python/marshal.c"
    pyFns := []
    statement := "For every byte string, the UTF-8 decoder with surrogatepass (what r_object uses for TYPE_UNICODE and TYPE_INTERNED) returns a result, not an exhausted loop fuel."
    source := "invariant (model fuel); Python/marshal.c:1389-1423"
    status := .proven, prop := ``Utf8Fuel, thm := some ``utf8Fuel_proven
    notes := "Each round of utf8DecodeLoop takes a character of 1 to 4 bytes (utf8Step) or hands over to the surrogatepass handler, which resumes three bytes on; the loop's fuel is the input length plus one. Statement about the UnicodeObj model that marshal.loads uses, proven in Utf8Fuel.lean." },
  { id := "marshal-dumps-stack-safe", pyFile := "Python/marshal.c"
    pyFns := ["w_complex_object", "_PyMarshal_WriteObjectToString", "w_object", "w_ref", "w_long",
      "marshal_dumps_impl"]
    statement := "There is a C stack depth beyond which marshal.dumps never crashes: the depth limit turns deep nesting into ValueError."
    source := "invariant (no crash); purpose of MAX_MARSHAL_STACK_DEPTH, Python/marshal.c:33-55", status := .refuted
    prop := ``MarshalDumpsStackSafe, thm := some ``marshalDumpsStackSafe_refuted
    bug := some "pickle-marshal-dumps-set-depth-reset"
    notes := "N+1 nested one-element frozensets overflow N frames for every N: each set element is dumped by a fresh writer with depth 0. python/cpython#155901 (open) reports the exponential time of the same structure, not the crash." },
  { id := "marshal-loads-no-crash", pyFile := "Python/marshal.c"
    pyFns := ["marshal_loads_impl", "read_object", "r_object", "r_byte", "r_long", "r_ref"]
    statement := "marshal.loads returns or raises on every bytes input; it never crashes."
    source := "invariant (no crash)", status := .refuted
    prop := ``MarshalLoadsNoCrash, thm := some ``marshalLoadsNoCrash_refuted
    bug := some "pickle-marshal-loads-tuple-ref-before-fill"
    notes := "b'\\xa8\\x01\\x00\\x00\\x00{r\\x00\\x00\\x00\\x00N0': a flagged tuple published by R_REF before its item is read, hashed as a dict key through TYPE_REF. Duplicate of python/cpython#148653, fixed on main, not in 3.15.2." },
  { id := "pickle-decode-encode-long", pyFile := "Lib/pickle.py"
    pyFns := ["encode_long", "decode_long"]
    statement := "decode_long(encode_long(x)) == x for every int x, through the trimmed two's-complement encoding at every byte boundary."
    source := "docstrings of encode_long and decode_long, Lib/pickle.py:372-420", status := .proven
    prop := ``DecodeEncodeLong, thm := some ``decodeEncodeLong_proven },
  { id := "pickle-encode-long-shortest", pyFile := "Lib/pickle.py"
    pyFns := ["encode_long", "decode_long"]
    statement := "encode_long(x) is the unique shortest byte string that decode_long maps to x, so encode_long is a bijection from ints onto the shortest encodings, including the sign-trimmed -(2**(8*j - 1))."
    source := "docstrings of encode_long and decode_long, Lib/pickle.py:372-420; LONG1/LONG4 in Lib/pickletools.py", status := .proven
    prop := ``EncodeLongShortest, thm := some ``encodeLongShortest_proven },
  { id := "pickle-load-counted-long", pyFile := "Modules/_pickle.c"
    pyFns := ["load_counted_long"]
    statement := "At any position of an unframed stream, LONG1 and LONG4 in the C unpickler: too few bytes for the count raise; a negative count raises UnpicklingError 'LONG pickle has negative byte count'; a zero count pushes 0 right after the count; too few bytes for the payload raise; otherwise the payload, read as a signed little-endian int, is pushed and the reader stands right after it."
    source := "LONG1/LONG4 format, Lib/pickletools.py:875-928; Modules/_pickle.c:5703-5734", status := .proven
    prop := ``CountedLongRead, thm := some ``countedLongRead_proven
    notes := "Frames are outside (frame_end is -1). The payload save_long writes is encode_long(x), which decode_long maps back to x (pickle-decode-encode-long)." },
  { id := "pickle-text-int-roundtrip", pyFile := "Lib/pickle.py"
    pyFns := ["_Unpickler.load_int", "_Unpickler.load_long", "load_int", "load_long"]
    statement := "For every int with at most 4300 decimal digits, the text lines I<x> and L<x>L (as protocol 0 writes them, and L<x>L at protocol 1 outside the 4-byte range) read back as the int x in both unpicklers, never as a bool."
    source := "pickle round trip, Doc/library/pickle.rst", status := .proven
    prop := ``TextIntRoundtrip, thm := some ``textIntRoundtrip_proven
    notes := "About the readers only; save_long is pinned by pickle-save-long-twins-sized. Past 4300 digits repr raises ValueError at dump time, in both twins." },
  { id := "pickle-save-long-twins", pyFile := "Modules/_pickle.c"
    pyFns := ["save_long"]
    statement := "For every int and protocol 0-5, the C and Python save_long produce the same bytes or the same exception."
    source := "invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``SaveLongTwinsAgree, thm := some ``saveLongTwinsAgree_refuted
    bug := some "pickle-c-long4-untrimmed-size"
    notes := "C checks the untrimmed byte count, so it refuses -(2**(8*(2**31-1)-1)), which Python encodes in LONG4." },
  { id := "pickle-save-long-same-outcome", pyFile := "Modules/_pickle.c"
    pyFns := ["save_long", "_Pickler.save_long", "encode_long"]
    statement := "For every int except -(2**(8*(2**31-1)-1)) and every protocol 0-5, the C and Python save_long both raise or return the same bytes."
    source := "invariant: C accelerator vs pure-Python twin", status := .proven
    prop := ``SaveLongSameOutcome, thm := some ``saveLongSameOutcome_proven
    notes := "The exclusion is the single counterexample of pickle-save-long-twins. Past the LONG4 limit both raise, with different classes." },
  { id := "pickle-save-long-twins-sized", pyFile := "Modules/_pickle.c"
    pyFns := ["save_long", "_Pickler.save_long", "encode_long"]
    statement := "For every int with bit_length/8 + 1 <= 0x7fffffff and every protocol 0-5, the C and Python save_long produce the same bytes, so they choose among BININT1, BININT2, BININT, LONG1, LONG4, INT and LONG identically at every boundary."
    source := "invariant: C accelerator vs pure-Python twin", status := .proven
    prop := ``SaveLongTwinsAgreeSized, thm := some ``saveLongTwinsAgreeSized_proven
    notes := "The hypothesis is exactly the C size check that the refuted property trips." },
  { id := "pickle-int-line-twins", pyFile := "Modules/_pickle.c"
    pyFns := ["load_int"]
    statement := "For every complete INT line, the C and Python unpicklers accept the same lines and return the same value, including int vs bool."
    source := "invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``IntLineTwins, thm := some ``intLineTwins_refuted
    bug := some "pickle-c-nul-in-text-args"
    notes := "I12\\0 is 12 in C and ValueError in Python. python/cpython#126996, open. The bool spellings of 3.14 are gone: load_int now tests for 00 and 01 as Python does." },
  { id := "pickle-int-line-twins-no-nul", pyFile := "Modules/_pickle.c"
    pyFns := ["load_int"]
    statement := "The same, for lines without NUL bytes."
    source := "invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``IntLineTwinsNoNul, thm := some ``intLineTwinsNoNul_refuted
    bug := some "pickle-c-int-digit-limit"
    notes := "5000 zeros and a 1 are 1 through strtol in C and over the digit limit in Python." },
  { id := "pickle-int-line-twins-narrow", pyFile := "Modules/_pickle.c"
    pyFns := ["load_int", "_Unpickler.load_int"]
    statement := "For every complete INT line that is not a line with NUL that C accepts, and not a line past the digit limit that C's strtol path accepts, the C strtol fast path, its PyLong_FromString fallback and Python's int() accept the same lines and return the same value, including the bools I00 and I01."
    source := "invariant: C accelerator vs pure-Python twin", status := .proven
    prop := ``IntLineTwinsPrecise, thm := some ``intLineTwinsPrecise_proven
    notes := "The hypotheses are exactly the two refutations above; lines both twins reject stay in the statement. Exception classes can differ (an empty line is UnpicklingError in C, ValueError in Python)." },
  { id := "pickle-long-line-twins", pyFile := "Modules/_pickle.c"
    pyFns := ["load_long"]
    statement := "For every complete LONG line, the C and Python unpicklers accept the same lines and return the same value."
    source := "invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``LongLineTwins, thm := some ``longLineTwins_refuted
    bug := some "pickle-c-nul-in-text-args"
    notes := "L5\\0 is 5 in C and ValueError in Python." },
  { id := "pickle-long-line-twins-no-nul", pyFile := "Modules/_pickle.c"
    pyFns := ["load_long", "_Unpickler.load_long"]
    statement := "For every complete LONG line, with or without the L suffix, except lines with NUL that C accepts, the C and Python unpicklers accept the same lines and return the same value."
    source := "invariant: C accelerator vs pure-Python twin", status := .proven
    prop := ``LongLineTwinsPrecise, thm := some ``longLineTwinsPrecise_proven
    notes := "The hypothesis is exactly the refuted case. Includes the 4300-digit limit, whitespace and underscores." },
  { id := "pickle-dumps-twins", pyFile := "Modules/_pickle.c"
    pyFns := ["_pickle_dumps_impl", "_dumps"]
    statement := "For every plain value, int protocol argument, C stack room and Python frame budget, pickle.dumps and pickle._dumps produce the same bytes or the same exception."
    source := "invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``DumpsTwinsAgreeR, thm := some ``dumpsTwinsAgreeR_refuted
    bug := some "pickle-protocol-long-overflow"
    notes := "protocol=-2**63-1 is OverflowError in C and the highest protocol in Python." },
  { id := "pickle-dumps-twins-long", pyFile := "Modules/_pickle.c"
    pyFns := ["_pickle_dumps_impl", "_dumps"]
    statement := "The same, for protocol arguments within C long."
    source := "invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``DumpsTwinsAgreeLongR, thm := some ``dumpsTwinsAgreeLongR_refuted
    bug := some "pickle-py-oversize-struct-error"
    notes := "bytes(2**32) at protocol 3: OverflowError in C, struct.error in Python." },
  { id := "pickle-dumps-twins-rec", pyFile := "Modules/_pickle.c"
    pyFns := ["save", "save_list", "_Pickler.save", "_Pickler.save_list", "_Pickler._batch_appends"]
    statement := "For every C stack room and Python frame budget, on the values and protocols of pickle-dumps-twins-narrow, pickle.dumps and pickle._dumps both raise or return the same bytes."
    source := "invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``DumpsTwinsRec, thm := some ``dumpsTwinsRec_refuted
    bug := some "pickle-twins-recursion-limit"
    notes := "Witness [[]] with 100 levels of room and 5 frames. At the default limit, lists 331 deep fail in pickle._dumps and pickle in C (probe); python/cpython#47369." },
  { id := "pickle-dumps-twins-narrow", pyFile := "Modules/_pickle.c"
    pyFns := ["save_none", "save_bool", "save_long", "_save_bytes_data", "_save_bytearray_data", "save_unicode", "write_unicode_binary", "memo_get", "_Pickler_Write", "_Pickler_CommitFrame", "_write_size64", "_Pickler_SetBufferCallback", "_Framer.__init__", "_Framer.start_framing", "_Framer.end_framing", "_Pickler.put", "_Pickler.get", "_Pickler.save_none", "_Pickler.save_bool", "_Pickler.save_long", "_Pickler._save_bytes_no_memo", "_Pickler._save_bytearray_no_memo", "encode_long"]
    statement := "With 4 * depth + 4 levels of C stack room and 10 * depth + 18 Python frames left where pickle._dumps is called (depth: the container nesting), for every plain value whose ints pass C's LONG4 size check, protocol None or an int within C long, and buffer_callback None or not, pickle.dumps and pickle._dumps both raise, or both return the same bytes: memoization, framing at protocol 4+, opcode choice, every batch size of list, dict and set, and the reduce paths for bytes, bytearray, set and frozenset included."
    source := "invariant: C accelerator vs pure-Python twin", status := .open
    prop := ``DumpsTwinsNarrow
    notes := "Open: false on a fresh interpreter, the default state, which persists after import pickle and other encodes. There the first protocol 0 str looks up the raw-unicode-escape codec in Python frames (encodings.search_function, importlib), so 'a' needs 15 frames, b'xy' 20 and bytearray(b'z') 25 against the bound of 18 (probe). Needs a codec-cache model in the Python mirror. The Lean theorem dumpsTwinsNarrow_proven holds of the model, which has no codec registry." },
  { id := "pickle-dumps-twins-norec", pyFile := "Modules/_pickle.c"
    pyFns := ["save_none", "save_bool", "save_long", "_save_bytes_data", "_save_bytearray_data", "save_unicode", "write_unicode_binary", "memo_get", "_Pickler_Write", "_Pickler_CommitFrame", "_write_size64", "_Pickler_SetBufferCallback", "_Framer.__init__", "_Framer.start_framing", "_Framer.end_framing", "_Pickler.put", "_Pickler.get", "_Pickler.save_none", "_Pickler.save_bool", "_Pickler.save_long", "_Pickler._save_bytes_no_memo", "_Pickler._save_bytearray_no_memo", "encode_long"]
    statement := "For every C stack room and Python frame budget under which neither twin raises its RecursionError, on the values and protocols of pickle-dumps-twins-narrow, pickle.dumps and pickle._dumps both raise, or both return the same bytes."
    source := "invariant: C accelerator vs pure-Python twin", status := .proven
    prop := ``DumpsTwinsNoRec, thm := some ``dumpsTwinsNoRec_proven
    notes := "EncRecApprox.lean: every bounded encoder computes what its frames-free twin computes or raises its RecursionError. No frame bound: on a fresh interpreter the Python twin's extra codec-lookup frames can only add RecursionErrors, which the hypothesis excludes." },
  { id := "pickle-dumps-protocol-float", pyFile := "Modules/_pickle.c"
    pyFns := ["_Pickler_SetProtocol", "_Pickler.__init__"]
    statement := "With the room and frames of pickle-dumps-twins-narrow, for every protocol object (None, int, float, or another type), pickle.dumps and pickle._dumps both raise or return the same bytes."
    source := "invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``DumpsTwinsProtocol, thm := some ``dumpsTwinsProtocol_refuted
    bug := some "pickle-protocol-float"
    notes := "pickle.dumps(None, 2.5) is TypeError (PyLong_AsLong); pickle._dumps(None, 2.5) is b'\\x80\\x02N.' (int(2.5))." },
  { id := "pickle-atoms-exact", pyFile := "Modules/_pickle.c"
    pyFns := ["save_none", "save_bool", "_Pickler_SetBufferCallback", "_Pickler.save_none", "_Pickler.save_bool",
      "_Framer.__init__", "_Framer.start_framing", "_Framer.end_framing"]
    statement := "For protocols 0-5, buffer_callback None or not, every C stack room of 4 levels and up and every budget of 18 frames and up: pickle.dumps and pickle._dumps of None, True and False raise ValueError 'buffer_callback needs protocol >= 5' with a callback below protocol 5, and otherwise return PROTO p from protocol 2, then N, NEWTRUE/NEWFALSE from protocol 2 or I01/I00 lines below, then STOP, with no FRAME (the frame holds under 4 bytes)."
    source := "pickle stream format, Lib/pickletools.py (NONE, NEWTRUE, NEWFALSE, INT, PROTO, FRAME); Doc/library/pickle.rst (buffer_callback)", status := .proven
    prop := ``AtomsExact, thm := some ``atomsExact_proven },
  { id := "pickle-memo-ops-exact", pyFile := "Modules/_pickle.c"
    pyFns := ["memo_get", "_Pickler.put", "_Pickler.get"]
    statement := "For every protocol and memo index, both picklers' PUT and GET opcodes: MEMOIZE from protocol 4 (PUT); text PUT/GET with the decimal index at protocol 0; BINPUT/BINGET with the index byte below 256; LONG_BINPUT/LONG_BINGET with a 4-byte field that reads back as the index below 2**32; an error from 2**32."
    source := "pickle stream format, Lib/pickletools.py (PUT, BINPUT, LONG_BINPUT, GET, BINGET, LONG_BINGET, MEMOIZE)", status := .proven
    prop := ``MemoOpsExact, thm := some ``memoOpsExact_proven
    notes := "memo_put is not claimed (its fast-mode return is not modelled)." },
  { id := "pickle-bytes-classes", pyFile := "Modules/_pickle.c"
    pyFns := ["_save_bytes_data", "_Pickler._save_bytes_no_memo", "_write_size64"]
    statement := "For every bytes payload and protocol 3 and up, both picklers write SHORT_BINBYTES with a 1-byte length to 255 bytes, BINBYTES with a 4-byte length below 2**32, BINBYTES8 with an 8-byte length from protocol 4 (each length field reads back as the size), and raise at protocol 3 from 2**32; payloads of 64 KiB and up bypass the frame."
    source := "pickle stream format, Lib/pickletools.py (SHORT_BINBYTES, BINBYTES, BINBYTES8); PEP 3154", status := .proven
    prop := ``BytesClassesBoth, thm := some ``bytesClassesBoth_proven },
  { id := "pickle-str-classes", pyFile := "Modules/_pickle.c"
    pyFns := ["write_unicode_binary", "save_unicode", "_write_size64"]
    statement := "For every UTF-8 payload and protocol 1 and up, both picklers write SHORT_BINUNICODE with a 1-byte length to 255 bytes from protocol 4, BINUNICODE with a 4-byte length below 2**32, BINUNICODE8 with an 8-byte length from protocol 4 (each reads back as the size), and raise below protocol 4 from 2**32; at protocol 0 C writes UNICODE, the raw-unicode-escape text and a newline."
    source := "pickle stream format, Lib/pickletools.py (SHORT_BINUNICODE, BINUNICODE, BINUNICODE8, UNICODE)", status := .proven
    prop := ``StrClassesBoth, thm := some ``strClassesBoth_proven
    notes := "The escape text itself is the shared cRawUnicodeEscape (raw_unicode_escape is not claimed). Python's protocol 0 line is not claimed: its raw-unicode-escape codec lookup runs Python frames until cached, which the model does not have." },
  { id := "pickle-bytearray-exact", pyFile := "Modules/_pickle.c"
    pyFns := ["_save_bytearray_data", "_Pickler._save_bytearray_no_memo", "_write_size64"]
    statement := "For every bytearray payload at protocol 5, both picklers write BYTEARRAY8 with an 8-byte length that reads back as the size, outside the frame from 64 KiB."
    source := "pickle stream format, Lib/pickletools.py (BYTEARRAY8); PEP 574", status := .proven
    prop := ``BytearrayExact, thm := some ``bytearrayExact_proven },
  { id := "pickle-bytearray-obj-exact", pyFile := "Modules/_pickle.c"
    pyFns := ["_save_bytearray_data", "_write_size64"]
    statement := "C save() on a bytearray not yet in the memo, protocol 5, any payload and stack room of a level or more: the opcode boundary, BYTEARRAY8 with an 8-byte length that reads back as the size and the payload (outside the frame from 64 KiB), MEMOIZE, and the bytearray memoized under the next index."
    source := "pickle stream format, Lib/pickletools.py (BYTEARRAY8, MEMOIZE); PEP 574", status := .proven
    prop := ``BytearrayObjExact, thm := some ``bytearrayObjExact_proven },
  { id := "pickle-frames-exact", pyFile := "Modules/_pickle.c"
    pyFns := ["_Pickler_CommitFrame", "_Pickler_Write", "_write_size64", "_Framer.__init__",
      "_Framer.start_framing", "_Framer.end_framing"]
    statement := "Both framers between start and finish: a frame of at least 4 bytes is written as FRAME with an 8-byte length that reads back as its size, a shorter one bare; at an opcode boundary a frame of 64 KiB or more is committed and a new one opened, a smaller one is continued."
    source := "PEP 3154 (FRAME); Lib/pickletools.py", status := .proven
    prop := ``FramesExact, thm := some ``framesExact_proven
    notes := "The C clauses follow from the FR invariant of EncFrame.lean (cFrame_py)." },
  { id := "pickle-dumps-twins-exact-sized", pyFile := "Modules/_pickle.c"
    pyFns := ["_pickle_dumps_impl", "_dumps"]
    statement := "With no str or bytes payload over 4 GiB below protocol 4, and fewer than 2**32 memoized objects, pickle.dumps and pickle._dumps produce the same bytes or the same exception, class and message."
    source := "invariant: C accelerator vs pure-Python twin", status := .open
    prop := ``DumpsTwinsExactSized
    notes := "Open: EncSim's Out relation forgets the exception. Needs the simulation redone with equal exceptions and SizeOk threaded through every lemma. The only exceptions left are the repr digit limit, which is equal in both twins." },
  { id := "pickle-roundtrip", pyFile := "Lib/pickle.py"
    pyFns := ["_dumps", "_loads", "_pickle_dumps_impl", "_pickle_loads_impl"]
    statement := "For every well-formed plain value (hashable distinct keys and set elements, consistent ids, valid code points), every protocol 0-5 and every pairing of the two picklers and two unpicklers, loads(dumps(x, p)) is x with structure and type preserved, whenever dumps returns."
    source := "Doc/library/pickle.rst; invariant", status := .open
    prop := ``RoundTrip
    notes := "Open: needs a compiler-correctness proof over the memo, the heap (lists are memoized before their items are appended) and frames. Difftest evidence only; the integer and text-line cases are proven separately." },
  { id := "pickle-loads-twins-exact", pyFile := "Modules/_pickle.c"
    pyFns := ["_pickle_loads_impl", "_loads"]
    statement := "On every data-only stream, pickle.loads and pickle._loads raise the same exception class."
    source := "invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``LoadsTwinsExact, thm := some ``loadsTwinsExact_refuted
    bug := some "pickle-py-unpickler-raw-exceptions"
    notes := "POP on an empty stack: UnpicklingError in C, IndexError in Python. Allowed by the docs." },
  { id := "pickle-loads-twins-accept", pyFile := "Modules/_pickle.c"
    pyFns := ["_pickle_loads_impl", "_loads"]
    statement := "pickle.loads and pickle._loads accept the same data-only streams and return equal objects."
    source := "invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``LoadsTwinsAccept, thm := some ``loadsTwinsAccept_refuted
    bug := some "pickle-c-nul-in-text-args"
    notes := "I12\\0 as a whole stream. An empty APPENDS or ADDITEMS on the wrong target no longer differs: do_append and load_additems look the method up as Python does. The other text-opcode and memo divergences have their own entries." },
  { id := "pickle-memoize-twins", pyFile := "Modules/_pickle.c"
    pyFns := []
    statement := "After any BINPUT, MEMOIZE stores under the number of elements in the memo in both unpicklers, so a following BINGET finds the same object or fails in both."
    source := "Lib/pickletools.py:1874-1875 (MEMOIZE); invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``MemoizeTwins, thm := some ``memoizeTwins_refuted
    bug := some "pickle-c-memo-dict-unsynced"
    notes := "BINPUT 200 sends the key to memo_dict without counting it, so MEMOIZE writes index 0 in C and index 1 in Python: new in 3.15." },
  { id := "pickle-loads-twins-narrow", pyFile := "Modules/_pickle.c"
    pyFns := ["_pickle_loads_impl", "_loads"]
    statement := "On every data-only stream whose run meets none of the divergences on record (the INT digit limit, NUL in text arguments, PUT index above sys.maxsize, a PUT index that C may keep in memo_dict, a payload of at least 1 MiB that overruns its frame), pickle.loads and pickle._loads both raise or return equal objects."
    source := "invariant: C accelerator vs pure-Python twin", status := .open
    prop := ``LoadsTwinsNarrow
    notes := "Open: the readers and most handlers now run in step (pickle-reader-twins, pickle-load-*-twins). Still missing: INT, LONG, FLOAT, BINFLOAT, GET, PUT, the BINBYTES family and FRAME under the hazards, the dispatch over the tables, and the loop with HazFree." },
  { id := "pickle-load-const-twins", pyFile := "Modules/_pickle.c"
    pyFns := ["load_none", "load_bool", "load_empty_list", "load_empty_dict", "load_empty_set", "load_proto", "load_mark", "Pdata_push", "_Unpickler.load_none", "_Unpickler.load_true", "_Unpickler.load_false", "_Unpickler.load_empty_list", "_Unpickler.load_empty_dictionary", "_Unpickler.load_empty_set", "_Unpickler.load_proto", "_Unpickler.load_mark"]
    statement := "NONE, NEWTRUE, NEWFALSE, EMPTY_LIST, EMPTY_DICT, EMPTY_SET, PROTO and MARK: From every pair of related unpickler states (same input position and frame, stack, marks, memo, heap, protocol), the C handler and the Python handler both succeed into related states, or both raise with the same exception class or the one stated mapping (C UnpicklingError for Python's raw IndexError on an empty stack, a missing MARK or an odd item list: pickle-loads-twins-exact), or C raises a read error (input ran out: pickle-loads-trunc-class) while Python goes on with nothing left to read."
    source := "invariant: C accelerator vs pure-Python twin", status := .proven
    prop := ``HandConstTwins, thm := some ``handConstTwins_proven
    notes := "DecHand.lean, DecStack.lean. PROTO: both reject a byte above 5 (ValueError) and keep the byte otherwise; a wrong stored protocol breaks the relation." },
  { id := "pickle-load-binint-twins", pyFile := "Modules/_pickle.c"
    pyFns := ["load_binint", "load_binint1", "load_binint2", "load_binintx", "calc_binint", "_Unpickler.load_binint", "_Unpickler.load_binint1", "_Unpickler.load_binint2", "_Unpickler.load_long1", "_Unpickler.load_long4"]
    statement := "BININT, BININT1, BININT2, LONG1 and LONG4: From every pair of related unpickler states (same input position and frame, stack, marks, memo, heap, protocol), the C handler and the Python handler both succeed into related states, or both raise with the same exception class or the one stated mapping (C UnpicklingError for Python's raw IndexError on an empty stack, a missing MARK or an odd item list: pickle-loads-twins-exact), or C raises a read error (input ran out: pickle-loads-trunc-class) while Python goes on with nothing left to read."
    source := "invariant: C accelerator vs pure-Python twin", status := .proven
    prop := ``HandBinIntTwins, thm := some ``handBinIntTwins_proven
    notes := "calc_binint is signed for 4 bytes and unsigned for 1 and 2 (calcBinint_1/_2/_4); LONG1/LONG4 go through load_counted_long, already credited by pickle-load-counted-long." },
  { id := "pickle-load-text-twins", pyFile := "Modules/_pickle.c"
    pyFns := ["load_string", "load_counted_binstring", "load_counted_binunicode", "load_unicode", "_Unpickler.load_string", "_Unpickler.load_binstring", "_Unpickler.load_short_binstring", "_Unpickler.load_unicode", "_Unpickler.load_binunicode", "_Unpickler.load_short_binunicode", "_Unpickler.load_binunicode8"]
    statement := "STRING, BINSTRING, SHORT_BINSTRING, UNICODE, BINUNICODE, SHORT_BINUNICODE, and BINUNICODE8 with a length up to sys.maxsize (above it: pickle-load-binunicode8-class): From every pair of related unpickler states (same input position and frame, stack, marks, memo, heap, protocol), the C handler and the Python handler both succeed into related states, or both raise with the same exception class or the one stated mapping (C UnpicklingError for Python's raw IndexError on an empty stack, a missing MARK or an odd item list: pickle-loads-twins-exact), or C raises a read error (input ran out: pickle-loads-trunc-class) while Python goes on with nothing left to read."
    source := "invariant: C accelerator vs pure-Python twin", status := .proven
    prop := ``HandTextTwins, thm := some ``handTextTwins_proven
    notes := "Over the shared decoders of the model (ASCII/strict, raw-unicode-escape, UTF-8 surrogatepass). The NUL-in-line divergence is in INT/LONG/GET/PUT, not here." },
  { id := "pickle-load-stack-twins", pyFile := "Modules/_pickle.c"
    pyFns := ["marker", "Pdata_pop", "Pdata_poptuple", "Pdata_poplist", "Pdata_stack_underflow", "load_pop", "load_pop_mark", "load_dup", "load_tuple", "load_counted_tuple", "load_list", "load_frozenset", "_Unpickler.pop_mark", "_Unpickler.load_pop", "_Unpickler.load_pop_mark", "_Unpickler.load_dup", "_Unpickler.load_tuple", "_Unpickler.load_empty_tuple", "_Unpickler.load_tuple1", "_Unpickler.load_tuple2", "_Unpickler.load_tuple3", "_Unpickler.load_list", "_Unpickler.load_frozenset"]
    statement := "POP, POP_MARK, DUP, TUPLE, EMPTY_TUPLE, TUPLE1-3, LIST and FROZENSET, including stack underflow against the fence and a missing MARK: From every pair of related unpickler states (same input position and frame, stack, marks, memo, heap, protocol), the C handler and the Python handler both succeed into related states, or both raise with the same exception class or the one stated mapping (C UnpicklingError for Python's raw IndexError on an empty stack, a missing MARK or an odd item list: pickle-loads-twins-exact), or C raises a read error (input ran out: pickle-loads-trunc-class) while Python goes on with nothing left to read."
    source := "invariant: C accelerator vs pure-Python twin", status := .proven
    prop := ``HandStackTwins, thm := some ``handStackTwins_proven
    notes := "C keeps one stack with a fence (Pdata, marks); Python keeps a stack and a metastack. DR relates them: C stack = Python stack ++ flattened metastack, marks = cumulative sizes." },
  { id := "pickle-load-fill-twins", pyFile := "Modules/_pickle.c"
    pyFns := ["do_append", "load_append", "load_appends", "do_setitems", "load_setitem", "load_setitems", "load_dict", "load_additems", "_Unpickler.load_append", "_Unpickler.load_appends", "_Unpickler.load_setitem", "_Unpickler.load_setitems", "_Unpickler.load_dict", "_Unpickler.load_additems"]
    statement := "APPEND, APPENDS, SETITEM and ADDITEMS on lists, bytearrays, dicts and sets, with underflow and targets lacking extend/append/add; SETITEMS and DICT on every state except an odd item list on which Python fails at a pair before the missing value (pickle-load-dict-odd-class, pickle-load-setitems-odd-class): From every pair of related unpickler states (same input position and frame, stack, marks, memo, heap, protocol), the C handler and the Python handler both succeed into related states, or both raise with the same exception class or the one stated mapping (C UnpicklingError for Python's raw IndexError on an empty stack, a missing MARK or an odd item list: pickle-loads-twins-exact), or C raises a read error (input ran out: pickle-loads-trunc-class) while Python goes on with nothing left to read."
    source := "invariant: C accelerator vs pure-Python twin", status := .proven
    prop := ``HandFillTwins, thm := some ``handFillTwins_proven
    notes := "do_append is called with Py_SIZE-1 by APPEND; the C list fast path and Python's extend agree on the modelled types (append_ext). A non-hashable key fails in both." },
  { id := "pickle-load-memo-twins", pyFile := "Modules/_pickle.c"
    pyFns := ["_Unpickler_MemoGet", "_Unpickler_MemoPut", "load_binget", "load_long_binget", "load_binput", "load_long_binput", "load_memoize", "_Unpickler.load_binget", "_Unpickler.load_long_binget", "_Unpickler.load_binput", "_Unpickler.load_long_binput", "_Unpickler.load_memoize"]
    statement := "BINGET, LONG_BINGET and MEMOIZE from all related states, and BINPUT/LONG_BINPUT whenever the key is below 32 or at most twice len(memo) (the keys C keeps in its array): From every pair of related unpickler states (same input position and frame, stack, marks, memo, heap, protocol), the C handler and the Python handler both succeed into related states, or both raise with the same exception class or the one stated mapping (C UnpicklingError for Python's raw IndexError on an empty stack, a missing MARK or an odd item list: pickle-loads-twins-exact), or C raises a read error (input ran out: pickle-loads-trunc-class) while Python goes on with nothing left to read."
    source := "invariant: C accelerator vs pure-Python twin", status := .proven
    prop := ``HandMemoTwins, thm := some ``handMemoTwins_proven
    notes := "The relation keeps memo_dict empty and every array key below memo_size (>= 32). The excluded keys go to memo_dict in C, which MEMOIZE ignores: pickle-memoize-twins, refuted. LONG_BINPUT's negative check is dead on 64-bit (calc_binsize of 4 bytes)." },
  { id := "pickle-load-global-twins", pyFile := "Modules/_pickle.c"
    pyFns := ["load_global", "load_stack_global", "load_reduce", "_Unpickler.load_global", "_Unpickler.load_stack_global", "_Unpickler.load_reduce"]
    statement := "GLOBAL, STACK_GLOBAL and REDUCE over the five modelled globals: From every pair of related unpickler states (same input position and frame, stack, marks, memo, heap, protocol), the C handler and the Python handler both succeed into related states, or both raise with the same exception class or the one stated mapping (C UnpicklingError for Python's raw IndexError on an empty stack, a missing MARK or an odd item list: pickle-loads-twins-exact), or C raises a read error (input ran out: pickle-loads-trunc-class) while Python goes on with nothing left to read."
    source := "invariant: C accelerator vs pure-Python twin", status := .proven
    prop := ``HandGlobTwins, thm := some ``handGlobTwins_proven
    notes := "C pops func where Python reads stack[-1] and overwrites it; same stack after. find_class and arbitrary globals are out of scope (Obj.lean findGlob), except an empty module name, ValueError('Empty module name') from __import__(''). load_global mirrors C's two len < 2 bad_readline checks (:6379-6380, :6386-6389) and both twins decode the module name before reading the second line (:6381, pickle.py:1665); where C's check fires Python fails in find_class, so the ReadErr exemption applies and the class difference is pickle-load-global-empty-class (refuted). Checked on 3.15.2: b'c\\xff\\n' is UnicodeDecodeError in both before the missing second line." },
  { id := "pickle-load-global-empty-class", pyFile := "Modules/_pickle.c"
    pyFns := ["load_global", "_Unpickler.load_global"]
    statement := "From related states, whenever both GLOBAL handlers raise, they raise the same exception class (or C UnpicklingError for Python IndexError)."
    source := "invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``GlobalExactClass, thm := some ``globalExactClass_refuted
    bug := some "pickle-c-global-empty-line"
    notes := "The input \\n\\n after GLOBAL (stream b'c\\n\\n.'): C's len < 2 check raises UnpicklingError('pickle data was truncated'), Python ValueError('Empty module name')." },
  { id := "pickle-calc-binsize", pyFile := "Modules/_pickle.c"
    pyFns := ["calc_binsize"]
    statement := "On 64-bit, for any byte string of at most 8 bytes, calc_binsize returns its little-endian unsigned value when that value is at most PY_SSIZE_T_MAX and -1 otherwise; it never returns -1 for at most 4 bytes, and for 8 bytes returns -1 exactly when the last byte is >= 0x80."
    source := "Modules/_pickle.c:5575-5600 (the nbytes > sizeof(size_t) loop is dead on 64-bit: callers pass 1, 4 or 8)"
    status := .proven, prop := ``CalcBinsizeRule, thm := some ``calcBinsizeRule_proven
    notes := "Wrong-function test: always -1, big-endian, or rejecting any 4-byte size with the high bit set fail. Checked on 3.15.2: BINBYTES8 with length 2**63-1 reaches the read (truncated), 2**63 is OverflowError." },
  { id := "pickle-load-binunicode8-class", pyFile := "Modules/_pickle.c"
    pyFns := ["load_counted_binunicode", "calc_binsize", "_Unpickler.load_binunicode8"]
    statement := "From related states, the BINUNICODE8 handlers of the two unpicklers raise the same exception class whenever both raise."
    source := "invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``Binunicode8Exact, thm := some ``binunicode8Exact_refuted
    bug := some "pickle-loads-oversize-class"
    notes := "A length of 2**63: OverflowError in C, UnpicklingError in Python. BINBYTES8 and BYTEARRAY8 differ the same way (reproducer)." },
  { id := "pickle-load-dict-odd-class", pyFile := "Modules/_pickle.c"
    pyFns := ["load_dict", "_Unpickler.load_dict"]
    statement := "From related states, the DICT handlers raise the same class, or C UnpicklingError for Python IndexError, whenever both raise."
    source := "invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``DictOddExact, thm := some ``dictOddExact_refuted
    bug := some "pickle-c-odd-items-checked-first"
    notes := "MARK [] None None DICT: C rejects the odd count (UnpicklingError), Python first hashes the list key (TypeError)." },
  { id := "pickle-load-setitems-odd-class", pyFile := "Modules/_pickle.c"
    pyFns := ["do_setitems", "load_setitems", "_Unpickler.load_setitems"]
    statement := "From related states, the SETITEMS handlers raise the same class, or C UnpicklingError for Python IndexError, whenever both raise."
    source := "invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``SetitemsOddExact, thm := some ``setitemsOddExact_refuted
    bug := some "pickle-c-odd-items-checked-first"
    notes := "{} MARK [] None None SETITEMS: UnpicklingError in C, TypeError in Python." },
  { id := "pickle-loads-trunc-class", pyFile := "Modules/_pickle.c"
    pyFns := ["load_binint", "_Unpickler.load_binint"]
    statement := "On every data-only stream on which pickle.loads raises UnpicklingError, pickle._loads raises UnpicklingError too."
    source := "invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``LoadsTruncClass, thm := some ``loadsTruncClass_refuted
    bug := some "pickle-py-unpickler-raw-exceptions"
    notes := "J\\x01\\x02: C 'pickle data was truncated', Python struct.error. This is the ReadErr exemption of the per-opcode entries: where C's reader runs out, Python's class is not pinned." },
  { id := "pickle-reader-twins", pyFile := "Lib/pickle.py"
    pyFns := ["_Unframer.read", "_Unframer.readline"]
    statement := "From every pair of related states over a bytes input, framed or not, read(n) and readline() of the Python unframer and the C reader return the same bytes into related states, or both raise UnpicklingError, or C raises a read error (input ran out) where Python returns what is left and is at the end of its input."
    source := "invariant: C accelerator vs pure-Python twin", status := .proven
    prop := ``ReaderTwins, thm := some ``readerTwins_proven
    notes := "DecStep.lean, DecLine.lean. The relation covers C still inside a frame and C having left a used-up frame. Payloads of 1 MiB or more read in chunks are pickle-frame-chunk-twins." },
  { id := "pickle-frame-twins", pyFile := "Lib/pickle.py"
    pyFns := ["_Unframer.load_frame", "load_frame"]
    statement := "For a stream starting with a FRAME of any length, the two unpicklers accept the same streams and return equal objects."
    source := "PEP 3154; invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``FrameTwins, thm := some ``frameTwins_refuted
    bug := some "pickle-c-nul-in-text-args"
    notes := "A frame around I12\\0: the body is unconstrained, so a divergence outside a frame is one inside it. A frame longer than the data no longer differs: pickle-frame-read." },
  { id := "pickle-frame-read", pyFile := "Lib/pickle.py"
    pyFns := ["_Unframer.load_frame", "_Unframer._chunked_file_read", "_Unpickler.load_frame", "load_frame"]
    statement := "FRAME n at the start of a stream, for every n up to sys.maxsize: with fewer than n bytes left both unpicklers raise, EOFError in Python; otherwise both hold exactly the next n bytes as the frame and continue at its first byte."
    source := "PEP 3154: a frame of the stated length; python/cpython#128853", status := .proven
    prop := ``FrameRead, thm := some ``frameRead_proven
    notes := "chunkedFileRead_run shows the chunk loop reads what one file_read would, on a BytesIO." },
  { id := "pickle-frame-chunk-twins", pyFile := "Modules/_pickle.c"
    pyFns := []
    statement := "A BINBYTES payload that runs past the end of its frame is rejected by both unpicklers, wherever the frame ends."
    source := "invariant: C accelerator vs pure-Python twin; the check in _Unpickler_ReadInto, Modules/_pickle.c:1514-1562; Lib/pickle.py:284-295", status := .refuted
    prop := ``FrameChunkTwins, thm := some ``frameChunkTwins_refuted
    bug := some "pickle-c-frame-chunk-straddle"
    notes := "A frame ending 1 MiB into a 2 MiB payload: the chunked read of 3.15 leaves the frame without an error; Python raises. C rejects every other frame end. BYTEARRAY8 is accepted by both twins at such a frame end, so it is not a twin difference." },
  { id := "pickle-put-twins", pyFile := "Modules/_pickle.c"
    pyFns := ["load_put"]
    statement := "For every decimal PUT index, the two unpicklers accept the same stream and return equal objects."
    source := "invariant: C accelerator vs pure-Python twin", status := .refuted
    prop := ``PutTwins, thm := some ``putTwins_refuted
    bug := some "pickle-c-put-index-ssize"
    notes := "Index 2**63: OverflowError in C. Maintainers: not a bug (python/cpython#144410)." },
  { id := "pickletools-read-uint-exact", pyFile := "Lib/pickletools.py"
    pyFns := ["read_uint1", "read_uint2", "read_uint4", "read_uint8"]
    statement := "At any position of any stream, read_uint1, 2, 4 and 8 return the integer struct.pack wrote and advance by its size, and raise ValueError on fewer bytes."
    source := "docstrings of the readers, Lib/pickletools.py:214-308", status := .proven
    prop := ``ReadUintExact, thm := some ``readUintExact_proven },
  { id := "pickletools-read-int4-exact", pyFile := "Lib/pickletools.py"
    pyFns := ["read_int4"]
    statement := "At any position of any stream, read_int4 returns every int struct.pack('<i') wrote, negative ones included, and raises ValueError('not enough data in stream to read int4') on fewer than four bytes."
    source := "docstring of read_int4, Lib/pickletools.py:254-266", status := .proven
    prop := ``ReadInt4Exact, thm := some ``readInt4Exact_proven },
  { id := "pickletools-read-bytes-exact", pyFile := "Lib/pickletools.py"
    pyFns := ["read_bytes1", "read_string1", "read_bytes4", "read_bytes8", "read_bytearray8", "read_uint1", "read_uint4", "read_uint8"]
    statement := "At any position of any stream, read_bytes1, read_string1, read_bytes4, read_bytes8 and read_bytearray8 return a complete payload (latin-1 text for string1) and stop after it; raise 'expected n bytes in a <name>, but only m remain' on a short payload, the count reader's ValueError on a short count, and '<name> byte count > sys.maxsize: n' on an 8-byte count above sys.maxsize."
    source := "docstrings of the readers, Lib/pickletools.py:411-593", status := .proven
    prop := ``ReadBytesExact, thm := some ``readBytesExact_proven },
  { id := "pickletools-read-string4-exact", pyFile := "Lib/pickletools.py"
    pyFns := ["read_string4", "read_int4"]
    statement := "At any position of any stream, read_string4 returns the latin-1 text of a complete payload, and raises 'string4 byte count < 0: n' on every negative count, 'expected n bytes in a string4, but only m remain' on a short payload, and read_int4's ValueError on a short count."
    source := "docstring of read_string4, Lib/pickletools.py:440-460", status := .proven
    prop := ``ReadString4Exact, thm := some ``readString4Exact_proven },
  { id := "pickletools-read-long-exact", pyFile := "Lib/pickletools.py"
    pyFns := ["read_long1", "read_long4", "read_uint1", "read_int4"]
    statement := "At any position of any stream, read_long1 and read_long4 return decode_long of a complete payload (so encode_long reads back), and raise 'not enough data in stream to read long1/long4' on a short payload, the count reader's ValueError on a short count, and for read_long4 'long4 byte count < 0: n' on every negative count."
    source := "LONG1 and LONG4 format, Lib/pickletools.py:875-937", status := .proven
    prop := ``ReadLongExact, thm := some ``readLongExact_proven },
  { id := "pickletools-read-unicode-exact", pyFile := "Lib/pickletools.py"
    pyFns := ["read_unicodestring1", "read_unicodestring4", "read_unicodestring8", "read_uint1", "read_uint4", "read_uint8"]
    statement := "At any position of any stream, read_unicodestring1, 4 and 8 return the utf-8/surrogatepass decoding of a complete payload or its UnicodeDecodeError, and raise 'expected n bytes in a <name>, but only m remain' on a short payload, the count reader's ValueError on a short count, and '<name> byte count > sys.maxsize: n' on an 8-byte count above sys.maxsize."
    source := "docstrings of the readers, Lib/pickletools.py:631-737", status := .proven
    prop := ``ReadUnicodeExact, thm := some ``readUnicodeExact_proven },
  { id := "pickletools-read-float8-exact", pyFile := "Lib/pickletools.py"
    pyFns := ["read_float8"]
    statement := "read_float8 consumes exactly the eight bytes of a BINFLOAT, and raises ValueError on fewer."
    source := "docstring of read_float8, Lib/pickletools.py:837-850", status := .proven
    prop := ``ReadFloat8Exact, thm := some ``readFloat8Exact_proven
    notes := "The value of the bytes as a float is struct.unpack's: compared bit for bit by the difftest." },
  { id := "pickletools-read-unicodenl", pyFile := "Lib/pickletools.py"
    pyFns := ["read_unicodestringnl"]
    statement := "read_unicodestringnl is raw-unicode-escape on the line, as in load_unicode, and raises ValueError when the newline is missing."
    source := "twin: pickletools vs pickle", status := .proven
    prop := ``ReadUnicodeNl, thm := some ``readUnicodeNl_proven },
  { id := "pickletools-decimal-short-twin", pyFile := "Lib/pickletools.py"
    pyFns := ["read_decimalnl_short"]
    statement := "On every complete line, read_decimalnl_short and the unpickler's load_int accept the same lines and return the same int or bool, although only one of them keeps the newline for int()."
    source := "twin: pickletools vs pickle", status := .proven
    prop := ``DecimalShortTwin, thm := some ``decimalShortTwin_proven },
  { id := "pickletools-decimal-long-twin", pyFile := "Lib/pickletools.py"
    pyFns := ["read_decimalnl_long"]
    statement := "On every complete line, read_decimalnl_long and the unpickler's load_long return the same int or raise the same exception, message included."
    source := "twin: pickletools vs pickle", status := .proven
    prop := ``DecimalLongTwin, thm := some ``decimalLongTwin_proven },
  { id := "pickletools-read-stringnl-plain", pyFile := "Lib/pickletools.py"
    pyFns := ["read_stringnl"]
    statement := "read_stringnl on a line quoted with either quote and without backslashes returns the text between the quotes, at any position of any stream."
    source := "docstring of read_stringnl, Lib/pickletools.py:317-342", status := .proven
    prop := ``ReadStringnlPlain, thm := some ``readStringnlPlain_proven
    notes := "Lines with escapes go through the same escape decoder as load_string and are difftested. A lone quote is accepted here and rejected by load_string; maintainers hold pickletools may be more lenient (python/cpython#127045)." },
  { id := "pickletools-read-stringnl-exact", pyFile := "Lib/pickletools.py"
    pyFns := ["read_stringnl"]
    statement := "At any position of any stream, read_stringnl returns b decoded as latin-1 from the line repr(b)[1:] with either quote (embedded escapes undone), and escape_decode of the text between the quotes on any quoted line; it raises 'no newline found when trying to read stringnl' without a newline, 'string quote %r not found at both ends of %r' when the closing quote is missing, and 'no string quotes around %r' without a leading quote."
    source := "docstring of read_stringnl, Lib/pickletools.py:317-362", status := .proven
    prop := ``ReadStringnlExact, thm := some ``readStringnlExact_proven
    notes := "The two messages that embed reprs are compared by prefix (the ~ messages); the difftest compares them in full." },
  { id := "pickletools-noescape-verbatim", pyFile := "Lib/pickletools.py"
    pyFns := ["read_stringnl_noescape"]
    statement := "read_stringnl_noescape returns every decodable line as load_global and load_persid read it, untouched."
    source := "stringnl_noescape descriptor, Lib/pickletools.py:377-386; twin", status := .refuted
    prop := ``NoescapeVerbatim, thm := some ``noescapeVerbatim_refuted
    bug := some "pickle-tools-noescape-decodes-escapes"
    notes := "A line ending in a backslash raises ValueError, and valid protocol 0 persistent ids reach it." },
  { id := "pickletools-noescape-no-backslash", pyFile := "Lib/pickletools.py"
    pyFns := ["read_stringnl_noescape", "read_stringnl_noescape_pair", "read_stringnl"]
    statement := "On every line without a backslash, read_stringnl_noescape returns the UTF-8 decoding of the line or raises UnicodeDecodeError, and read_stringnl_noescape_pair joins two such lines with a space."
    source := "stringnl_noescape descriptor; twin", status := .proven
    prop := ``NoescapeNoBackslash, thm := some ``noescapeNoBackslash_proven
    notes := "The hypothesis is exactly the refuted case." },
  { id := "pickletools-genops-fuel", pyFile := "Lib/pickletools.py"
    pyFns := ["_genops", "genops"]
    statement := "_genops ends on every byte string, with or without tell: len(data) + 1 rounds suffice and more change nothing. A FLOAT opcode ends the model's run with its Excluded marker."
    source := "invariant: no hang", status := .proven
    prop := ``GenopsFuelEnough, thm := some ``genopsFuelEnough_proven
    notes := "Rests on every reader moving forward and staying inside the data. read_floatnl needs float() of text, so the model stops there where CPython continues: nothing is claimed past a FLOAT opcode until the binary64 model lands." },
  { id := "pickletools-genops-wellformed", pyFile := "Lib/pickletools.py"
    pyFns := ["_genops", "genops"]
    statement := "On every byte string the model of genops accepts, the opcodes start at 0, are contiguous, move forward, stay inside the data, and STOP is the last and only STOP."
    source := "invariant; docstring of genops, Lib/pickletools.py:2328-2351", status := .proven
    prop := ``GenopsWellFormed, thm := some ``genopsWellFormed_proven
    notes := "Streams with a FLOAT opcode are outside: the model stops there with Excluded, see pickletools-genops-fuel." },
  { id := "pickletools-genops-exact", pyFile := "Lib/pickletools.py"
    pyFns := ["_genops", "genops"]
    statement := "One round of _genops at any position of any stream raises 'pickle exhausted before seeing STOP' with no byte left and 'at position %s, opcode %r unknown' on an unknown byte (<unknown> without tell), and otherwise returns the opcode, its reader's argument and tell() before and after it (None without tell). genops returns argument-free opcodes followed by STOP at their positions and stops at the STOP; without tell it returns the same opcodes with no positions, and raises exactly when the stream does."
    source := "docstring of genops, Lib/pickletools.py:2296-2351", status := .proven
    prop := ``GenopsExact, thm := some ``genopsExact_proven },
  { id := "pickletools-dis-no-indexerror", pyFile := "Lib/pickletools.py"
    pyFns := ["dis"]
    statement := "dis reports bad streams with ValueError: it never raises IndexError."
    source := "docstring of dis, Lib/pickletools.py:2448-2459", status := .refuted
    prop := ``DisNoIndexError, thm := some ``disNoIndexError_refuted
    bug := some "pickle-tools-dis-mark-indexerror"
    notes := "b'(\\x85t.': TUPLE1 consumes the mark, then TUPLE walks off the emulated stack. Only malformed streams, which both unpicklers reject. Separately, repr(arg) stops dis on ints past the 4300-digit limit, on valid pickles: a deliberate limit, not recorded as a bug." },
  { id := "pickletools-dis-follows-genops", pyFile := "Lib/pickletools.py"
    pyFns := ["dis", "_genops", "genops"]
    statement := "When dis raises nothing, genops accepts the stream and the last line printed is the maximum protocol over its opcodes."
    source := "docstring of dis, Lib/pickletools.py:2424-2460", status := .proven
    prop := ``DisFollowsGenops, thm := some ``disFollowsGenops_proven
    notes := "The text of each line, the indentation and the annotations are difftested exactly." },
  { id := "pickletools-dis-checks", pyFile := "Lib/pickletools.py"
    pyFns := ["dis", "_genops", "genops"]
    statement := "At any position of any stream and from any emulated state, dis raises genops' exception, 'no MARK exists on stack', 'stack is empty -- can't store into memo', 'can't store markobject in the memo', 'memo key %r has never been stored into', 'tries to pop %d items from stack with only %d items' and 'stack not empty after STOP: %r' exactly when the source's checks fire, and a STOP on a one-item stack prints its line and the highest protocol and raises nothing."
    source := "docstring of dis, Lib/pickletools.py:2448-2459; :2491-2592", status := .proven
    prop := ``DisChecks, thm := some ``disChecks_proven
    notes := "The arguments are assumed to have a repr: floats and characters outside Latin-1 are outside the model, and ints past the 4300-digit limit raise from repr first." },
  { id := "pickletools-optimize-raw-copy", pyFile := "Lib/pickletools.py"
    pyFns := ["optimize", "_genops"]
    statement := "optimize returns a stream without memo or frame opcodes, of protocol below 4, unchanged up to its STOP, at any opcode size."
    source := "docstring of optimize, Lib/pickletools.py:2356-2357", status := .proven
    prop := ``OptimizeRawCopy, thm := some ``optimizeRawCopy_proven
    notes := "Covers only the copying path, by hypothesis. Removing PUTs, renumbering and reframing are stated in pickletools-optimize-exact." },
  { id := "pickletools-optimize-exact", pyFile := "Lib/pickletools.py"
    pyFns := ["optimize", "_genops"]
    statement := "On every stream genops accepts whose memo opcodes store distinct keys and whose GETs read keys stored earlier (as every pickle.dumps output does), optimize returns the PROTO header, then every opcode except FRAME and the PUTs no GET uses, each kept PUT and each GET renumbered to the rank of its key among the kept PUTs and written by pickle._Pickler at the stream's protocol, framed again from protocol 4."
    source := "docstring of optimize, Lib/pickletools.py:2356-2357; invariant", status := .proven
    prop := ``OptimizeExact, thm := some ``optimizeExact_proven
    notes := "Probed on 3.15.2: a Python transcription of the statement agrees with pickletools.optimize on about 6000 real pickles at every protocol, with unused PUTs inserted. A key stored twice, or a GET before its PUT, is outside the hypothesis and difftested; see pickletools-optimize-get-none." },
  { id := "pickletools-optimize-get-none", pyFile := "Lib/pickletools.py"
    pyFns := []
    statement := "On a GET of a key no PUT stored, optimize leaks TypeError from pickler.get(None) at protocol 1 and up, and writes b'gNone\\n' at protocol 0."
    source := "Lib/pickletools.py:2374-2378, :2407-2408; Lib/pickle.py:553-560", status := .proven
    prop := ``OptimizeGetNone, thm := some ``optimizeGetNone_proven
    notes := "Two worked examples of the case OptimizeExact leaves out, so no coverage is claimed. Not recorded as a bug: a malformed stream." },
  { id := "pickle-optimize-sound", pyFile := "Lib/pickletools.py"
    pyFns := ["optimize"]
    statement := "On a stream an unpickler accepts, that unpickler returns an equal object from optimize(stream)."
    source := "docstring of optimize; invariant", status := .open
    prop := ``OptimizeSound
    notes := "Open: pickletools-optimize-exact gives the output exactly; what is missing is a simulation of each unpickler on the input and on that output, relating memo indices through the ranks. Fuzz evidence: 29941 real pickles, recursive ones included, no difference in either unpickler; idempotent; never grew." }
]

end PyLean.Pickle
