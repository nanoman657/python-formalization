import UserModels.Basic

/-!
`parse_form`'s read loop (`python_multipart/multipart.py:2209-2236`).

The stream is modelled by the body still to come and a schedule: the next
`read(n)` either raises (`none`) or, for `some k`, returns the next
`min n (k+1)` bytes, so a read may be short but is empty only at the end of the
stream or for `n = 0`. When the schedule runs out, reads are full. The parser is
abstract: any state `S` with a fallible `write` and `finalize`.
-/

namespace UserModels.IOForm

open UserModels

inductive Err (E : Type) where
  | read                      -- `input_stream.read` raised
  | parser (e : E)
  deriving DecidableEq

variable {S E : Type}

/-- `int(min(content_length - bytes_read, chunk_size))`. -/
def maxReadable (cl : Option Nat) (read chunk : Nat) : Nat :=
  match cl with
  | none => chunk
  | some c => min (c - read) chunk

def got (sched : List (Option Nat)) (n : Nat) (body : Bytes) : Option Bytes :=
  match sched with
  | [] => some (body.take n)
  | none :: _ => none
  | some k :: _ => some (body.take (min n (k + 1)))

/-- The `while True` loop and `parser.finalize()`. `none` = out of fuel. -/
def loop (fixed : Bool) (write : S → Bytes → Except E S) (fin : S → Except E S) (chunk : Nat)
    (cl : Option Nat) : Nat → List (Option Nat) → Bytes → Nat → S → Option (Except (Err E) S)
  | 0, _, _, _, _ => none
  | fuel + 1, sched, body, read, s =>
    let n := maxReadable cl read chunk
    match got sched n body with
    | none => some (.error .read)
    | some buff =>
      match write s buff with
      | .error e => some (.error (.parser e))
      | .ok s' =>
        let read' := read + buff.length
        let done : Bool :=
          if fixed then buff.isEmpty || cl == some read'
          else buff.length != n || cl == some read'
        if done then some ((fin s').mapError .parser)
        else loop fixed write fin chunk cl fuel sched.tail (body.drop buff.length) read' s'

def parseForm (fixed : Bool) (write : S → Bytes → Except E S) (fin : S → Except E S) (chunk : Nat)
    (cl : Option Nat) (sched : List (Option Nat)) (body : Bytes) (s : S) : Option (Except (Err E) S) :=
  loop fixed write fin chunk cl (body.length + 1) sched body 0 s

/-- What should reach the parser: the body, up to `Content-Length`. -/
def wanted (cl : Option Nat) (read : Nat) (body : Bytes) : Bytes :=
  match cl with
  | none => body
  | some c => body.take (c - read)

def feed (write : S → Bytes → Except E S) (fin : S → Except E S) (s : S) (chunks : List Bytes) :
    Except (Err E) S :=
  ((chunks.foldlM write s).bind fin).mapError .parser

/-- Unless a read raises, parsing is feeding the parser some chunking of exactly
the body (up to `Content-Length`) and finalizing it. -/
def WholeBodyOriginal : Prop :=
  ∀ (S E : Type) (write : S → Bytes → Except E S) (fin : S → Except E S) (chunk : Nat)
    (cl : Option Nat) (sched : List (Option Nat)) (body : Bytes) (s : S), 1 ≤ chunk →
    (none ∈ sched ∧ parseForm false write fin chunk cl sched body s = some (.error .read))
    ∨ ∃ chunks : List Bytes, chunks.flatten = wanted cl 0 body
        ∧ parseForm false write fin chunk cl sched body s = some (feed write fin s chunks)

def WholeBodyFixed : Prop :=
  ∀ (S E : Type) (write : S → Bytes → Except E S) (fin : S → Except E S) (chunk : Nat)
    (cl : Option Nat) (sched : List (Option Nat)) (body : Bytes) (s : S), 1 ≤ chunk →
    (none ∈ sched ∧ parseForm true write fin chunk cl sched body s = some (.error .read))
    ∨ ∃ chunks : List Bytes, chunks.flatten = wanted cl 0 body
        ∧ parseForm true write fin chunk cl sched body s = some (feed write fin s chunks)

theorem got_spec (sched : List (Option Nat)) (n : Nat) (body buff : Bytes)
    (h : got sched n body = some buff) :
    ∃ m, buff = body.take m ∧ m ≤ n ∧ (n ≠ 0 → body ≠ [] → buff ≠ []) := by
  match sched, h with
  | [], h =>
    refine ⟨n, (Option.some.inj h).symm, Nat.le_refl _, fun hn hb => ?_⟩
    rw [← Option.some.inj h]; simp [hn, hb]
  | some k :: _, h =>
    refine ⟨min n (k + 1), (Option.some.inj h).symm, Nat.min_le_left _ _, fun hn hb => ?_⟩
    rw [← Option.some.inj h]
    simp only [ne_eq, List.take_eq_nil_iff, not_or]
    exact ⟨by omega, hb⟩

theorem loop_spec (write : S → Bytes → Except E S) (fin : S → Except E S) (chunk : Nat)
    (hc : 1 ≤ chunk) (cl : Option Nat) :
    ∀ (fuel : Nat) (sched : List (Option Nat)) (body : Bytes) (read : Nat) (s : S),
      body.length < fuel → (∀ c, cl = some c → read ≤ c) →
      (none ∈ sched ∧ loop true write fin chunk cl fuel sched body read s = some (.error .read))
      ∨ ∃ chunks : List Bytes, chunks.flatten = wanted cl read body
          ∧ loop true write fin chunk cl fuel sched body read s = some (feed write fin s chunks) := by
  intro fuel
  induction fuel with
  | zero => intro _ _ _ _ h; omega
  | succ fuel ih =>
    intro sched body read s hf hr
    cases hg : got sched (maxReadable cl read chunk) body with
    | none =>
      left
      refine ⟨?_, by simp [loop, hg]⟩
      match sched, hg with
      | none :: _, _ => simp
    | some buff =>
      obtain ⟨m, hm, hmn, hne⟩ := got_spec _ _ _ _ hg
      have hbl : buff.length ≤ maxReadable cl read chunk := by
        rw [hm, List.length_take]; omega
      have hbb : buff.length ≤ body.length := by rw [hm, List.length_take]; omega
      have htake : buff = body.take buff.length := by
        have := List.prefix_iff_eq_take.1 (hm ▸ List.take_prefix m body : buff <+: body)
        exact this
      -- after this read, the rest of what is wanted
      have hsplit : wanted cl read body
          = buff ++ wanted cl (read + buff.length) (body.drop buff.length) := by
        cases cl with
        | none => simp only [wanted]; conv => lhs; rw [← List.take_append_drop buff.length body]
                  rw [← htake]
        | some c =>
          have hle : buff.length ≤ c - read := by
            simp only [maxReadable] at hbl; omega
          simp only [wanted]
          conv => lhs; rw [show c - read = buff.length + (c - (read + buff.length)) by omega, List.take_add]
          rw [← htake]
      cases hw : write s buff with
      | error e =>
        right
        refine ⟨[buff, wanted cl (read + buff.length) (body.drop buff.length)], by simp [hsplit], ?_⟩
        simp [loop, hg, hw, feed, bind, Except.bind, Except.mapError]
      | ok s' =>
        have hfeed : ∀ cs, feed write fin s (buff :: cs) = feed write fin s' cs := by
          intro cs; simp [feed, hw, bind, Except.bind]
        by_cases hd : (buff.isEmpty || cl == some (read + buff.length)) = true
        · right
          have hnil : wanted cl (read + buff.length) (body.drop buff.length) = [] := by
            simp only [Bool.or_eq_true, List.isEmpty_iff, beq_iff_eq] at hd
            rcases hd with hb | hcl
            · cases cl with
              | none =>
                have : body = [] := by
                  by_cases h : body = []
                  · exact h
                  · exact absurd hb (hne (by simp [maxReadable]; omega) h)
                simp [wanted, this]
              | some c =>
                simp only [wanted, hb, List.length_nil, Nat.add_zero, List.drop_zero]
                by_cases h : body = []
                · simp [h]
                · by_cases h0 : c - read = 0
                  · simp [h0]
                  · exact absurd hb (hne (by simp [maxReadable]; omega) h)
            · subst hcl; simp [wanted]
          refine ⟨[buff], by simp [hsplit, hnil], ?_⟩
          rw [hfeed]
          simp [loop, hg, hw, hd, feed, pure, Except.pure, Except.bind]
        · have hbne : buff ≠ [] := by
            simp only [Bool.or_eq_true, not_or, List.isEmpty_iff] at hd; exact hd.1
          have hpos : 0 < buff.length := List.length_pos_iff.2 hbne
          have hrec := ih sched.tail (body.drop buff.length) (read + buff.length) s'
            (by simp; omega) (fun c h => by subst h; simp only [maxReadable] at hbl; have := hr c rfl; omega)
          have hstep : loop true write fin chunk cl (fuel + 1) sched body read s
              = loop true write fin chunk cl fuel sched.tail (body.drop buff.length) (read + buff.length) s' := by
            simp only [loop, hg, hw, if_true]
            rw [if_neg hd]
          rcases hrec with ⟨hn, hl⟩ | ⟨cs, hcs, hl⟩
          · exact Or.inl ⟨List.mem_of_mem_tail hn, hstep.trans hl⟩
          · refine Or.inr ⟨buff :: cs, by simp [hcs, hsplit], ?_⟩
            rw [hstep, hl, hfeed]

theorem wholeBodyFixed_proven : WholeBodyFixed := by
  intro S E write fin chunk cl sched body s hc
  exact loop_spec write fin chunk hc cl _ sched body 0 s (by omega) (fun _ _ => Nat.zero_le _)

/-- A first read of one byte where two were asked for ends the original loop. -/
theorem wholeBodyOriginal_refuted : ¬ WholeBodyOriginal := by
  intro h
  have := h Bytes Unit (fun s b => .ok (s ++ b)) (fun s => .ok s) 2 none [some 0] [97, 98] [] (by omega)
  have hv : parseForm false (fun s b => (.ok (s ++ b) : Except Unit Bytes)) (fun s => .ok s) 2 none
      [some 0] [97, 98] [] = some (.ok [97]) := by rfl
  have hfeed : ∀ (chunks : List Bytes) (s : Bytes),
      chunks.foldlM (m := Except Unit) (fun s b => .ok (s ++ b)) s = .ok (s ++ chunks.flatten) := by
    intro chunks
    induction chunks with
    | nil => intro s; simp [pure, Except.pure]
    | cons c cs ih => intro s; simp [bind, Except.bind, ih]
  rcases this with ⟨hn, _⟩ | ⟨chunks, hc, hr⟩
  · simp at hn
  · rw [hv] at hr
    simp only [feed, hfeed, hc, wanted, Except.bind, Except.mapError, List.nil_append,
      Option.some.injEq, Except.ok.injEq] at hr
    exact absurd hr (by decide)

end UserModels.IOForm
