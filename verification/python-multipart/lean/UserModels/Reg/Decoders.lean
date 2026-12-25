import Romi.Registry
import UserModels.QP
import UserModels.B64
import UserModels.QSProps

/-!
Registry entries for the decoders and the urlencoded parser. Each property is
written out here so that its own body starts with `∀`.
-/

namespace UserModels

/-! ## Quoted-printable -/

def QPOriginalChunking : Prop :=
  ∀ chunks : List Bytes, QP.run QP.writeOrig [] chunks = QP.a2bQP chunks.flatten

def QPFixedChunking : Prop :=
  ∀ chunks : List Bytes, QP.run QP.writeFixed [] chunks = QP.a2bQP chunks.flatten

theorem qpOriginalChunking_refuted : ¬ QPOriginalChunking := QP.qpOriginalStreams_refuted
theorem qpFixedChunking_proven : QPFixedChunking := QP.qpFixedStreams_proven

/-! ## Base64 -/

def B64OriginalStreaming : Prop :=
  ∀ chunks : List Bytes, B64.run B64.writeOrig {} chunks = B64.a2b true (B64.strip chunks.flatten)

def B64FixedStreaming : Prop :=
  ∀ chunks : List Bytes, B64.run B64.writeFixed {} chunks = B64.a2b true (B64.strip chunks.flatten)

theorem b64OriginalStreaming_refuted : ¬ B64OriginalStreaming := B64.b64OriginalStreams_refuted
theorem b64FixedStreaming_proven : B64FixedStreaming := B64.b64FixedStreams_proven

def B64OriginalChunkInvariant : Prop :=
  ∀ chunks : List Bytes, B64.run B64.writeOrig {} chunks = B64.run B64.writeOrig {} [chunks.flatten]

theorem b64OriginalChunkInvariant_refuted : ¬ B64OriginalChunkInvariant := by
  intro h
  have := h [[81, 81, 61, 61], [81, 81, 61, 61]]
  revert this
  decide

/-! ## `application/x-www-form-urlencoded` -/

def QSOriginalFields : Prop :=
  ∀ (lim : QS.Limits) (chunks : List Bytes),
    QS.formFields false false lim chunks =
      if QS.fits lim 0 (QS.pieces chunks.flatten) then
        some ((QS.pieces chunks.flatten).map QS.fieldOf)
      else none

def QSFixedFields : Prop :=
  ∀ (lim : QS.Limits) (chunks : List Bytes),
    QS.formFields true false lim chunks =
      if QS.fits lim 0 (QS.pieces chunks.flatten) then
        some ((QS.pieces chunks.flatten).map QS.fieldOf)
      else none

def QSOriginalStrict : Prop :=
  ∀ (lim : QS.Limits) (chunks : List Bytes),
    QS.formFields false true lim chunks =
      if QS.strictOK false chunks.flatten && QS.fits lim 0 (QS.pieces chunks.flatten) then
        some ((QS.pieces chunks.flatten).map QS.fieldOf)
      else none

def QSFixedStrict : Prop :=
  ∀ (lim : QS.Limits) (chunks : List Bytes),
    QS.formFields true true lim chunks =
      if QS.strictOK false chunks.flatten && QS.fits lim 0 (QS.pieces chunks.flatten) then
        some ((QS.pieces chunks.flatten).map QS.fieldOf)
      else none

theorem qsOriginalFields_refuted : ¬ QSOriginalFields := QS.qsFieldsOriginal_refuted
theorem qsFixedFields_proven : QSFixedFields := QS.qsFieldsFixed_proven
theorem qsOriginalStrict_refuted : ¬ QSOriginalStrict := QS.qsStrictOriginal_refuted
theorem qsFixedStrict_proven : QSFixedStrict := QS.qsStrictFixed_proven

def QSFixedMaxSize : Prop :=
  ∀ (strict : Bool) (lim : QS.Limits) (max : Option Nat) (chunks : List Bytes),
    (match QS.parse true strict max chunks with
      | none => none
      | some es => (QS.handleAll true lim {} es).map (·.out)) =
      if (!strict || QS.strictOK false (QS.limit max chunks.flatten))
          && QS.fits lim 0 (QS.pieces (QS.limit max chunks.flatten)) then
        some ((QS.pieces (QS.limit max chunks.flatten)).map QS.fieldOf)
      else none

theorem qsFixedMaxSize_proven : QSFixedMaxSize := by
  intro strict lim max chunks
  rw [QS.chunkingIrrelevant_proven true strict max chunks]
  show QS.formFields true strict lim [QS.limit max chunks.flatten] = _
  cases strict
  · have h : QSFixedFields := by exact qsFixedFields_proven
    simpa using h lim [QS.limit max chunks.flatten]
  · have h : QSFixedStrict := by exact qsFixedStrict_proven
    simpa using h lim [QS.limit max chunks.flatten]

/-! ## Entries -/

