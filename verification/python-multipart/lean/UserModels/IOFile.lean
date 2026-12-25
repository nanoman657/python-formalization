import UserModels.Basic

/-!
`File.__init__`'s name split and `File._get_disk_file`
(`python_multipart/multipart.py:443-457`, `539-596`) on POSIX with a UTF-8
filesystem encoding.

The operating system is an input: `openOK path` and `tmpOK suffix` say whether
the system call succeeds (`false` = `OSError`). Before any system call CPython
rejects an embedded NUL with `ValueError`. `os.path.splitdrive` returns an empty
drive on POSIX, so the drive-stripping loop (`:449-454`) does not run; Windows
is out of scope. `fixed := false` mirrors the original code, `true` the patch.
-/

namespace UserModels.IOFile

open UserModels

def SLASH : UInt8 := 47
def DOT : UInt8 := 46

/-- `posixpath.basename`: what follows the last "/". -/
def basename (p : Bytes) : Bytes := (p.reverse.takeWhile (· != SLASH)).reverse

/-- `genericpath._splitext` for a name without "/": split at the last ".",
unless only dots precede it. -/
def splitext (p : Bytes) : Bytes × Bytes :=
  let after := p.reverse.takeWhile (· != DOT)
  if after.length = p.length then (p, [])                 -- no "."
  else
    let dot := p.length - after.length - 1
    if (p.take dot).all (· == DOT) then (p, []) else (p.take dot, p.drop dot)

/-- `(_file_base, _ext)` (`:443-457`). -/
def names : Option Bytes → Option Bytes × Bytes
  | none => (none, [])
  | some n =>
    let p := splitext (basename n)
    (some p.1, p.2)

def isCont (c : UInt8) : Bool := 0x80 ≤ c && c ≤ 0xBF

/-- Whether `bytes.decode("utf-8")` succeeds. -/
def validUtf8 : Bytes → Bool
  | [] => true
  | a :: r =>
    if a < 0x80 then validUtf8 r
    else if 0xC2 ≤ a ∧ a ≤ 0xDF then
      match r with
      | b :: r => isCont b && validUtf8 r
      | _ => false
    else if 0xE0 ≤ a ∧ a ≤ 0xEF then
      match r with
      | b :: c :: r =>
        (if a = 0xE0 then 0xA0 ≤ b && b ≤ 0xBF else if a = 0xED then 0x80 ≤ b && b ≤ 0x9F else isCont b)
          && isCont c && validUtf8 r
      | _ => false
    else if 0xF0 ≤ a ∧ a ≤ 0xF4 then
      match r with
      | b :: c :: d :: r =>
        (if a = 0xF0 then 0x90 ≤ b && b ≤ 0xBF else if a = 0xF4 then 0x80 ≤ b && b ≤ 0x8F else isCont b)
          && isCont c && isCont d && validUtf8 r
      | _ => false
    else false

inductive Exc where
  | fileError           -- `FileError`, a `FormParserError`
  | valueError          -- bare `ValueError: embedded null byte`
  | unicodeDecodeError
  deriving DecidableEq, Repr

/-- The system call `_get_disk_file` ends up making. -/
inductive Req where
  | path (p actual : Bytes)          -- `open(p, "w+b")`; `actual_file_name` is the name alone
  | temp (dir suffix : Option Bytes) -- `NamedTemporaryFile(dir=…, suffix=…)`
  deriving DecidableEq, Repr

structure Cfg where
  dir : Option Bytes := none         -- `UPLOAD_DIR`
  keepName : Bool := false
  keepExt : Bool := false

/-- `os.path.join(dir, fname)` for a `fname` that does not start with "/". -/
def join (dir fname : Bytes) : Bytes :=
  if dir = [] ∨ dir.getLast? = some SLASH then dir ++ fname else dir ++ SLASH :: fname

def nul (b : Bytes) : Bool := b.contains 0

def nulErr (fixed : Bool) : Exc := if fixed then .fileError else .valueError

/-- The temporary-file branch (`:565-593`). -/
def tempFile (fixed : Bool) (cfg : Cfg) (ext : Bytes) (tmpOK : Option Bytes → Bool) :
    Except Exc Req :=
  -- original: `self._ext.decode(utf-8)`; patched: `os.fsdecode`, which cannot fail
  if fixed = false ∧ cfg.keepExt = true ∧ validUtf8 ext = false then .error .unicodeDecodeError
  -- original: `file_dir.decode(utf-8)` for a `bytes` directory; patched: `os.fsdecode`
  else if fixed = false ∧ cfg.dir.any (fun d => !validUtf8 d) = true then .error .unicodeDecodeError
  else
    let suffix := if cfg.keepExt then some ext else none
    if (suffix.any nul || cfg.dir.any nul) = true then .error (nulErr fixed)
    else if tmpOK suffix then .ok (.temp cfg.dir suffix) else .error .fileError

