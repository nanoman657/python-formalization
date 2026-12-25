import UserModels.Dotenv.Props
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
def cliArgs (path action key value quote : Option Str) : List Str :=
  [cps "dotenv"] ++
  (if truthy quote then [cps "-q", quote.getD []] else []) ++
  (if truthy path then [cps "-f", path.getD []] else []) ++
  (if truthy action then
    [action.getD []] ++
    (if truthy key then [key.getD []] ++ (match value with | some v => [v] | none => [])
     else [])
  else [])

def cliPieces (path action key value quote : Option Str) : List (Str × Str) :=
  flagPieces "-q" quote ++ flagPieces "-f" path ++
  (if truthy action then
    [(quoteS (action.getD []), action.getD [])] ++
    (if truthy key then
      [(quoteS (key.getD []), key.getD [])] ++
      (match value with | some v => [valuePiece v] | none => [])
    else [])
  else [])

theorem intercalate_flag (a b c : Str) (l : List Str) :
    List.intercalate [32] (a :: (b ++ [32] ++ c) :: l) = List.intercalate [32] (a :: b :: c :: l) := by
  cases l <;> simp [List.intercalate_cons_cons, List.append_assoc]

/-- For every combination of arguments, a POSIX shell lexer reads the command string back as
exactly those arguments. -/
def CliStringRoundTrip : Prop :=
  ∀ (path action key value quote : Option Str),
    split (getCliString path action key value quote) false true
      = .ok (cliArgs path action key value quote)

theorem cliStringRoundTrip : CliStringRoundTrip := by
  intro path action key value quote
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
  have htok : ∀ p ∈ (cps "dotenv", cps "dotenv") :: cliPieces path action key value quote,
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
    · simp only [List.mem_append, List.mem_singleton] at hp
      rcases hp with rfl | hp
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
  have hs : getCliString path action key value quote =
      List.intercalate [32] (((cps "dotenv", cps "dotenv") ::
        cliPieces path action key value quote).map (·.1)) := by
    have eq : ∀ x : Str, cps "-q " ++ x = cps "-q" ++ [32] ++ x := fun _ => rfl
    have ef : ∀ x : Str, cps "-f " ++ x = cps "-f" ++ [32] ++ x := fun _ => rfl
    unfold getCliString cliWords cliPieces flagPieces
    cases value <;> cases truthy quote <;> cases truthy path <;> cases truthy action <;>
      cases truthy key <;>
      simp [eq, ef, valuePiece, List.intercalate_cons_cons, List.append_assoc]
  have ha : cliArgs path action key value quote =
      ((cps "dotenv", cps "dotenv") :: cliPieces path action key value quote).map (·.2) := by
    unfold cliArgs cliPieces flagPieces
    cases value <;> cases truthy quote <;> cases truthy path <;> cases truthy action <;>
      cases truthy key <;> simp [valuePiece]
  rw [hs, ha]
  exact split_pieces _ _ htok

/-- A shell reads the string back as the arguments given, the empty value included. -/
def CliStringArgs : Prop :=
  ∀ value : Str,
    split (getCliString none (some (cps "set")) (some (cps "k")) (some value) none)
      false true = .ok [cps "dotenv", cps "set", cps "k", value]

theorem cliStringArgs : CliStringArgs :=
  fun value => cliStringRoundTrip none (some (cps "set")) (some (cps "k")) (some value) none

/-! ### `dotenv list --format=export` -/

/-- Whatever the file holds, every line of the export output is an assignment to a shell
variable name with a quoted value. -/
def ExportKeysShellNames : Prop :=
  ∀ values : Env, ∃ ks : List Str, (∀ k ∈ ks, isShellName k = true) ∧
    listOutput .export values = ks.flatMap (fun k =>
      match (values.find k).getD none with
      | some v => cps "export " ++ k ++ 61 :: quoteS v ++ [10]
      | none => [])

theorem exportKeysShellNames : ExportKeysShellNames := by
  intro values
  refine ⟨((values.map (·.1)).mergeSort strLe).filter isShellName, ?_, ?_⟩
  · intro k hk
    exact (List.mem_filter.mp hk).2
  · unfold listOutput
    dsimp only
    generalize (values.map (·.1)).mergeSort strLe = keys
    induction keys with
    | nil => rfl
    | cons k r ih =>
      rw [List.flatMap_cons, ih, List.filter_cons]
      cases h : isShellName k
      · have : listable .export k = false := by
          unfold listable; rw [h]; decide
        cases (values.find k).getD none <;> simp [this]
      · have : listable .export k = true := by
          unfold listable; rw [h]; exact Bool.or_true _
        rw [if_pos rfl, List.flatMap_cons]
        congr 1
        cases (values.find k).getD none with
        | none => rfl
        | some v =>
          simp only [this, if_true]
          rfl

