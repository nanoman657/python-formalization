import UserModels.Basic

/-!
`File`'s filename handling and spill to disk (`python_multipart/multipart.py`,
`File.__init__` :419-457, `flush_to_disk` :505-537, `_get_disk_file` :539-596,
`on_data` :605-632), with CPython 3.15.2's `os.path` (`Lib/posixpath.py`,
`Lib/ntpath.py`, `Lib/genericpath.py`). `nt := true` is Windows.

`open` is modelled for posix only (`osOpen`): a NUL byte raises `ValueError`;
a last component that is `""`, `"."`, `".."` or longer than 255 bytes (Linux
`NAME_MAX`) raises `OSError`, as does anything else the file system refuses,
given by the arbitrary predicate `busy`. `fixed` selects the code with
fixes.patch applied. Writing to an open file object does not fail or write short.
-/

namespace UserModels.HeaderFile

open UserModels

def SLASH : UInt8 := 47
def BSL : UInt8 := 92
def DOT : UInt8 := 46

def isSep (nt : Bool) (c : UInt8) : Bool := c == SLASH || (nt && c == BSL)

/-- The part of `p` after its last separator (`posixpath.py:167-171`, `ntpath.py:224-238`). -/
def afterLastSep (nt : Bool) (p : Bytes) : Bytes := (p.reverse.takeWhile (fun c => !isSep nt c)).reverse

def findFrom (p : Bytes) (i : Nat) : Option Nat := ((p.drop i).findIdx? (· == BSL)).map (· + i)

/-- `p.upper()` on ASCII letters. -/
def upperB (c : UInt8) : UInt8 := if 97 ≤ c && c ≤ 122 then c - 32 else c

def uncPrefix : Bytes := [BSL, BSL, 63, BSL, 85, 78, 67, BSL]

/-- The third component of `ntpath.splitroot` (`ntpath.py:174-222`). -/
def ntTail (p : Bytes) : Bytes :=
  let normp := p.map (fun c => if c == SLASH then BSL else c)
  if normp.take 1 = [BSL] then
    if (normp.drop 1).take 1 = [BSL] then
      let start := if (normp.take 8).map upperB = uncPrefix then 8 else 2
      match findFrom normp start with
      | none => []
      | some index =>
        match findFrom normp (index + 1) with
        | none => []
        | some index2 => p.drop (index2 + 1)
    else p.drop 1
  else if (normp.drop 1).take 1 = [COLON] then
    if (normp.drop 2).take 1 = [BSL] then p.drop 3 else p.drop 2
  else p

/-- `os.path.basename`. -/
def basename (nt : Bool) (p : Bytes) : Bytes :=
  if nt then afterLastSep true (ntTail p) else afterLastSep false p

/-- The drive-prefix loop (`multipart.py:449-454`); on posix `splitdrive` never
returns a drive, so it does not run. -/
def stripDrives : Bytes → Bytes
  | a :: b :: rest => if b == COLON then stripDrives rest else a :: b :: rest
  | s => s

/-- `splitext` of a name without separators (`genericpath.py:167-189`): split
before the last dot, unless only dots precede it. -/
def splitext (p : Bytes) : Bytes × Bytes :=
  match p.reverse.findIdx? (· == DOT) with
  | none => (p, [])
  | some k =>
    let d := p.length - 1 - k
    if (p.take d).any (· != DOT) then (p.take d, p.drop d) else (p, [])

/-- `basename` after the drive fix-up (`multipart.py:444-454`). -/
def clientBase (nt : Bool) (name : Bytes) : Bytes :=
  let b := basename nt name
  if nt then stripDrives b else b

/-- The name `_get_disk_file` opens under `UPLOAD_DIR` when
`UPLOAD_KEEP_FILENAME` is set (`multipart.py:553-554`). -/
def saveName (nt keepExt : Bool) (name : Bytes) : Bytes :=
  let p := splitext (clientBase nt name)
  if keepExt then p.1 ++ p.2 else p.1