def getDiskFile (fixed : Bool) (cfg : Cfg) (name : Option Bytes) (openOK : Bytes → Bool)
    (tmpOK : Option Bytes → Bool) : Except Exc Req :=
  let (base, ext) := names name
  match cfg.dir, cfg.keepName, base with
  | some dir, true, some base =>                                  -- `:550-564`
    let p := join dir (if cfg.keepExt then base ++ ext else base)
    if nul p then .error (nulErr fixed)
    else if openOK p then .ok (.path p (if cfg.keepExt then base ++ ext else base)) else .error .fileError
  | _, _, _ => tempFile fixed cfg ext tmpOK

/-! ## Properties: exactly which call is made, and every failure is a `FileError`

The specifications give the saved name without `splitext` where the extension is
kept, and do not mention `tempFile` or `nulErr`. -/

/-- With the name kept: open `UPLOAD_DIR/name`, or raise `FileError` if the path
has a NUL or the open fails. -/
def keptSpec (dir name : Bytes) (keepExt : Bool) (openOK : Bytes → Bool) : Except Exc Req :=
  let fname := if keepExt then basename name else (splitext (basename name)).1
  let p := join dir fname
  if nul p = true ∨ openOK p = false then .error .fileError else .ok (.path p fname)

def KeptNameOriginal : Prop :=
  ∀ (dir name : Bytes) (keepExt : Bool) (openOK : Bytes → Bool) (tmpOK : Option Bytes → Bool),
    getDiskFile false { dir := some dir, keepName := true, keepExt := keepExt } (some name) openOK tmpOK
      = keptSpec dir name keepExt openOK

def KeptNameFixed : Prop :=
  ∀ (dir name : Bytes) (keepExt : Bool) (openOK : Bytes → Bool) (tmpOK : Option Bytes → Bool),
    getDiskFile true { dir := some dir, keepName := true, keepExt := keepExt } (some name) openOK tmpOK
      = keptSpec dir name keepExt openOK

/-- The part after the last "/". -/
def specBase (n : Bytes) : Bytes := n.foldl (fun acc c => if c = 47 then [] else acc ++ [c]) []

/-- From the last "." on, ignoring the dots the name begins with. -/
def specExt (b : Bytes) : Bytes :=
  let r := b.dropWhile (· == 46)
  if 46 ∈ r then 46 :: (r.reverse.takeWhile (· != 46)).reverse else []

/-- The client's extension; `none` is a part without a file name. -/
def clientExt : Option Bytes → Bytes
  | none => []
  | some n => specExt (specBase n)

/-- Otherwise: a temporary file with the client's extension (if kept) in
`UPLOAD_DIR`, or `FileError` if either has a NUL or the creation fails. -/
def tempSpec (dir name : Option Bytes) (keepExt : Bool) (tmpOK : Option Bytes → Bool) :
    Except Exc Req :=
  let suffix := if keepExt then some (clientExt name) else none
  if suffix.any nul = true ∨ dir.any nul = true ∨ tmpOK suffix = false then .error .fileError
  else .ok (.temp dir suffix)

def TempFileOriginal : Prop :=
  ∀ (cfg : Cfg) (name : Option Bytes) (openOK : Bytes → Bool) (tmpOK : Option Bytes → Bool),
    (cfg.dir = none ∨ cfg.keepName = false ∨ name = none) →
    getDiskFile false cfg name openOK tmpOK = tempSpec cfg.dir name cfg.keepExt tmpOK

def TempFileFixed : Prop :=
  ∀ (cfg : Cfg) (name : Option Bytes) (openOK : Bytes → Bool) (tmpOK : Option Bytes → Bool),
    (cfg.dir = none ∨ cfg.keepName = false ∨ name = none) →
    getDiskFile true cfg name openOK tmpOK = tempSpec cfg.dir name cfg.keepExt tmpOK

/-- The same without the client's extension, leaving only the directory. -/
def UploadDirOriginal : Prop :=
  ∀ (dir name : Option Bytes) (openOK : Bytes → Bool) (tmpOK : Option Bytes → Bool),
    getDiskFile false { dir := dir } name openOK tmpOK = tempSpec dir name false tmpOK

def UploadDirFixed : Prop :=
  ∀ (dir name : Option Bytes) (openOK : Bytes → Bool) (tmpOK : Option Bytes → Bool),
    getDiskFile true { dir := dir } name openOK tmpOK = tempSpec dir name false tmpOK

theorem splitext_append (p : Bytes) : (splitext p).1 ++ (splitext p).2 = p := by
  unfold splitext
  simp only
  split
  · simp
  · split
    · simp
    · exact List.take_append_drop _ _