def decoderEntries : List Romi.Registry.Entry := [
  { id := "pm-qp-chunking-original"
    sourceFile := "python_multipart/decoders.py"
    targetFns := ["QuotedPrintableDecoder.write", "QuotedPrintableDecoder.finalize"]
    statement := "For every split of the input into write() calls, write then finalize sends the underlying object binascii.a2b_qp of the whole input."
    source := "QuotedPrintableDecoder and Base64Decoder docstrings (writes of arbitrary size)"
    status := .refuted
    prop := ``QPOriginalChunking
    thm := some ``qpOriginalChunking_refuted
    bug := some "pm-qp-chunk-dependent" },
  { id := "pm-qp-chunking-fixed"
    sourceFile := "python_multipart/decoders.py"
    targetFns := ["QuotedPrintableDecoder.write", "QuotedPrintableDecoder.finalize"]
    statement := "Patched: for every split of the input into write() calls, write then finalize sends the underlying object binascii.a2b_qp of the whole input."
    source := "QuotedPrintableDecoder and Base64Decoder docstrings (writes of arbitrary size)"
    status := .proven
    prop := ``QPFixedChunking
    thm := some ``qpFixedChunking_proven
    notes := "Output only; when it is written (buffering) is not constrained." },
  { id := "pm-base64-streaming-original"
    sourceFile := "python_multipart/decoders.py"
    targetFns := ["Base64Decoder.write", "Base64Decoder.finalize"]
    statement := "For every split into write() calls, decoding succeeds exactly when the input without SPACE, TAB, CR, LF is strictly valid base64, and the underlying object receives that decoding."
    source := "Base64Decoder docstring (writes of arbitrary size); RFC 2045 section 6.8"
    status := .refuted
    prop := ``B64OriginalStreaming
    thm := some ``b64OriginalStreaming_refuted
    bug := some "pm-base64-line-breaks-and-chunking" },
  { id := "pm-base64-streaming-fixed"
    sourceFile := "python_multipart/decoders.py"
    targetFns := ["Base64Decoder.write", "Base64Decoder.finalize"]
    statement := "Patched: for every split into write() calls, decoding succeeds exactly when the input without SPACE, TAB, CR, LF is strictly valid base64, and the underlying object receives that decoding."
    source := "Base64Decoder docstring (writes of arbitrary size); RFC 2045 section 6.8"
    status := .proven
    prop := ``B64FixedStreaming
    thm := some ``b64FixedStreaming_proven
    notes := "Stricter than RFC 2045, which lets a decoder ignore every non-alphabet byte. Output written before an error is not compared." },
  { id := "pm-base64-chunk-invariant-original"
    sourceFile := "python_multipart/decoders.py"
    targetFns := ["Base64Decoder.write", "Base64Decoder.finalize"]
    statement := "Published decoder: splitting the input into writes does not change the result."
    source := "Base64Decoder docstring: a write of arbitrary size can be performed."
    status := .refuted
    prop := ``B64OriginalChunkInvariant
    thm := some ``b64OriginalChunkInvariant_refuted
    bug := some "pm-base64-line-breaks-and-chunking"
    notes := "Counterexample: QQ== QQ== in one write or two. The patched decoder is covered by pm-base64-streaming-fixed, which pins the value for every chunking." },
  { id := "pm-qs-fields-original"
    sourceFile := "python_multipart/multipart.py"
    targetFns := ["QuerystringParser._internal_write", "QuerystringParser.finalize", "FormParser.__init__", "Field.set_none"]
    statement := "Non-strict urlencoded: for every body, split into writes and field limits, the fields are the non-empty ampersand pieces split at the first equals sign; name= gives an empty value and name gives None; an error exactly when MAX_FIELDS or MAX_FIELD_SIZE is exceeded."
    source := "Field.set_none docstring"
    status := .refuted
    prop := ``QSOriginalFields
    thm := some ``qsOriginalFields_refuted
    bug := some "pm-qs-empty-value-is-none" },
  { id := "pm-qs-fields-fixed"
    sourceFile := "python_multipart/multipart.py"
    targetFns := ["QuerystringParser._internal_write", "QuerystringParser.finalize", "FormParser.__init__", "Field.set_none"]
    statement := "Patched, non-strict urlencoded: for every body, split into writes and field limits, the fields are the non-empty ampersand pieces split at the first equals sign; name= gives an empty value and name gives None; an error exactly when MAX_FIELDS or MAX_FIELD_SIZE is exceeded."
    source := "Field.set_none docstring"
    status := .proven
    prop := ``QSFixedFields
    thm := some ``qsFixedFields_proven },
  { id := "pm-qs-strict-original"
    sourceFile := "python_multipart/multipart.py"
    targetFns := ["QuerystringParser._internal_write", "QuerystringParser.finalize"]
    statement := "Strict urlencoded accepts exactly the bodies with an equals sign in every field and no doubled ampersand (and within the field limits), and yields the same fields as non-strict parsing."
    source := "QuerystringParser docstring, strict_parsing"
    status := .refuted
    prop := ``QSOriginalStrict
    thm := some ``qsOriginalStrict_refuted
    bug := some "pm-qs-strict-accepts-no-equals" },
  { id := "pm-qs-strict-fixed"
    sourceFile := "python_multipart/multipart.py"
    targetFns := ["QuerystringParser._internal_write", "QuerystringParser.finalize"]
    statement := "Patched: strict urlencoded accepts exactly the bodies with an equals sign in every field and no doubled ampersand (and within the field limits), and yields the same fields as non-strict parsing."
    source := "QuerystringParser docstring, strict_parsing"
    status := .proven
    prop := ``QSFixedStrict
    thm := some ``qsFixedStrict_proven },
  { id := "pm-qs-max-size-fixed"
    sourceFile := "python_multipart/multipart.py"
    targetFns := ["QuerystringParser.write", "QuerystringParser._internal_write", "QuerystringParser.finalize"]
    statement := "Patched parser, strict or not, any max_size and any sequence of writes: the fields delivered are those of splitting the first max_size bytes of the body at '&' and '=', under the field limits."
    source := "max_size and strict_parsing docstrings; WHATWG application/x-www-form-urlencoded splitting."
    status := .proven
    prop := ``QSFixedMaxSize
    thm := some ``qsFixedMaxSize_proven
    notes := "Callbacks before an error are not compared. max_size is a natural number or unbounded (the constructor also rejects 0 and accepts floats). Field limits are those of FormParser.__init__." }
]

end UserModels
