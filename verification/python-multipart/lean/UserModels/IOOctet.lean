import UserModels.Basic

/-!
The `application/octet-stream` path: `OctetStreamParser.write`/`finalize`
(`python_multipart/multipart.py:757-794`) driving the `on_start`, `on_data`,
`_on_end` closures of `FormParser.__init__` (`multipart.py:1884-1912`), and
`File.on_end` (`multipart.py:634-637`), which flushes the file object.

The `File` is an abstract sink `F`: `put` is `File.write` and may raise,
`flushOK f = false` means the flush raises `OSError`. The user's `on_file` and
`on_end` may raise. `max_size` is `none` (infinity) or an int here; other values
are modelled in `IOLimit`. `fixed := false` mirrors the original code, `true`
the patch.
-/

namespace UserModels.IOOctet

open UserModels

inductive Err (E : Type) where
  | assertion                 -- `assert file is not None` in `_on_end`
  | osError                   -- bare `OSError` from the flush
  | fileError                 -- `FileError`
  | sink (e : E)              -- `File.write` or a user callback raised
  deriving DecidableEq

/-- The user's callbacks, in the order they are invoked. -/
inductive Call (F : Type) where
  | onFile (f : F)
  | onEnd
  deriving DecidableEq

structure S (F : Type) where
  started : Bool := false       -- `OctetStreamParser._started`
  size : Nat := 0               -- `_current_size`
  file : Option F := none       -- `file`

structure Env (F E : Type) where
  empty : F
  put : F → Bytes → Except E F
  flushOK : F → Bool
  onFile : F → Except E Unit
  onEnd : Except E Unit

/-- The callbacks invoked, and the exception that stopped parsing, if any. -/
abbrev Result (F E : Type) := List (Call F) × Option (Err E)

def dataLen (max : Option Nat) (size len : Nat) : Nat :=
  match max with
  | none => len
  | some m => if size + len > m then m - size else len

variable {F E : Type}

def write (env : Env F E) (max : Option Nat) (s : S F) (d : Bytes) : Except (Err E) (S F) :=
  -- `if not self._started: self.callback("start")` creates the File
  let s := if s.started then s else { s with started := true, file := some env.empty }
  let n := dataLen max s.size d.length
  let s := { s with size := s.size + n }
  -- `callback("data", data, 0, data_len)` does nothing when start == end
  if n = 0 then .ok s
  else
    match s.file with
    | none => .error .assertion
    | some f =>
      match env.put f (d.take n) with
      | .ok f' => .ok { s with file := some f' }
      | .error e => .error (.sink e)

/-- `_on_end` (`:1898-1911`). -/
def finalize (fixed : Bool) (env : Env F E) (s : S F) : Result F E :=
  let file := if fixed && s.file.isNone then some env.empty else s.file
  match file with
  | none => ([], some .assertion)
  | some f =>
    if env.flushOK f = false then ([], some (if fixed then .fileError else .osError))
    else
      match env.onFile f with
      | .error e => ([.onFile f], some (.sink e))
      | .ok () =>
        match env.onEnd with
        | .error e => ([.onFile f, .onEnd], some (.sink e))
        | .ok () => ([.onFile f, .onEnd], none)

/-- `FormParser(...)`, `write` each chunk until one raises, else `finalize`. -/
def run (fixed : Bool) (env : Env F E) (max : Option Nat) : S F → List Bytes → Result F E
  | s, [] => finalize fixed env s
  | s, d :: ds =>
    match write env max s d with
    | .error e => ([], some e)
    | .ok s' => run fixed env max s' ds

/-! ## The specification, which does not mention `dataLen` -/

def nonEmpty (d : Bytes) : List Bytes := if d = [] then [] else [d]

/-- The non-empty slices `File.write` should receive: the chunks, cut off after
`max_size` bytes in all. -/
def pieces : Option Nat → List Bytes → List Bytes
  | _, [] => []
  | none, d :: ds => nonEmpty d ++ pieces none ds
  | some m, d :: ds => nonEmpty (d.take m) ++ pieces (some (m - d.length)) ds

