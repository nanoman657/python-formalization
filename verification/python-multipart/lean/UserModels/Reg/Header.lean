import Romi.Registry
import UserModels.HeaderProps

/-! Registry entries for header parsing and `File`'s filename handling. -/

open Romi.Registry

def headerEntries : List Entry :=
  [ { id := "header-round-trip"
      sourceFile := "python_multipart/multipart.py"
      targetFns := ["_parseparam", "parse_options_header"]
      statement := "A content type and any parameters, values written bare or as RFC 9110 quoted-strings (only \\ and \" escaped), with optional spaces and tabs around name, = and value, parse back to the latin-1 lower-cased type and, in order of first appearance, one entry per lower-cased name holding the last value: no value can add, remove or overwrite another one; name* parameters are ignored; the only value changed is a filename of the form ?:\\... or \\\\..., cut after its last backslash (IE6)."
      source := "docstring, RFC 9110 §5.6.4, RFC 7578 §4.2, tests TestParseOptionsHeader"
      status := .proven
      prop := ``UserModels.Header.HeaderRoundTrip
      thm := some ``UserModels.Header.headerRoundTrip_proven
      notes := "Scope: str arguments with characters below U+0100 (bytes input always is). Two deliberate departures from the RFC are outside the statement: a quoted-pair such as \\a other than \\\\ and \\\" is kept verbatim, and a filename that looks like a Windows full path is cut to its last component (IE6 work-around), including one a browser sent literally." },
    { id := "file-name-contained"
      sourceFile := "python_multipart/multipart.py"
      targetFns := ["File.__init__", "File._get_disk_file"]
      statement := "With UPLOAD_KEEP_FILENAME, for every client filename on posix and Windows the name joined to UPLOAD_DIR is the client's base name (without its extension unless extensions are kept), has no separator or drive prefix; on posix only UPLOAD_DIR/<name> is ever opened, never for \"\", \".\" or \"..\"."
      source := "THREAT_MODEL.md: uploaded files stay inside UPLOAD_DIR"
      status := .proven
      prop := ``UserModels.HeaderFile.FilenameContained
      thm := some ``UserModels.HeaderFile.filenameContained_proven
      notes := "Model of posixpath/ntpath from CPython 3.15.2; open() is modelled for posix only, UPLOAD_DIR holds no NUL. Symlinks already in UPLOAD_DIR are trusted; Windows device names, trailing dots and alternate data streams are file-system behaviour and not modelled." },
    { id := "file-name-kept"
      sourceFile := "python_multipart/multipart.py"
      targetFns := ["File.__init__", "File._get_disk_file"]
      statement := "A client filename without separators (on Windows also without a drive) is the saved name, minus exactly its extension unless extensions are kept; on posix leading directories are stripped. With the fixed code opening it raises FileError exactly when the name holds a NUL, is \"\", \".\" or \"..\", exceeds 255 bytes or the file system refuses it, and otherwise opens UPLOAD_DIR/<name>."
      source := "File docstring, UPLOAD_KEEP_FILENAME and UPLOAD_KEEP_EXTENSIONS"
      status := .proven
      prop := ``UserModels.HeaderFile.FilenameKept
      thm := some ``UserModels.HeaderFile.filenameKept_proven
      notes := "Open outcomes are for posix with Linux NAME_MAX 255 and a path within PATH_MAX. Mirror of the code with fixes.patch applied (the original raises ValueError for a NUL, see file-kept-name-error)." },
    { id := "file-spill-keeps-content-original"
      sourceFile := "python_multipart/multipart.py"
      targetFns := ["File.on_data", "File.flush_to_disk"]
      statement := "Over any writes and flushes, with disk openings failing and the caller carrying on, the File holds exactly the bytes given, positioned at the end; a call raises exactly when a needed opening failed; it is on disk exactly when one succeeded."
      source := "File docstring, MAX_MEMORY_FILE_SIZE"
      status := .refuted
      prop := ``UserModels.HeaderFile.SpillKeepsContentOrig
      thm := some ``UserModels.HeaderFile.spillKeepsContentOrig_refuted
      bug := some "multipart-file-spill-open-failure" },
    { id := "file-spill-keeps-content-fixed"
      sourceFile := "python_multipart/multipart.py"
      targetFns := ["File.on_data", "File.flush_to_disk"]
      statement := "Over any writes and flushes, with disk openings failing and the caller carrying on, the File holds exactly the bytes given, positioned at the end; a call raises exactly when a needed opening failed; it is on disk exactly when one succeeded."
      source := "File docstring, MAX_MEMORY_FILE_SIZE"
      status := .proven
      prop := ``UserModels.HeaderFile.SpillKeepsContent
      thm := some ``UserModels.HeaderFile.spillKeepsContent_proven
      notes := "Mirror of the code with fixes.patch applied. MAX_MEMORY_FILE_SIZE is None or a non-negative int; an opened file object does not fail or write short." } ]
