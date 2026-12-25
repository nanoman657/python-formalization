import UserModels.Dotenv.Edit
import PyLean.TextLibs.ShlexProps

/-! The remaining promises 1.2.4 broke, proven of the patched code. -/

namespace Dotenv.Props

open Dotenv Dotenv.Parser PyLean
open PyLean.TextLibs.Shlex

/-! ### `get_cli_string`: a shell reads back exactly the arguments -/

/-- `r`, at the start of a token, is read as the one token `a`. -/
def Tok (r a : Str) : Prop :=
  1 ≤ r.length ∧ ∀ (e n f : Nat), r.length + 2 ≤ f →
    (∀ d, ∃ n', readToken (scOf (wordcharsOf true)) f false e
        (PyLean.TextLibs.Shlex.M (r ++ 32 :: d) (some 32) [] n) = .ok (PyLean.TextLibs.Shlex.M d (some 32) [] n', some a)) ∧
    (∃ n', readToken (scOf (wordcharsOf true)) f false e
        (PyLean.TextLibs.Shlex.M r (some 32) [] n) = .ok (PyLean.TextLibs.Shlex.M [] none [] n', some a))

theorem tok_quote (a : Str) : Tok (quoteS a) a :=
  ⟨quote_ne a, fun e n f hf => token_go _ word_no_quote a e n f hf⟩

theorem dq_open (W : List Nat) (f : Nat) (q : Bool) (e : Nat) (d : List Nat) (n : Nat)
    (hW : W.contains 34 = false) :
    readToken (scOf W) (f + 1) q e (PyLean.TextLibs.Shlex.M (34 :: d) (some 32) [] n) =
      readToken (scOf W) f q e (PyLean.TextLibs.Shlex.M d (some 34) [] n) := by
  have hw' : 34 ∉ W := by simpa using hW
  rw [rt_read, step]
  simp [scOf, PyLean.TextLibs.Shlex.M, hw']

theorem dq_body (W : List Nat) (e : Nat) : ∀ (v t d : List Nat) (f n : Nat) (q : Bool),
    34 ∉ v → 92 ∉ v →
    ∃ n' q', (v = [] ∨ q' = true) ∧ (q = true → q' = true) ∧
      readToken (scOf W) (f + v.length) q e (PyLean.TextLibs.Shlex.M (v ++ d) (some 34) t n) =
        readToken (scOf W) f q' e (PyLean.TextLibs.Shlex.M d (some 34) (t ++ v) n') := by
  intro v
  induction v with
  | nil => intro t d f n q _ _; exact ⟨n, q, Or.inl rfl, id, by simp⟩
  | cons c r ih =>
    intro t d f n q h34 h92
    simp only [List.mem_cons, not_or] at h34 h92
    have hstep : ∀ g, readToken (scOf W) (g + 1) q e (PyLean.TextLibs.Shlex.M (c :: (r ++ d)) (some 34) t n) =
        readToken (scOf W) g true e (PyLean.TextLibs.Shlex.M (r ++ d) (some 34) (t ++ [c]) (nl c n)) := by
      intro g
      have a : c ≠ 34 := fun x => h34.1 x.symm
      have b : c ≠ 92 := fun x => h92.1 x.symm
      rw [rt_read, step]
      by_cases h10 : c = 10
      · subst h10; simp [scOf, PyLean.TextLibs.Shlex.M, nl]
      · simp [scOf, PyLean.TextLibs.Shlex.M, nl, a, b, h10]
    obtain ⟨n', q', _, hq, he⟩ := ih (t ++ [c]) d f (nl c n) true h34.2 h92.2
    refine ⟨n', q', Or.inr (hq rfl), fun _ => hq rfl, ?_⟩
    rw [List.cons_append, List.length_cons, ← Nat.add_assoc, hstep, he]
    simp

theorem tok_double (v : Str) (h34 : 34 ∉ v) (h92 : 92 ∉ v) (hne : v ≠ []) :
    Tok (34 :: v ++ [34]) v := by
  refine ⟨by simp, fun e n f hf => ?_⟩
  have hW : (wordcharsOf true).contains 34 = false := by decide +kernel
  simp only [List.cons_append, List.length_cons, List.length_append, List.length_nil] at hf
  obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 + 1 + v.length + 1 := ⟨f - v.length - 3, by omega⟩
  have run : ∀ d : List Nat, ∃ n', readToken (scOf (wordcharsOf true))
      (g + 1 + 1 + v.length + 1) false e (PyLean.TextLibs.Shlex.M (34 :: (v ++ 34 :: d)) (some 32) [] n) =
        readToken (scOf (wordcharsOf true)) (g + 1) true e (PyLean.TextLibs.Shlex.M d (some 97) v n') := by
    intro d
    obtain ⟨n', q', h, _, he⟩ := dq_body (wordcharsOf true) e v [] (34 :: d) (g + 1 + 1) n false h34 h92
    have hq : q' = true := h.resolve_left hne
    subst hq
    refine ⟨n', ?_⟩
    rw [dq_open _ _ _ _ _ _ hW, he]
    rw [rt_read, step]
    simp [scOf, PyLean.TextLibs.Shlex.M]
  constructor
  · intro d
    obtain ⟨n', h⟩ := run (32 :: d)
    refine ⟨n', ?_⟩
    have : 34 :: v ++ [34] ++ 32 :: d = 34 :: (v ++ 34 :: 32 :: d) := by simp
    rw [this, h, end_space _ _ _ _ _ _ _ (by simp)]
    simp
  · obtain ⟨n', h⟩ := run []
    refine ⟨n', ?_⟩
    have : 34 :: v ++ [34] = 34 :: (v ++ [34]) := by simp
    rw [this, h, end_eof]
    simp

theorem lex_pieces (F : Nat) : ∀ (rest : List (Str × Str)) (calls n : Nat) (hd : Str × Str),
    (∀ p ∈ hd :: rest, Tok p.1 p.2 ∧ p.1.length + 2 ≤ F) → rest.length + 2 ≤ calls → 2 ≤ F →
    lexAll (scOf (wordcharsOf true)) F calls
      (PyLean.TextLibs.Shlex.M (List.intercalate [32] ((hd :: rest).map (·.1))) (some 32) [] n)
      = .ok ((hd :: rest).map (·.2)) := by
  intro rest
  induction rest with
  | nil =>
    intro calls n hd hf hc h2
    obtain ⟨c2, rfl⟩ : ∃ c, calls = c + 1 + 1 := ⟨calls - 2, by simp at hc; omega⟩
    obtain ⟨ht, hl⟩ := hf hd (by simp)
    obtain ⟨n', h⟩ := (ht.2 32 n F hl).2
    obtain ⟨g, rfl⟩ : ∃ g, F = g + 1 := ⟨F - 1, by omega⟩
    have h1 : getToken (scOf (wordcharsOf true)) (g + 1) (PyLean.TextLibs.Shlex.M hd.1 (some 32) [] n)
        = .ok (PyLean.TextLibs.Shlex.M [] none [] n', some hd.2) := h
    have h3 : getToken (scOf (wordcharsOf true)) (g + 1) (PyLean.TextLibs.Shlex.M [] none [] n')
        = .ok (PyLean.TextLibs.Shlex.M [] none [] n', none) := past_end _ g 32 n'
    simp only [List.map_cons, List.map_nil, List.intercalate_singleton]
    have hne : (some hd.2 == eofOf (scOf (wordcharsOf true))) = false := by
      rw [eof_sc]; rfl
    rw [lexAll_succ, h1]
    simp only [hne, Bool.false_eq_true, if_false]
    rw [lexAll_succ, h3]
    simp [eof_sc]
  | cons b rest ih =>
    intro calls n hd hf hc h2
    obtain ⟨c2, rfl⟩ : ∃ c, calls = c + 1 := ⟨calls - 1, by simp at hc; omega⟩
    have hj : List.intercalate [32] ((hd :: b :: rest).map (·.1)) =
        hd.1 ++ 32 :: List.intercalate [32] ((b :: rest).map (·.1)) := by
      simp [List.intercalate_cons_cons]
    obtain ⟨ht, hl⟩ := hf hd (by simp)
    obtain ⟨n', h⟩ := (ht.2 32 n F hl).1 (List.intercalate [32] ((b :: rest).map (·.1)))
    have h1 : getToken (scOf (wordcharsOf true)) F
        (PyLean.TextLibs.Shlex.M (hd.1 ++ 32 :: List.intercalate [32] ((b :: rest).map (·.1))) (some 32) [] n)
        = .ok (PyLean.TextLibs.Shlex.M (List.intercalate [32] ((b :: rest).map (·.1))) (some 32) [] n', some hd.2) := h
    have hne : (some hd.2 == eofOf (scOf (wordcharsOf true))) = false := by
      rw [eof_sc]; rfl
    rw [hj, lexAll_succ, h1]
    have hr := ih c2 n' b (fun a ha => hf a (List.mem_cons_of_mem _ ha))
      (by simp at hc ⊢; omega) h2
    simp only [hne, Bool.false_eq_true, if_false]
    rw [hr]
    rfl

theorem pieces_len : ∀ (rest : List (Str × Str)) (hd : Str × Str),
    (∀ p ∈ hd :: rest, 1 ≤ p.1.length) →
    (hd :: rest).length ≤ (List.intercalate [32] ((hd :: rest).map (·.1))).length ∧
    ∀ p ∈ hd :: rest, p.1.length ≤ (List.intercalate [32] ((hd :: rest).map (·.1))).length := by
  intro rest
  induction rest with
  | nil =>
    intro hd h
    simp only [List.map_cons, List.map_nil, List.intercalate_singleton, List.length_cons,
      List.length_nil]
    exact ⟨h hd (by simp), fun p hp => by simp at hp; rw [hp]; exact Nat.le_refl _⟩
  | cons b rest ih =>
    intro hd h
    have hj : List.intercalate [32] ((hd :: b :: rest).map (·.1)) =
        hd.1 ++ 32 :: List.intercalate [32] ((b :: rest).map (·.1)) := by
      simp [List.intercalate_cons_cons]
    obtain ⟨h1, h2⟩ := ih b (fun p hp => h p (List.mem_cons_of_mem _ hp))
    have hq := h hd (by simp)
    rw [hj]
    simp only [List.length_append, List.length_cons] at h1 ⊢
    refine ⟨by omega, fun p hp => ?_⟩
    simp only [List.mem_cons] at hp
    rcases hp with rfl | hp
    · omega
    · have := h2 p (List.mem_cons.2 hp)
      omega

/-- `shlex.split` of rendered tokens joined by spaces gives the tokens. -/
theorem split_pieces (hd : Str × Str) (rest : List (Str × Str))
    (h : ∀ p ∈ hd :: rest, Tok p.1 p.2) :
    split (List.intercalate [32] ((hd :: rest).map (·.1))) false true
      = .ok ((hd :: rest).map (·.2)) := by
  unfold split
  rw [split_is_scOf]
  obtain ⟨h1, h2⟩ := pieces_len rest hd (fun p hp => (h p hp).1)
  generalize hT : List.intercalate [32] ((hd :: rest).map (·.1)) = T at *
  have := lex_pieces (T.length * 2 + 8) rest (T.length + 2) 1 hd
    (fun p hp => ⟨h p hp, by have := h2 p hp; omega⟩) (by simp at h1; omega) (by omega)
  rw [hT] at this
  exact this

def valuePiece (v : Str) : Str × Str := (cliValue v, v)

theorem tok_value (v : Str) : Tok (cliValue v) v := by
  unfold cliValue
  split
  · next h =>
    unfold keepDouble at h
    rw [Bool.and_eq_true, Bool.not_eq_true', List.any_eq_false] at h
    have h34 : 34 ∉ v := fun m => by simpa using h.2 34 m
    have h92 : 92 ∉ v := fun m => by simpa using h.2 92 m
    have hne : v ≠ [] := fun e => by simp [e] at h
    exact tok_double v h34 h92 hne
  · exact tok_quote v

def flagPieces (flag : String) (x : Option Str) : List (Str × Str) :=
  if truthy x then [(cps flag, cps flag), (quoteS (x.getD []), x.getD [])] else []

/-- The arguments `get_cli_string` is meant to pass. -/
def cliArgs (path action : Option Str) (words : List Str) (key value quote : Option Str) :
    List Str :=
  [cps "dotenv"] ++
  (if truthy quote then [cps "-q", quote.getD []] else []) ++
  (if truthy path then [cps "-f", path.getD []] else []) ++
  (if truthy action then
    words ++
    (if truthy key then [key.getD []] ++ (match value with | some v => [v] | none => [])
     else [])
  else [])

def cliPieces (path action : Option Str) (words : List Str) (key value quote : Option Str) :
    List (Str × Str) :=
  flagPieces "-q" quote ++ flagPieces "-f" path ++
  (if truthy action then
    words.map (fun w => (quoteS w, w)) ++
    (if truthy key then
      [(quoteS (key.getD []), key.getD [])] ++
      (match value with | some v => [valuePiece v] | none => [])
    else [])
  else [])

theorem intercalate_flag (a b c : Str) (l : List Str) :
    List.intercalate [32] (a :: (b ++ [32] ++ c) :: l) = List.intercalate [32] (a :: b :: c :: l) := by
  cases l <;> simp [List.intercalate_cons_cons, List.append_assoc]

theorem intercalate_head (b c : Str) (l : List Str) :
    List.intercalate [32] ((b ++ 32 :: c) :: l) = b ++ 32 :: List.intercalate [32] (c :: l) := by
  cases l <;> simp [List.intercalate_cons_cons, List.append_assoc]

/-- For every combination of arguments, a POSIX shell lexer reads the command string back as
exactly those arguments. -/
def CliStringRoundTrip : Prop :=
  ∀ (path action : Option Str) (words : List Str) (key value quote : Option Str),
    split (List.intercalate [32] (cliWords path action words key value quote)) false true
      = .ok (cliArgs path action words key value quote)

theorem cliStringRoundTrip : CliStringRoundTrip := by
  intro path action words key value quote
  have hflag : ∀ (flag : String), quoteS (cps flag) = cps flag → ∀ (x : Option Str),
      ∀ p ∈ flagPieces flag x, Tok p.1 p.2 := by
    intro flag hf x p hp
    unfold flagPieces at hp
    split at hp
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with rfl | rfl
      · have := tok_quote (cps flag); rwa [hf] at this
      · exact tok_quote _
    · cases hp
  have hd : Tok (cps "dotenv") (cps "dotenv") := by
    have e : quoteS (cps "dotenv") = cps "dotenv" := by decide
    have := tok_quote (cps "dotenv"); rwa [e] at this
  have htok : ∀ p ∈ (cps "dotenv", cps "dotenv") :: cliPieces path action words key value quote,
      Tok p.1 p.2 := by
    intro p hp
    simp only [List.mem_cons] at hp
    rcases hp with rfl | hp
    · exact hd
    unfold cliPieces at hp
    simp only [List.mem_append] at hp
    rcases hp with (hp | hp) | hp
    · exact hflag "-q" (by decide) _ p hp
    · exact hflag "-f" (by decide) _ p hp
    split at hp
    · simp only [List.mem_append, List.mem_map] at hp
      rcases hp with ⟨w, _, rfl⟩ | hp
      · exact tok_quote _
      split at hp
      · simp only [List.mem_append, List.mem_singleton] at hp
        rcases hp with rfl | hp
        · exact tok_quote _
        cases value with
        | none => cases hp
        | some v =>
          simp only [List.mem_singleton] at hp
          subst hp
          exact tok_value v
      · cases hp
    · cases hp
  have hs : List.intercalate [32] (cliWords path action words key value quote) =
      List.intercalate [32] (((cps "dotenv", cps "dotenv") ::
        cliPieces path action words key value quote).map (·.1)) := by
    have eq : ∀ x : Str, cps "-q " ++ x = cps "-q" ++ [32] ++ x := fun _ => rfl
    have ef : ∀ x : Str, cps "-f " ++ x = cps "-f" ++ [32] ++ x := fun _ => rfl
    unfold cliWords cliPieces flagPieces
    cases value <;> cases truthy quote <;> cases truthy path <;> cases truthy action <;>
      cases truthy key <;>
      simp [eq, ef, valuePiece, List.intercalate_cons_cons, List.append_assoc,
        Function.comp_def, intercalate_flag, intercalate_head]
  have ha : cliArgs path action words key value quote =
      ((cps "dotenv", cps "dotenv") :: cliPieces path action words key value quote).map (·.2) := by
    unfold cliArgs cliPieces flagPieces
    cases value <;> cases truthy quote <;> cases truthy path <;> cases truthy action <;>
      cases truthy key <;> simp [valuePiece, Function.comp_def]
  rw [hs, ha]
  exact split_pieces _ _ htok

/-- A POSIX shell's quoting state. -/
inductive Sh | un | sq | dq
  deriving DecidableEq

/-- Scan a command line: `none` as soon as a character the shell would act on appears
outside quotes (anything not plain and not a space), or one of `` $ ` \ ! `` inside
double quotes. -/
def shScan : Sh → Str → Option Sh
  | q, [] => some q
  | .un, c :: r =>
    if c == 39 then shScan .sq r else if c == 34 then shScan .dq r
    else if safeChar c || c == 32 then shScan .un r else none
  | .sq, c :: r => if c == 39 then shScan .un r else shScan .sq r
  | .dq, c :: r =>
    if c == 34 then shScan .un r
    else if c == 36 || c == 96 || c == 92 || c == 33 then none else shScan .dq r

theorem shScan_append : ∀ (a b : Str) (q : Sh),
    shScan q (a ++ b) = (shScan q a).bind fun q' => shScan q' b := by
  intro a b
  induction a with
  | nil => intro q; cases q <;> rfl
  | cons c r ih =>
    intro q
    cases q <;> simp only [List.cons_append, shScan] <;> repeat' split
    all_goals first | exact ih _ | rfl

theorem sh_safe : ∀ s : Str, s.all safeChar = true → shScan .un s = some .un := by
  intro s
  induction s with
  | nil => intro _; rfl
  | cons c r ih =>
    intro h
    simp only [List.all_cons, Bool.and_eq_true] at h
    obtain ⟨_, _, _, _, h39, h34, _⟩ := safe_plain c h.1
    have a : (c == 39) = false := by simpa using h39
    have b : (c == 34) = false := by simpa using h34
    simp [shScan, a, b, h.1, ih h.2]

theorem sh_body : ∀ a : Str, shScan .sq (quoteBody a ++ [39]) = some .un := by
  intro a
  induction a with
  | nil => rfl
  | cons c r ih =>
    have hb : quoteBody (c :: r) = (if c == 39 then [39, 34, 39, 34, 39] else [c]) ++ quoteBody r := by
      simp [quoteBody]
    rw [hb, List.append_assoc, shScan_append]
    cases h : (c == 39)
    · have : shScan .sq [c] = some .sq := by simp [shScan, h]
      simp [this, ih]
    · have : shScan .sq [39, 34, 39, 34, 39] = some .sq := rfl
      simp [this, ih]

theorem sh_quote (a : Str) : shScan .un (quoteS a) = some .un := by
  unfold quoteS
  split
  · rfl
  · split
    · next h => exact sh_safe a h
    · show shScan .sq (quoteBody a ++ [39]) = _
      exact sh_body a

theorem sh_value (v : Str) : shScan .un (cliValue v) = some .un := by
  unfold cliValue
  split
  · next h =>
    unfold keepDouble at h
    rw [Bool.and_eq_true, Bool.not_eq_true', List.any_eq_false] at h
    have : ∀ s : Str, (∀ c ∈ s, c ∈ v) → shScan .dq (s ++ [34]) = some .un := by
      intro s
      induction s with
      | nil => intro _; rfl
      | cons c r ih =>
        intro hs
        have hc := h.2 c (hs c (by simp))
        simp only [Bool.or_eq_true, beq_iff_eq, not_or] at hc
        obtain ⟨⟨⟨⟨a, b⟩, d⟩, e⟩, f⟩ := hc
        rw [List.cons_append]
        simp only [shScan, beq_iff_eq, a, if_false, Bool.or_eq_true, d, e, b, f, or_self]
        exact ih (fun x hx => hs x (by simp [hx]))
    show shScan .dq (v ++ [34]) = _
    exact this v (fun _ h => h)
  · exact sh_quote v

theorem sh_join : ∀ l : List Str, (∀ w ∈ l, shScan .un w = some .un) →
    shScan .un (List.intercalate [32] l) = some .un := by
  intro l
  induction l with
  | nil => intro _; rfl
  | cons a r ih =>
    intro h
    cases r with
    | nil => simpa using h a (by simp)
    | cons b t =>
      have e : List.intercalate [32] (a :: b :: t) = a ++ 32 :: List.intercalate [32] (b :: t) := by
        simp [List.intercalate_cons_cons]
      rw [e, shScan_append, h a (by simp)]
      have := ih (fun w hw => h w (List.mem_cons_of_mem _ hw))
      simpa [shScan, show safeChar 32 = false by decide] using this

/-- For all arguments: if `action` splits into `words`, the command string has nothing a
shell would act on outside quotes and splits back into exactly the arguments; if it does not
split, that error is raised. -/
def CliStringShellSafe : Prop :=
  ∀ (path action key value quote : Option Str),
    (∀ words, (if truthy action then split (action.getD []) false true else .ok []) = .ok words →
      ∃ out, getCliString path action key value quote = .ok out ∧
        shScan .un out = some .un ∧
        split out false true = .ok (cliArgs path action words key value quote)) ∧
    (∀ e, (if truthy action then split (action.getD []) false true else .ok []) = .error e →
      getCliString path action key value quote = .error e)

theorem cliStringShellSafe : CliStringShellSafe := by
  intro path action key value quote
  refine ⟨fun words hw' => ?_, fun e h => by unfold getCliString; unfold actionWords; rw [h]; rfl⟩
  refine ⟨_, by unfold getCliString; unfold actionWords; rw [hw']; rfl, ?_,
    cliStringRoundTrip path action words key value quote⟩
  apply sh_join
  intro w hw
  have flag : ∀ (f : String), shScan .un (cps f) = some .un → ∀ x : Str,
      shScan .un (cps f ++ quoteS x) = some .un := by
    intro f hf x
    rw [shScan_append, hf]
    exact sh_quote x
  unfold cliWords at hw
  simp only [List.mem_append, List.mem_singleton] at hw
  rcases hw with ((hw | hw) | hw) | hw
  · subst hw; decide
  · split at hw
    · rw [List.mem_singleton] at hw; subst hw
      exact flag "-q " (by decide) _
    · cases hw
  · split at hw
    · rw [List.mem_singleton] at hw; subst hw
      exact flag "-f " (by decide) _
    · cases hw
  split at hw
  · simp only [List.mem_append, List.mem_map] at hw
    rcases hw with ⟨x, _, rfl⟩ | hw
    · exact sh_quote x
    split at hw
    · simp only [List.mem_append, List.mem_singleton] at hw
      rcases hw with rfl | hw
      · exact sh_quote _
      cases value with
      | none => cases hw
      | some v =>
        simp only [List.mem_singleton] at hw
        subst hw
        exact sh_value v
    · cases hw
  · cases hw

/-! ### `dotenv list --format=export` -/

def letters : Str := cps "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz_"
def digits : Str := cps "0123456789"

/-- A shell variable name, spelled out. -/
def isIdent : Str → Bool
  | [] => false
  | c :: r => letters.contains c && r.all (fun d => letters.contains d || digits.contains d)

theorem contains_small (l : Str) (hl : ∀ x ∈ l, x < 128) (p : Nat → Bool)
    (small : ∀ c < 128, p c = l.contains c) (big : ∀ c, 128 ≤ c → p c = false) (c : Nat) :
    p c = l.contains c := by
  by_cases h : c < 128
  · exact small c h
  · rw [big c (by omega)]
    symm
    rw [List.contains_eq_mem, decide_eq_false_iff_not]
    exact fun m => h (hl c m)

theorem isShellName_eq (k : Str) : isShellName k = isIdent k := by
  have alpha : ∀ c, isAlphaU c = letters.contains c := by
    apply contains_small letters (by decide) isAlphaU (by decide)
    intro c h
    simp [isAlphaU]
    omega
  have digit : ∀ c, (decide (48 ≤ c) && decide (c ≤ 57)) = digits.contains c := by
    apply contains_small digits (by decide) _ (by decide)
    intro c h
    simp
    omega
  cases k with
  | nil => rfl
  | cons c r => simp only [isShellName, isIdent, alpha, digit]

/-- In the `shell` and `export` formats the output is exactly one line per valued key that
is a shell variable name, in order, with the value quoted; no other text reaches a shell.
Stated limit: values hold no ESC, because `click.echo` strips terminal escape sequences from
piped output and that is not modelled. -/
def ExportKeysShellNames : Prop :=
  ∀ (fmt : ListFormat) (values : Env), fmt ≠ .simple →
    (∀ p ∈ values, ∀ v, p.2 = some v → 27 ∉ v) →
    listOutput fmt values =
      (((values.map (·.1)).mergeSort strLe).filter isIdent).flatMap (fun k =>
        match (values.find k).getD none with
        | some v => (if fmt == .export then cps "export " else []) ++ k ++ 61 :: quoteS v ++ [10]
        | none => [])

theorem exportKeysShellNames : ExportKeysShellNames := by
  intro fmt values hfmt _
  unfold listOutput
  dsimp only
  generalize (values.map (·.1)).mergeSort strLe = keys
  induction keys with
  | nil => rfl
  | cons k r ih =>
    rw [List.flatMap_cons, ih, List.filter_cons]
    have hl : listable fmt k = isIdent k := by
      rw [← isShellName_eq]
      unfold listable
      cases fmt <;> first | exact absurd rfl hfmt | rfl
    cases h : isIdent k
    · rw [h] at hl
      cases (values.find k).getD none <;> simp [hl]
    · rw [h] at hl
      rw [if_pos rfl, List.flatMap_cons]
      congr 1
      cases (values.find k).getD none with
      | none => rfl
      | some v =>
        simp only [hl, if_true]
        cases fmt <;> first | exact absurd rfl hfmt | rfl

/-! ### `export = 1` -/

/-- `KEY = 1`, with spaces, defines `KEY` for every plain `KEY`, `export` included. -/
def SpacedAssignment : Prop :=
  ∀ key : Str, PlainKey key → parsePairs (key ++ cps " = 1") = [(key, some (cps "1"))]

theorem spacedAssignment : SpacedAssignment := by
  intro key ⟨hne, hall, h39, hbom⟩
  cases key with
  | nil => exact absurd rfl hne
  | cons k0 ks =>
  have hk0 := isKeyChar_not (hall k0 (by simp))
  have e0 : cps " = 1" = [32, 61, 32, 49] := by decide
  rw [e0]
  generalize hinput : k0 :: ks ++ [32, 61, 32, 49] = input
  have hhead : input = k0 :: (ks ++ [32, 61, 32, 49]) := by simp [← hinput]
  have h39' : k0 ≠ 39 := by simpa using h39
  have hbomr : removeBom input = input := by
    have hb : k0 ≠ 65279 := by simpa using hbom
    rw [hhead]
    unfold removeBom
    split
    · next heq => exact absurd (List.cons.inj heq).1 hb
    · rfl
  have hws : reMultilineWs input = ⟨[], input⟩ := by
    rw [hhead]; simp [reMultilineWs, starM, hk0.2.2]
  have hexp : reExport input = ⟨[], input⟩ := by
    unfold reExport
    split
    · next hp =>
      obtain ⟨t, ht⟩ := List.isPrefixOf_iff_prefix.mp hp
      have hlen : 6 ≤ (k0 :: ks).length := by
        by_cases hl : 6 ≤ (k0 :: ks).length
        · exact hl
        · exfalso
          have h1 : input[(k0 :: ks).length]? = some 32 := by
            rw [← hinput, List.getElem?_append_right (Nat.le_refl _)]; simp
          have h2 : input[(k0 :: ks).length]? = exportWord[(k0 :: ks).length]? := by
            rw [← ht, List.getElem?_append_left (by simp [exportWord] at hl ⊢; omega)]
          rw [h2] at h1
          have : (32 : Nat) ∈ exportWord := List.mem_of_getElem? h1
          simp [exportWord] at this
      have hdrop : input.drop 6 = (k0 :: ks).drop 6 ++ [32, 61, 32, 49] := by
        rw [← hinput, List.drop_append_of_le_length hlen]
      have : ((input.drop 6).takeWhile isHSpace).isEmpty = true ∨
          ((input.drop 6).dropWhile isHSpace).head? = some 61 := by
        rw [hdrop]
        cases hc : (k0 :: ks).drop 6 with
        | nil => right; decide
        | cons x xs =>
          left
          have hx : x ∈ k0 :: ks := List.mem_of_mem_drop (i := 6) (by rw [hc]; simp)
          have := (isKeyChar_not (hall x hx)).2.2
          simp [isHSpace, this]
      dsimp only
      rcases this with h | h <;> simp [h]
    · rfl
  have hsp : isKeyChar 32 = false := by decide
  have htake : input.takeWhile isKeyChar = k0 :: ks := by
    rw [← hinput, List.takeWhile_append_of_pos hall]
    simp [hsp]
  have hdropk : input.dropWhile isKeyChar = [32, 61, 32, 49] := by
    rw [← hinput, List.dropWhile_append_of_pos hall]
    simp [hsp]
  have hkey : parseKey input = some (some (k0 :: ks), ⟨k0 :: ks, [32, 61, 32, 49]⟩) := by
    unfold parseKey
    have a : (input.head? == some 35) = false := by rw [hhead]; simpa using hk0.2.1
    have b : (input.head? == some 39) = false := by rw [hhead]; simpa using h39'
    simp [a, b, reUnquotedKey, htake, hdropk]
  have h1 : reWs [32, 61, 32, 49] = ⟨[32], [61, 32, 49]⟩ := by decide
  have h2 : reEqual [61, 32, 49] = some ⟨[61, 32], [49]⟩ := by decide
  have h3 : parseValue [49] = some ([49], ⟨[49], []⟩) := by decide
  have h4 : reComment [] = ⟨[], []⟩ := by decide
  have h5 : reEndOfLine [] = some ⟨[], []⟩ := by decide
  have h6 : (decide ([61, 32].length > 1) && ([49] : Str).head? == some 35) = false := by decide
  have hpb : (parseBinding ⟨input, 1⟩).1.key = some (k0 :: ks) ∧
      (parseBinding ⟨input, 1⟩).1.value = some [49] ∧ (parseBinding ⟨input, 1⟩).2.rest = [] := by
    have hne' : input.isEmpty = false := by rw [hhead]; rfl
    unfold parseBinding
    simp only [adv, hws, hne', Bool.false_eq_true, if_false, hexp, hkey, h1, h2, h6, h3, Parser.finish,
      h4, h5]
    exact ⟨trivial, trivial, trivial⟩
  have hl : 0 < input.length := by rw [hhead]; simp
  obtain ⟨n, hn⟩ : ∃ n, input.length = n + 1 := ⟨input.length - 1, by omega⟩
  have hne' : input.isEmpty = false := by rw [hhead]; rfl
  unfold parsePairs parseStream
  simp only [hbomr]
  rw [hn]
  unfold parseLoop
  simp only [hne', Bool.false_eq_true, if_false]
  have : parseLoop (n + 1) (parseBinding ⟨input, 1⟩).2 = [] := by
    unfold parseLoop; simp [hpb.2.2]
  rw [this]
  have e1 : cps "1" = [49] := by decide
  simp [hpb.1, hpb.2.1, e1]

/-! ### The warned line -/

/-- The line number in the warning is that of the first line of the binding that is not
blank: it skips the newlines before that line, and only those. -/
def WarnLineOffending : Prop :=
  ∀ b : Binding, ∃ blank rest : Str, b.original = blank ++ rest ∧
    warnLine b = b.line + countNewlines blank ∧
    (∀ c ∈ blank, isSpace c = true) ∧
    (blank = [] ∨ ∃ c, blank.getLast? = some c ∧ isNl c = true) ∧
    (∀ c ∈ rest.takeWhile isSpace, isNl c = false)

theorem warnLineOffending : WarnLineOffending := by
  intro b
  obtain ⟨tail, hs, hw, htail⟩ := leadingBlank_split b.original
  refine ⟨leadingBlank b.original, tail ++ b.original.dropWhile isSpace, hs, rfl, ?_, ?_, ?_⟩
  · intro c hc
    have hall := List.all_takeWhile (l := b.original) (p := isSpace)
    rw [List.all_eq_true] at hall
    exact hall c (by rw [hw]; exact List.mem_append_left _ hc)
  · unfold leadingBlank
    cases h : (b.original.takeWhile isSpace).reverse.dropWhile (fun c => !isNl c) with
    | nil => exact Or.inl rfl
    | cons c r =>
      have := List.head?_dropWhile_not (fun c => !isNl c)
        (b.original.takeWhile isSpace).reverse
      rw [h] at this
      exact Or.inr ⟨c, by simp, by simpa using this⟩
  · intro c hc
    have htsp : ∀ x ∈ tail, isSpace x = true := by
      intro x hx
      have hall := List.all_takeWhile (l := b.original) (p := isSpace)
      rw [List.all_eq_true] at hall
      exact hall x (by rw [hw]; exact List.mem_append_right _ hx)
    have hd : (b.original.dropWhile isSpace).takeWhile isSpace = [] := by
      have := List.head?_dropWhile_not isSpace b.original
      cases h : b.original.dropWhile isSpace with
      | nil => rfl
      | cons x xs =>
        rw [h] at this
        have hx : isSpace x = false := by simpa using this
        simp [hx]
    rw [List.takeWhile_append_of_pos htsp, hd, List.append_nil] at hc
    exact htail c hc

theorem mem_dictSet (d : Env) (n : Str) (v : Option Str) (p : Str × Option Str)
    (h : p ∈ dictSet d n v) : p ∈ d ∨ p = (n, v) := by
  unfold dictSet at h
  split at h
  · rw [List.mem_map] at h
    obtain ⟨q, hq, e⟩ := h
    split at e
    · exact Or.inr e.symm
    · exact Or.inl (e ▸ hq)
  · rw [List.mem_append, List.mem_singleton] at h
    exact h

/-! ### Bare names and interpolation -/

/-- In any file, a name that only ever appears without a value does not hide the
environment's value of it from `${name}`, with or without `override`. -/
def BareKeepsEnv : Prop :=
  ∀ (override : Bool) (environ pairs : Env) (n y z : Str),
    (∀ c ∈ n, isNameChar c = true) → environ.find n = some (some z) →
    (∀ p ∈ pairs, p.1 = n → p.2 = none) →
    (resolveVariables override environ (pairs ++ [(y, some (36 :: 123 :: n ++ [125]))])).find y
      = some (some z)

theorem find_none_of (d : Env) (n : Str) (h : ∀ p ∈ d, p.1 ≠ n) : d.find n = none := by
  unfold Env.find
  have : d.reverse.find? (·.1 == n) = none := by
    rw [List.find?_eq_none]
    intro p hp
    simpa using h p (List.mem_reverse.mp hp)
  rw [this]; rfl

theorem find_append_none (a b : Env) (n : Str) (h : ∀ p ∈ b, p.1 ≠ n) :
    Env.find (a ++ b) n = a.find n ∧ Env.find (b ++ a) n = a.find n := by
  have hb : b.reverse.find? (·.1 == n) = none := by
    rw [List.find?_eq_none]
    intro p hp
    simpa using h p (List.mem_reverse.mp hp)
  unfold Env.find
  rw [List.reverse_append, List.reverse_append, List.find?_append, List.find?_append, hb]
  simp

theorem bare_invariant (override : Bool) (environ : Env) (n : Str) : ∀ (pairs new : Env),
    (∀ p ∈ pairs, p.1 = n → p.2 = none) → (∀ p ∈ new, p.1 = n → p.2 = none) →
    ∀ p ∈ pairs.foldl (resolveStep override environ) new, p.1 = n → p.2 = none := by
  intro pairs
  induction pairs with
  | nil => intro new _ h; exact h
  | cons a r ih =>
    intro new hp hn
    rw [List.foldl_cons]
    refine ih _ (fun p h => hp p (List.mem_cons_of_mem _ h)) (fun p h hk => ?_)
    obtain ⟨k, v⟩ := a
    have ha := hp (k, v) List.mem_cons_self
    unfold resolveStep at h
    cases v with
    | none =>
      rcases mem_dictSet _ _ _ _ h with h | h
      · exact hn p h hk
      · rw [h]
    | some w =>
      rcases mem_dictSet _ _ _ _ h with h | h
      · exact hn p h hk
      · rw [h] at hk ⊢
        have := ha hk
        cases this

theorem bareKeepsEnv : BareKeepsEnv := by
  intro override environ pairs n y z hn hz hp
  unfold resolveVariables
  rw [List.foldl_append, List.foldl_cons, List.foldl_nil]
  have inv := bare_invariant override environ n pairs [] hp (by simp)
  generalize pairs.foldl (resolveStep override environ) [] = new at inv
  have hdef : ∀ p ∈ new.filter (fun p => p.2.isSome), p.1 ≠ n := by
    intro p hp e
    rw [List.mem_filter] at hp
    rw [inv p hp.1 e] at hp
    cases hp.2
  unfold resolveStep
  dsimp only
  rw [find_dictSet_self]
  have hf := find_append_none environ _ n hdef
  have : interpolate (if override then environ ++ new.filter (fun p => p.2.isSome)
      else new.filter (fun p => p.2.isSome) ++ environ) (36 :: 123 :: n ++ [125]) = z := by
    rw [interpVar _ _ hn]
    cases override
    · simp only [Bool.false_eq_true, if_false]; rw [hf.2, hz]; rfl
    · simp only [if_true]; rw [hf.1, hz]; rfl
  rw [this]

/-! ### `dotenv run` -/

theorem mem_fold (p : Str × Option Str) : ∀ (kept environ : Env),
    p ∈ kept.foldl (fun e q => dictSet e q.1 q.2) environ → p ∈ environ ∨ p ∈ kept := by
  intro kept
  induction kept with
  | nil => intro _ h; exact Or.inl h
  | cons a r ih =>
    intro environ h
    rw [List.foldl_cons] at h
    rcases ih _ h with h | h
    · rcases mem_dictSet _ _ _ _ h with h | h
      · exact Or.inl h
      · exact Or.inr (by rw [h]; exact List.mem_cons_self)
    · exact Or.inr (List.mem_cons_of_mem _ h)

/-- `dotenv run` reaches the command: no file entry makes `execvpe` reject the environment. -/
def RunReturns : Prop :=
  ∀ (override : Bool) (environ d : Env),
    -- the inherited environment is one the process already has
    (∀ p ∈ environ, execveError p.1 (p.2.getD []) = none) →
    -- the parser never yields an empty name
    (∀ p ∈ d, p.1 ≠ []) →
    runEnv override environ d = .ok (childEnv override environ d)

theorem runReturns : RunReturns := by
  intro override environ d he hd
  have : execError (childEnv override environ d) = none := by
    unfold execError
    rw [List.findSome?_eq_none_iff]
    intro p hp
    unfold childEnv at hp
    rcases mem_fold p _ _ hp with hp | hp
    · exact he p hp
    · rw [List.mem_filter] at hp
      obtain ⟨hm, hf⟩ := hp
      simp only [Bool.and_eq_true, canExec, Bool.not_eq_true'] at hf
      obtain ⟨⟨_, ⟨h61, h0⟩, hv0⟩, _⟩ := hf
      have h1 : p.1.isEmpty = false := by simpa using hd p hm
      have h2 : (p.1.drop 1).contains 61 = false := by
        rw [Bool.eq_false_iff]
        intro h
        have : 61 ∈ p.1 := List.mem_of_mem_drop (i := 1) (by simpa using h)
        rw [List.contains_eq_mem] at h61
        simp [this] at h61
      unfold execveError
      rw [h0, hv0, h1, h2]
      rfl
  unfold runEnv
  rw [this]

end Dotenv.Props