def isDirName (n : Bytes) : Bool := n == [] || n == [DOT] || n == [DOT, DOT]

/-- `posixpath.join(a, b)`. -/
def joinPosix (a b : Bytes) : Bytes :=
  if b.head? = some SLASH then b
  else if a = [] ∨ a.getLast? = some SLASH then a ++ b
  else a ++ SLASH :: b

/-- What `_get_disk_file` does with `UPLOAD_KEEP_FILENAME`. -/
inductive Opened where
  | ok (path : Bytes)
  | fileError
  | valueError
deriving DecidableEq, Repr

/-- `open(path, "w+b")` inside the `try` (`multipart.py:557-564`). The original
`except OSError` lets the `ValueError` of a NUL byte through. -/
def openKept (fixed : Bool) (busy : Bytes → Bool) (keepExt : Bool) (dir name : Bytes) : Opened :=
  let path := joinPosix dir (saveName false keepExt name)
  if path.contains 0 then (if fixed then .fileError else .valueError)
  else
    let last := afterLastSep false path
    if isDirName last || decide (255 < last.length) || busy path then .fileError else .ok path

/-! ## Writing, and the spill from memory to disk -/

structure Obj where
  content : Bytes := []
  pos : Nat := 0

/-- `write` on a `BytesIO` or a binary file: writing past the end fills the gap
with zeros; writing nothing changes nothing. -/
def Obj.write (f : Obj) (data : Bytes) : Obj :=
  if data = [] then f
  else
    { content := f.content.take f.pos ++ List.replicate (f.pos - f.content.length) 0 ++ data
        ++ f.content.drop (f.pos + data.length),
      pos := f.pos + data.length }

structure FileSt where
  obj : Obj := {}
  inMemory : Bool := true
  written : Nat := 0                      -- _bytes_written

/-- `flush_to_disk` (`multipart.py:505-537`); `openOk` says whether
`_get_disk_file` returns or raises `FileError`. The result is `false` when it
raises. The original rewinds the buffer before opening; the fix opens first and
writes `getvalue()`, never moving the buffer's position. -/
def flush (fixed openOk : Bool) (f : FileSt) : FileSt × Bool :=
  if !f.inMemory then (f, true)                                    -- "not in memory" guard
  else if fixed then
    if !openOk then (f, false)
    else
      let new : Obj := ({} : Obj).write f.obj.content
      ({ f with obj := { new with pos := f.written }, inMemory := false }, true)
  else
    let src : Obj := { f.obj with pos := 0 }                       -- seek(0)
    if !openOk then ({ f with obj := src }, false)
    else
      let new : Obj := ({} : Obj).write (src.content.drop src.pos) -- copyfileobj
      ({ f with obj := { new with pos := f.written }, inMemory := false }, true)

/-- `on_data` (`multipart.py:605-632`); `max` is `MAX_MEMORY_FILE_SIZE`. -/
def onData (fixed openOk : Bool) (max : Option Nat) (f : FileSt) (data : Bytes) : FileSt × Bool :=
  let f := { f with obj := f.obj.write data, written := f.written + data.length }
  if f.inMemory && max.any (fun m => decide (f.written > m)) then flush fixed openOk f else (f, true)

/-- One call on a `File`: `write`/`on_data`, or an explicit `flush_to_disk`.
`ok` is what opening a disk file would do during this call. -/
structure Op where
  isFlush : Bool
  data : Bytes
  ok : Bool

def step (fixed : Bool) (max : Option Nat) (f : FileSt) (op : Op) : FileSt × Bool :=
  if op.isFlush then flush fixed op.ok f else onData fixed op.ok max f op.data

/-- A caller that goes on after a `FileError`: the final state and, for every
call, whether it raised. -/
def run (fixed : Bool) (max : Option Nat) : FileSt → List Op → FileSt × List Bool
  | f, [] => (f, [])
  | f, op :: ops =>
    let r := step fixed max f op
    let rest := run fixed max r.1 ops
    (rest.1, (!r.2) :: rest.2)

end UserModels.HeaderFile