theorem basename_spec (n : Bytes) : basename n = specBase n := by
  suffices h : ∀ r : Bytes, basename r.reverse = specBase r.reverse by
    simpa using h n.reverse
  intro r
  induction r with
  | nil => rfl
  | cons c r ih =>
    have e : specBase (r.reverse ++ [c]) = if c = 47 then [] else specBase r.reverse ++ [c] := by
      simp [specBase, List.foldl_append]
    rw [List.reverse_cons, e, ← ih]
    unfold basename
    rw [List.reverse_append, List.reverse_reverse]
    by_cases h : c = 47 <;> simp [h, SLASH]

theorem lastDot (r : Bytes) (h : DOT ∈ r) :
    ∃ a e : Bytes, r = a ++ DOT :: e ∧ DOT ∉ e ∧ (r.reverse.takeWhile (· != DOT)).reverse = e := by
  have hsplit := List.takeWhile_append_dropWhile (p := (· != DOT)) (l := r.reverse)
  have he : ∀ x ∈ r.reverse.takeWhile (· != DOT), x ≠ DOT := by
    have : ∀ l : Bytes, ∀ x ∈ l.takeWhile (· != DOT), x ≠ DOT := by
      intro l
      induction l with
      | nil => simp
      | cons y l ih =>
        intro x hx
        rw [List.takeWhile_cons] at hx
        split at hx
        next hy =>
          rcases List.mem_cons.1 hx with e | e
          · rw [e]; simpa using hy
          · exact ih x e
        next => simp at hx
    exact this _
  cases hd : r.reverse.dropWhile (· != DOT) with
  | nil =>
    rw [hd, List.append_nil] at hsplit
    exact absurd rfl (he DOT (by rw [hsplit]; simpa using h))
  | cons y t =>
    have hy : y = DOT := by
      have := List.head?_dropWhile_not (· != DOT) r.reverse
      rw [hd] at this
      simpa using this
    subst hy
    rw [hd] at hsplit
    refine ⟨t.reverse, (r.reverse.takeWhile (· != DOT)).reverse, ?_, ?_, rfl⟩
    · have := congrArg List.reverse hsplit
      simpa using this.symm
    · intro hm
      exact he DOT (by simpa using hm) rfl

theorem takeWhile_noDot (l : Bytes) (h : DOT ∉ l) : l.takeWhile (· != DOT) = l := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    simp only [List.mem_cons, not_or] at h
    have : (x != DOT) = true := by simpa using fun e => h.1 e.symm
    rw [List.takeWhile_cons, if_pos this, ih h.2]

/-- `splitext` at a known last dot. -/
theorem splitext_at (a e : Bytes) (he : DOT ∉ e) :
    splitext (a ++ DOT :: e) = if a.all (· == DOT) then (a ++ DOT :: e, []) else (a, DOT :: e) := by
  have hafter : (a ++ DOT :: e).reverse.takeWhile (· != DOT) = e.reverse := by
    have hr : (a ++ DOT :: e).reverse = e.reverse ++ DOT :: a.reverse := by simp
    have h1 : ∀ x ∈ e.reverse, (x != DOT) = true := by
      intro x hx
      simp only [bne_iff_ne, ne_eq]
      exact fun c => he (c ▸ List.mem_reverse.1 hx)
    rw [hr, List.takeWhile_append_of_pos h1]
    simp
  unfold splitext
  simp only [hafter, List.length_reverse]
  have hl : (a ++ DOT :: e).length = a.length + e.length + 1 := by simp; omega
  rw [if_neg (by omega), show (a ++ DOT :: e).length - e.length - 1 = a.length by omega]
  simp