/-- Write every slice to the File, flush it, hand it to `on_file`, call `on_end`. -/
def expected (env : Env F E) (max : Option Nat) (f : F) (chunks : List Bytes) : Result F E :=
  match (pieces max chunks).foldlM env.put f with
  | .error e => ([], some (.sink e))
  | .ok f' =>
    if env.flushOK f' = false then ([], some .fileError)
    else
      match env.onFile f' with
      | .error e => ([.onFile f'], some (.sink e))
      | .ok () =>
        match env.onEnd with
        | .error e => ([.onFile f', .onEnd], some (.sink e))
        | .ok () => ([.onFile f', .onEnd], none)

/-- Every upload, the empty one included, ends with one `on_file` holding what
`File.write` accumulated from the body, then `on_end`; the only failures are the
File's (`FileError` for its flush) and the callbacks'. -/
def OctetOriginal : Prop :=
  ∀ (F E : Type) (env : Env F E) (max : Option Nat) (chunks : List Bytes),
    run false env max {} chunks = expected env max env.empty chunks

def OctetFixed : Prop :=
  ∀ (F E : Type) (env : Env F E) (max : Option Nat) (chunks : List Bytes),
    run true env max {} chunks = expected env max env.empty chunks

/-- The same, for uploads where `write` was called at least once: what is left
is how a failing flush is reported. -/
def FlushOriginal : Prop :=
  ∀ (F E : Type) (env : Env F E) (max : Option Nat) (chunks : List Bytes), chunks ≠ [] →
    run false env max {} chunks = expected env max env.empty chunks

def FlushFixed : Prop :=
  ∀ (F E : Type) (env : Env F E) (max : Option Nat) (chunks : List Bytes), chunks ≠ [] →
    run true env max {} chunks = expected env max env.empty chunks

/-- Room left under `max_size`. -/
def left (max : Option Nat) (size : Nat) : Option Nat := max.map (· - size)

theorem step_cut (max : Option Nat) (size : Nat) (d : Bytes) (ds : List Bytes)
    (h : ∀ m, max = some m → size ≤ m) :
    pieces (left max size) (d :: ds)
        = nonEmpty (d.take (dataLen max size d.length))
          ++ pieces (left max (size + dataLen max size d.length)) ds
    ∧ (dataLen max size d.length = 0 ↔ d.take (dataLen max size d.length) = [])
    ∧ ∀ m, max = some m → size + dataLen max size d.length ≤ m := by
  refine ⟨?_, ?_, ?_⟩
  · cases max with
    | none => simp [left, dataLen, pieces]
    | some m =>
      have := h m rfl
      simp only [left, Option.map_some, pieces, dataLen]
      split
      · rw [show m - (size + (m - size)) = m - size - d.length by omega]
      · rw [List.take_of_length_le (Nat.le_refl _), List.take_of_length_le (by omega),
          show m - (size + d.length) = m - size - d.length by omega]
  · have hn : dataLen max size d.length ≤ d.length := by
      cases max with
      | none => exact Nat.le_refl _
      | some m => simp only [dataLen]; split <;> omega
    constructor
    · intro h0; rw [h0, List.take_zero]
    · intro h0
      have := congrArg List.length h0
      rw [List.length_take, List.length_nil] at this
      omega
  · intro m hm
    have := h m hm
    subst hm
    simp only [dataLen]
    split <;> omega

theorem run_started (fixed : Bool) (env : Env F E) (max : Option Nat) (chunks : List Bytes) :
    ∀ (size : Nat) (f : F), (∀ m, max = some m → size ≤ m) →
      run fixed env max { started := true, size := size, file := some f } chunks
        = if fixed then expected env (left max size) f chunks
          else match (pieces (left max size) chunks).foldlM env.put f with
            | .error e => ([], some (.sink e))
            | .ok f' => finalize false env { started := true, file := some f' } := by
  induction chunks with
  | nil =>
    intro size f _
    cases fixed
    · simp [run, finalize, pieces, pure, Except.pure]
    · simp only [run, finalize, expected, pieces, List.foldlM_nil, pure, Except.pure, Bool.true_and,
        Option.isNone_some, Bool.false_eq_true, if_false, if_true]
  | cons d ds ih =>
    intro size f hs
    obtain ⟨hp, h0, hs'⟩ := step_cut max size d ds hs
    by_cases h : dataLen max size d.length = 0
    · have : nonEmpty (d.take (dataLen max size d.length)) = [] := by
        simp [nonEmpty, h0.1 h]
      simp only [run, write, if_true, h, expected]
      rw [ih _ _ (by simpa [h] using hs'), hp, this]
      simp [h, expected]
    · have : nonEmpty (d.take (dataLen max size d.length)) = [d.take (dataLen max size d.length)] := by
        simp only [nonEmpty, if_neg (fun x => h (h0.2 x))]
      cases hput : env.put f (d.take (dataLen max size d.length)) with
      | error e =>
        cases fixed <;>
          simp [run, write, h, hput, expected, hp, this, bind, Except.bind]
      | ok f' =>
        simp only [run, write, if_true, if_neg h, hput, expected, hp, this, List.singleton_append,
          List.foldlM_cons, bind, Except.bind]
        rw [ih _ _ hs']
        simp only [expected]

theorem octet_cons (fixed : Bool) (env : Env F E) (max : Option Nat) (d : Bytes) (ds : List Bytes) :
    run fixed env max {} (d :: ds)
      = run fixed env max { started := true, size := 0, file := some env.empty } (d :: ds) := rfl

theorem left_zero (max : Option Nat) : left max 0 = max := by cases max <;> rfl

theorem octetFixed_proven : OctetFixed := by
  intro F E env max chunks
  cases chunks with
  | nil =>
    simp only [run, finalize, expected, pieces, List.foldlM_nil, pure, Except.pure, Bool.true_and,
      Option.isNone_none, if_true]
  | cons d ds =>
    rw [octet_cons, run_started true env max _ 0 env.empty (fun _ _ => Nat.zero_le _), left_zero,
      if_pos rfl]

theorem flushFixed_proven : FlushFixed :=
  fun F E env max chunks _ => octetFixed_proven F E env max chunks

def plain (flushOK : Bool) : Env Bytes Unit :=
  { empty := [], put := fun f d => .ok (f ++ d), flushOK := fun _ => flushOK,
    onFile := fun _ => .ok (), onEnd := .ok () }

theorem octetOriginal_refuted : ¬ OctetOriginal := by
  intro h
  have := congrArg Prod.snd (h Bytes Unit (plain true) none [])
  revert this
  decide

theorem flushOriginal_refuted : ¬ FlushOriginal := by
  intro h
  have := congrArg Prod.snd (h Bytes Unit (plain false) none [[1]] (by decide))
  revert this
  decide

end UserModels.IOOctet