theorem find_some_mem (d : Env) (k v : Str) (h : (d.find k).getD none = some v) :
    ∃ p ∈ d, p.2 = some v := by
  unfold Env.find at h
  cases hf : d.reverse.find? (·.1 == k) with
  | none => simp [hf] at h
  | some p =>
    simp [hf] at h
    exact ⟨p, List.mem_reverse.mp (List.mem_of_find?_eq_some hf), h⟩

theorem alpha_safe (d : Nat) (h : (isAlphaU d || (48 ≤ d && d ≤ 57)) = true) :
    safeChar d = true := by
  simp only [isAlphaU, safeChar, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq,
    beq_iff_eq] at h ⊢
  omega

/-- With harmless non-empty values, the export output is made of harmless characters only. -/
def ListKeysInert : Prop :=
  ∀ (text : Str),
    (∀ p ∈ dotenvValues true [] text, ∀ v, p.2 = some v →
      v ≠ [] ∧ v.all safeChar = true) →
    (listOutput .export (dotenvValues true [] text)).all
      (fun c => safeChar c || c == 32 || c == 10) = true

theorem listKeysInert : ListKeysInert := by
  intro text h
  obtain ⟨ks, hk, he⟩ := exportKeysShellNames (dotenvValues true [] text)
  rw [he, List.all_eq_true]
  intro c hc
  rw [List.mem_flatMap] at hc
  obtain ⟨k, hkm, hc⟩ := hc
  split at hc
  · next v hv =>
    obtain ⟨p, hp, hpv⟩ := find_some_mem _ _ _ hv
    obtain ⟨hne, hsafe⟩ := h p hp v hpv
    have hq : quoteS v = v := by
      have : v.isEmpty = false := by simpa using hne
      simp [quoteS, this, hsafe]
    have safe : ∀ x, safeChar x = true → (safeChar x || x == 32 || x == 10) = true :=
      fun x hx => by simp [hx]
    rw [hq] at hc
    simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hc
    rcases hc with ((hc | hc) | hc | hc) | hc
    · have : ∀ x ∈ cps "export ", (safeChar x || x == 32 || x == 10) = true := by decide
      exact this c hc
    · have hn := hk k hkm
      cases k with
      | nil => cases hc
      | cons a r =>
        simp only [isShellName, Bool.and_eq_true] at hn
        refine safe c (alpha_safe c ?_)
        rcases List.mem_cons.mp hc with rfl | hc
        · simp [hn.1]
        · exact List.all_eq_true.mp hn.2 c hc
    · subst hc; decide
    · exact safe c (List.all_eq_true.mp hsafe c hc)
    · subst hc; decide
  · cases hc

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

/-! ### Bare names and interpolation -/

/-- A name declared without a value does not hide the environment's value. -/
def BareKeepsEnv : Prop :=
  ∀ (environ : Env) (z : Str), environ.find (cps "Z") = some (some z) →
    (dotenvValues true environ (cps "Z\ny=${Z}")).find (cps "y") = some (some z)

theorem bareKeepsEnv : BareKeepsEnv := by
  intro environ z h
  have hp : parsePairs (cps "Z\ny=${Z}") = [(cps "Z", none), (cps "y", some (cps "${Z}"))] := by
    decide
  have hi : interpolate (environ ++ []) (cps "${Z}") = z := by
    rw [List.append_nil]
    have e : cps "${Z}" = 36 :: 123 :: cps "Z" ++ [125] := by decide
    rw [e, interpVar _ _ (by decide), h]
    rfl
  unfold dotenvValues dotenvDict
  rw [if_pos rfl, find_dictOf, hp]
  have hr : resolveVariables true environ
      [(cps "Z", none), (cps "y", some (cps "${Z}"))]
      = [(cps "Z", none), (cps "y", some z)] := by
    unfold resolveVariables
    simp only [List.foldl_cons, List.foldl_nil, resolveStep]
    have hd : dictSet [] (cps "Z") none = [(cps "Z", none)] := by decide
    rw [hd]
    have hf : List.filter (fun p : Str × Option Str => p.2.isSome) [(cps "Z", none)] = [] := by
      decide
    simp only [hf, if_true, hi]
    have : (cps "Z" == cps "y") = false := by decide
    simp [dictSet, this]
  rw [hr]
  have : (cps "Z" == cps "y") = false := by decide
  simp [Env.find, this]

/-! ### `dotenv run` -/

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