theorem splitext_ext (b : Bytes) : (splitext b).2 = specExt b := by
  have hb : b.takeWhile (· == DOT) ++ b.dropWhile (· == DOT) = b := List.takeWhile_append_dropWhile
  have hlead : (b.takeWhile (· == DOT)).all (· == DOT) = true := List.all_takeWhile
  have hhead := List.head?_dropWhile_not (· == DOT) b
  have hs : specExt b = if DOT ∈ b.dropWhile (· == DOT) then
      DOT :: ((b.dropWhile (· == DOT)).reverse.takeWhile (· != DOT)).reverse else [] := rfl
  rw [hs]
  generalize b.takeWhile (· == DOT) = lead at hb hlead
  generalize b.dropWhile (· == DOT) = r at hb hhead ⊢
  subst hb
  by_cases h : DOT ∈ r
  · obtain ⟨a, e, hr, he, hrev⟩ := lastDot r h
    have ha : (lead ++ a).all (· == DOT) = false := by
      cases a with
      | nil => rw [hr] at hhead; simp at hhead
      | cons x a =>
        rw [hr] at hhead
        have : (x == DOT) = false := by simpa using hhead
        simp [this]
    rw [if_pos h, hrev]
    conv => lhs; rw [hr, ← List.append_assoc, splitext_at _ _ he, ha]
    simp
  · rw [if_neg h]
    by_cases hd : DOT ∈ lead
    · obtain ⟨a, e, hr, he, -⟩ := lastDot lead hd
      have ha : a.all (· == DOT) = true := by
        rw [hr, List.all_append, Bool.and_eq_true] at hlead
        exact hlead.1
      have e' : e = [] := by
        rw [hr, List.all_append, Bool.and_eq_true, List.all_cons, Bool.and_eq_true] at hlead
        cases e with
        | nil => rfl
        | cons x t =>
          have := hlead.2.2
          simp at this
          exact absurd this.1 (fun c => he (by simp [c]))
      subst e'
      have er : DOT ∉ r := h
      rw [hr, show a ++ [DOT] ++ r = a ++ DOT :: r by simp, splitext_at a r er, ha]
      rfl
    · have : DOT ∉ lead ++ r := by simp [hd, h]
      unfold splitext
      have ht : (lead ++ r).reverse.takeWhile (· != DOT) = (lead ++ r).reverse :=
        takeWhile_noDot _ (fun c => this (List.mem_reverse.1 c))
      simp only [ht, List.length_reverse, if_true]

theorem names_ext (name : Option Bytes) : (names name).2 = clientExt name := by
  cases name with
  | none => rfl
  | some n => simp only [names, clientExt, splitext_ext, basename_spec]

theorem keptNameFixed_proven : KeptNameFixed := by
  intro dir name keepExt openOK tmpOK
  have e : (if keepExt then (splitext (basename name)).1 ++ (splitext (basename name)).2
      else (splitext (basename name)).1)
      = if keepExt then basename name else (splitext (basename name)).1 := by
    rw [splitext_append]
  simp only [getDiskFile, names, keptSpec, nulErr, if_true, e]
  generalize join dir (if keepExt then basename name else (splitext (basename name)).1) = p
  cases nul p <;> cases openOK p <;> rfl

theorem tempFileFixed_proven : TempFileFixed := by
  intro cfg name openOK tmpOK h
  have : getDiskFile true cfg name openOK tmpOK = tempFile true cfg (names name).2 tmpOK := by
    unfold getDiskFile
    rcases cfg with ⟨dir, keepName, keepExt⟩
    cases dir <;> cases keepName <;> cases name <;> simp_all [names]
  rw [this]
  simp only [tempFile, tempSpec, nulErr, Bool.true_eq_false, false_and, if_false, if_true, names_ext]
  generalize (if cfg.keepExt = true then some (clientExt name) else none) = suffix
  cases suffix.any nul <;> cases cfg.dir.any nul <;> cases tmpOK suffix <;> rfl

theorem uploadDirFixed_proven : UploadDirFixed :=
  fun dir name openOK tmpOK => tempFileFixed_proven { dir := dir } name openOK tmpOK (Or.inr (Or.inl rfl))

/-- A NUL byte in the file name, with the name kept. -/
theorem keptNameOriginal_refuted : ¬ KeptNameOriginal := by
  intro h
  have := h [100] [97, 0, 98] false (fun _ => true) (fun _ => true)
  have e : getDiskFile false { dir := some [100], keepName := true } (some [97, 0, 98]) (fun _ => true)
      (fun _ => true) = .error .valueError := by rfl
  have e' : keptSpec [100] [97, 0, 98] false (fun _ => true) = .error .fileError := by rfl
  rw [e, e'] at this
  exact absurd (Except.error.inj this) (by decide)

/-- A non-UTF-8 extension, with extensions kept. -/
theorem tempFileOriginal_refuted : ¬ TempFileOriginal := by
  intro h
  have := h { keepExt := true } (some [97, 46, 255]) (fun _ => true) (fun _ => true) (Or.inl rfl)
  have e : getDiskFile false { keepExt := true } (some [97, 46, 255]) (fun _ => true) (fun _ => true)
      = .error .unicodeDecodeError := by rfl
  have e' : tempSpec none (some [97, 46, 255]) true (fun _ => true) = .ok (.temp none (some [46, 255])) := by rfl
  rw [e, e'] at this
  cases this

/-- A `bytes` `UPLOAD_DIR` that is not UTF-8. -/
theorem uploadDirOriginal_refuted : ¬ UploadDirOriginal := by
  intro h
  have := h (some [255]) none (fun _ => true) (fun _ => true)
  have e : getDiskFile false { dir := some [255] } none (fun _ => true) (fun _ => true)
      = .error .unicodeDecodeError := by rfl
  have e' : tempSpec (some [255]) none false (fun _ => true) = .ok (.temp (some [255]) none) := by rfl
  rw [e, e'] at this
  cases this

end UserModels.IOFile
