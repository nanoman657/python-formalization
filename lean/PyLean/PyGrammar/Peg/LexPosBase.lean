import PyLean.PyGrammar.Peg.State

/-!
Core token-position invariants for `Lexer/Get.lean` (part 1):
`posLe`, `posLt`, `LocValid`, `TokInv`, `TokBoundary`, `nextcS`, `backup`,
`skipWhile`, `lookahead`, `verifyEndOfNumber`.
-/

namespace PyLean.PyGrammar.Peg

open Lexer

theorem estatem_bind_ok {ε σ α β : Type} {m : EStateM ε σ α} {f : α → EStateM ε σ β}
    {s s1 : σ} {a : α} (h : m s = .ok a s1) :
    EStateM.bind m f s = f a s1 := by
  simp [EStateM.bind, h]

theorem estatem_bind_err {ε σ α β : Type} {m : EStateM ε σ α} {f : α → EStateM ε σ β}
    {s s1 : σ} {e : ε} (h : m s = .error e s1) :
    EStateM.bind m f s = .error e s1 := by
  simp [EStateM.bind, h]

/-- Lexicographic `≤` on `(lineno, colOffset)`. -/
def posLe (l1 c1 l2 c2 : Int) : Prop :=
  l1 < l2 ∨ (l1 = l2 ∧ c1 ≤ c2)

/-- Lexicographic `<` on `(lineno, colOffset)`. -/
def posLt (l1 c1 l2 c2 : Int) : Prop :=
  l1 < l2 ∨ (l1 = l2 ∧ c1 < c2)

theorem posLe_refl (l c : Int) : posLe l c l c := Or.inr ⟨rfl, Int.le_refl _⟩

theorem posLe_trans {l1 c1 l2 c2 l3 c3 : Int}
    (h1 : posLe l1 c1 l2 c2) (h2 : posLe l2 c2 l3 c3) : posLe l1 c1 l3 c3 := by
  rcases h1 with h1 | ⟨rfl, h1⟩ <;> rcases h2 with h2 | ⟨rfl, h2⟩ <;>
    first | exact Or.inl (by omega) | exact Or.inr ⟨rfl, by omega⟩

theorem posLt_imp_le {l1 c1 l2 c2 : Int} (h : posLt l1 c1 l2 c2) : posLe l1 c1 l2 c2 := by
  rcases h with h | ⟨rfl, h⟩
  · exact Or.inl h
  · exact Or.inr ⟨rfl, by omega⟩

theorem posLe_lt_trans {l1 c1 l2 c2 l3 c3 : Int}
    (h1 : posLe l1 c1 l2 c2) (h2 : posLt l2 c2 l3 c3) : posLt l1 c1 l3 c3 := by
  rcases h1 with h1 | ⟨rfl, h1⟩ <;> rcases h2 with h2 | ⟨rfl, h2⟩ <;>
    first | exact Or.inl (by omega) | exact Or.inr ⟨rfl, by omega⟩

theorem posLt_le_trans {l1 c1 l2 c2 l3 c3 : Int}
    (h1 : posLt l1 c1 l2 c2) (h2 : posLe l2 c2 l3 c3) : posLt l1 c1 l3 c3 := by
  rcases h1 with h1 | ⟨rfl, h1⟩ <;> rcases h2 with h2 | ⟨rfl, h2⟩ <;>
    first | exact Or.inl (by omega) | exact Or.inr ⟨rfl, by omega⟩

/-- Strong location validity: non-negative start and `start ≤ end`. -/
def LocValid (l : Loc) : Prop :=
  0 ≤ l.lineno ∧ 0 ≤ l.colOffset ∧ posLe l.lineno l.colOffset l.endLineno l.endColOffset

/-- Location of a `LexTok`. -/
def lexTokLoc (t : LexTok) : Loc := ⟨t.lineno, t.colOffset, t.endLineno, t.endColOffset⟩

/-- Non-whitespace token kind (matching `lastNonWhitespaceToken`). -/
def isNonWs (ty : Nat) : Bool :=
  ty != TokKind.ENDMARKER.num && (ty < TokKind.NEWLINE.num || ty > TokKind.DEDENT.num)

/-- Non-whitespace tokens whose span is strictly positive (`start < end`). -/
def isStrictWidth (ty : Nat) : Bool :=
  isNonWs ty && ty != TokKind.FSTRING_MIDDLE.num && ty != TokKind.TSTRING_MIDDLE.num

/-- Input byte array is either empty or ends with `\n` (`10`). -/
def EndsNL (src : Array Nat) : Prop :=
  src.size = 0 ∨ src.getD (src.size - 1) 0 = 10

/-- A thrown `Ret` that is strictly an error or fuel exhaustion. -/
def ErrOnly (r : Ret) : Prop :=
  r.fuelOut = true ∨ r.type = TokKind.ERRORTOKEN.num

private theorem list_mem_takeWhile_ne0 (s : List Nat) :
    ∀ x ∈ s.takeWhile (· != 0), x ≠ 0 := by
  induction s with
  | nil => intro x hx; cases hx
  | cons a t ih =>
    intro x hx
    simp only [List.takeWhile] at hx
    split at hx
    · rename_i hne
      simp only [List.mem_cons] at hx
      rcases hx with rfl | hx
      · simpa using hne
      · exact ih x hx
    · cases hx

private theorem translateNewlines_go_nl :
    ∀ (s : List Nat) (skip : Bool) (c : Nat) (acc : List Nat),
      (∀ x ∈ s, x ≠ 0) →
      ((skip = true → acc.head? = some 10) ∧ (c = 10 → acc.head? = some 10) ∧
       (c = 0 → acc = [] ∨ acc.head? = some 10)) →
      let r := translateNewlines.go false s skip c acc
      (r.2 = 10 → r.1.head? = some 10) ∧ (r.2 = 0 → r.1 = [] ∨ r.1.head? = some 10)
  | [], skip, c, acc, _, hacc => by
    simp only [translateNewlines.go]
    exact ⟨hacc.2.1, hacc.2.2⟩
  | c0 :: rest, skip, c, acc, hnz, hacc => by
    unfold translateNewlines.go
    have hc0 : c0 ≠ 0 := hnz c0 (by simp)
    have hrest : ∀ x ∈ rest, x ≠ 0 := fun x hx => hnz x (by simp [hx])
    by_cases h1 : (skip && c0 == 10) = true
    · simp only [h1, ↓reduceIte]
      have hskip : skip = true := (Bool.and_eq_true_iff.mp h1).1
      cases rest with
      | nil =>
        dsimp only
        exact ⟨fun h => absurd h (by decide), fun _ => Or.inr (hacc.1 hskip)⟩
      | cons c1 rest' =>
        have hc1 : c1 ≠ 0 := hrest c1 (by simp)
        have hrest' : ∀ x ∈ rest', x ≠ 0 := fun x hx => hrest x (by simp [hx])
        by_cases h2 : (!false && c1 == 13) = true
        · simp only [h2, ↓reduceIte]
          exact translateNewlines_go_nl rest' true 10 (10 :: acc) hrest'
            ⟨fun _ => rfl, fun _ => rfl, fun h => absurd h (by decide)⟩
        · simp only [h2, Bool.false_eq_true, ↓reduceIte]
          exact translateNewlines_go_nl rest' false c1 (c1 :: acc) hrest'
            ⟨fun h => Bool.noConfusion h, fun h => by subst h; rfl, fun h => absurd h hc1⟩
    · simp only [h1, Bool.false_eq_true, ↓reduceIte]
      by_cases h2 : (!false && c0 == 13) = true
      · simp only [h2, ↓reduceIte]
        exact translateNewlines_go_nl rest true 10 (10 :: acc) hrest
          ⟨fun _ => rfl, fun _ => rfl, fun h => absurd h (by decide)⟩
      · simp only [h2, Bool.false_eq_true, ↓reduceIte]
        exact translateNewlines_go_nl rest false c0 (c0 :: acc) hrest
          ⟨fun h => Bool.noConfusion h, fun h => by subst h; rfl, fun h => absurd h hc0⟩

theorem translateNewlines_endsNL (src : List Nat) :
    EndsNL (translateNewlines src true false).toArray := by
  unfold translateNewlines EndsNL
  have hgo := translateNewlines_go_nl (src.takeWhile (· != 0)) false 0 []
    (list_mem_takeWhile_ne0 src)
    ⟨fun h => Bool.noConfusion h, fun h => absurd h (by decide), fun _ => Or.inl rfl⟩
  dsimp only at hgo
  generalize hr : translateNewlines.go false (src.takeWhile (· != 0)) false 0 [] = r at hgo ⊢
  obtain ⟨acc, c⟩ := r
  dsimp only at hgo ⊢
  have hhead : (if (true && c != 10 && c != 0) = true then 10 :: acc else acc) = [] ∨
      (if (true && c != 10 && c != 0) = true then 10 :: acc else acc).head? = some 10 := by
    by_cases hcond : (true && c != 10 && c != 0) = true
    · simp only [hcond, ↓reduceIte]; exact Or.inr rfl
    · simp only [hcond, Bool.false_eq_true, ↓reduceIte]
      by_cases hc10 : c = 10
      · exact Or.inr (hgo.1 hc10)
      · by_cases hc0 : c = 0
        · exact hgo.2 hc0
        · exfalso; apply hcond; simp [hc10, hc0]
  generalize hxs : (if (true && c != 10 && c != 0) = true then 10 :: acc else acc) = xs at hhead ⊢
  cases xs with
  | nil => left; simp
  | cons a t =>
    right
    rcases hhead with h | h
    · cases h
    · simp only [List.head?_cons, Option.some.injEq] at h
      subst h
      have hlen : (10 :: t).reverse.length = t.reverse.length + 1 := by simp
      have h1 : (10 :: t).reverse.toArray.size - 1 = t.reverse.length := by simp
      rw [h1, List.reverse_cons]
      simp [Array.getD]

/-- Core `TokState` invariant. Position arithmetic is tracked whenever `s.done = E_OK`. -/
structure TokInv (s : TokState) : Prop where
  endsNL : EndsNL s.src
  noExtra : s.extraTokens = false
  noTypeComments : s.typeComments = false
  noReadline : s.readline = false
  noPrompt : s.prompt = false
  linenoNN : 0 ≤ s.lineno
  ok : s.done = E_OK →
    s.cur ≤ s.inp ∧ s.inp ≤ s.src.size ∧ s.lineStart ≤ s.cur ∧ s.colOffset ≤ 2147483647 ∧
    (s.inp > 0 → s.src.getD (s.inp - 1) 0 = 10) ∧
    ((s.lineno = 0 ∧ s.cur = 0 ∧ s.inp = 0 ∧ s.lineStart = 0 ∧ s.colOffset = -1) ∨
     (1 ≤ s.lineno ∧ s.colOffset = (s.cur : Int) - (s.lineStart : Int)))

/-- Mode-stack invariant: every pushed f-string mode has `quoteSize ≥ 1` and `quote ≠ 10`,
all modes below the top have `fstringMode = false`, and the bottom normal mode has `fstringMode = false`. -/
def ModesInv (s : TokState) : Prop :=
  s.modes.length = s.modeIndex + 1 ∧
  (∀ m ∈ s.modes.dropLast, 1 ≤ m.quoteSize ∧ m.quote ≠ 10) ∧
  (∀ m ∈ s.modes.drop 1, m.fstringMode = false) ∧
  (s.modeIndex = 0 → s.mode.fstringMode = false)

theorem ModesInv.of_eq {s s' : TokState} (h : ModesInv s)
    (hm : s'.modes = s.modes) (hi : s'.modeIndex = s.modeIndex) : ModesInv s' := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨by rw [hm, hi]; exact h1, by rw [hm]; exact h2, by rw [hm]; exact h3, ?_⟩
  intro hi0; unfold TokState.mode; rw [hm]; exact h4 (by omega)

theorem ModesInv.head_fstr {s : TokState} (h : ModesInv s) (hf : s.mode.fstringMode = true) :
    s.modeIndex > 0 ∧ 1 ≤ s.mode.quoteSize ∧ s.mode.quote ≠ 10 := by
  obtain ⟨hlen, hdl, _, h0⟩ := h
  have hpos : s.modeIndex > 0 := by
    by_cases hmi : s.modeIndex = 0
    · exact absurd hf (by rw [h0 hmi]; decide)
    · omega
  cases hms : s.modes with
  | nil => rw [hms] at hlen; simp at hlen
  | cons m rest =>
    cases rest with
    | nil => rw [hms] at hlen; simp at hlen; omega
    | cons m2 rest2 =>
      have hmem : m ∈ s.modes.dropLast := by rw [hms]; simp [List.dropLast]
      have hm_eq : s.mode = m := by unfold TokState.mode; rw [hms]; rfl
      rw [hm_eq]
      exact ⟨hpos, hdl m hmem⟩

theorem ModesInv.pushMode {s : TokState} (h : ModesInv s) (hnot : s.mode.fstringMode = false)
    (m : Mode) (hq : 1 ≤ m.quoteSize) (h10 : m.quote ≠ 10) :
    ModesInv { s with modes := m :: s.modes, modeIndex := s.modeIndex + 1 } := by
  obtain ⟨hlen, hdl, hdrop, _⟩ := h
  refine ⟨by simp [hlen], ?_, ?_, fun h => by dsimp only at h; omega⟩
  · intro x hx
    cases hms : s.modes with
    | nil => rw [hms] at hlen; simp at hlen
    | cons a rest =>
      rw [hms] at hx hdl
      simp only [List.dropLast, List.mem_cons] at hx
      rcases hx with rfl | hx
      · exact ⟨hq, h10⟩
      · exact hdl x hx
  · intro x hx
    simp only [List.drop_succ_cons, List.drop_zero] at hx
    cases hms : s.modes with
    | nil => rw [hms] at hlen; simp at hlen
    | cons a rest =>
      rw [hms] at hx hdrop
      simp only [List.mem_cons] at hx
      rcases hx with rfl | hx
      · unfold TokState.mode at hnot; rw [hms] at hnot; exact hnot
      · exact hdrop x (by simpa using hx)

theorem ModesInv.popMode {s : TokState} (h : ModesInv s) (hpos : s.modeIndex > 0) :
    let s' := { s with modes := s.modes.drop 1, modeIndex := s.modeIndex - 1 }
    ModesInv s' ∧ s'.mode.fstringMode = false := by
  obtain ⟨hlen, hdl, hdrop, _⟩ := h
  cases hms : s.modes with
  | nil => rw [hms] at hlen; simp at hlen
  | cons a rest =>
    cases rest with
    | nil => rw [hms] at hlen; simp at hlen; omega
    | cons b rest2 =>
      dsimp only
      have hb : b.fstringMode = false := hdrop b (by rw [hms]; simp)
      refine ⟨⟨by rw [hms] at hlen; simp at hlen ⊢; omega, ?_, ?_, fun _ => by
        unfold TokState.mode; simpa using hb⟩, by
        unfold TokState.mode; simpa using hb⟩
      · intro x hx
        rw [hms] at hdl
        simp only [List.drop_succ_cons, List.drop_zero] at hx
        exact hdl x (by simp [List.dropLast, hx])
      · intro x hx
        rw [hms] at hdrop
        simp only [List.drop_succ_cons, List.drop_zero] at hx
        exact hdrop x (by simp [hx])

theorem ModesInv.setMode {s : TokState} (h : ModesInv s) (f : Mode → Mode)
    (hq : (f s.mode).quoteSize = s.mode.quoteSize)
    (h10 : (f s.mode).quote = s.mode.quote)
    (h0 : s.modeIndex = 0 → (f s.mode).fstringMode = false) :
    ModesInv (s.setMode f) := by
  obtain ⟨hlen, hdl, hdrop, _⟩ := h
  unfold TokState.setMode
  cases hms : s.modes with
  | nil => rw [hms] at hlen; simp at hlen
  | cons a rest =>
    have hma : s.mode = a := by unfold TokState.mode; rw [hms]; rfl
    rw [hma] at hq h10 h0
    dsimp only
    refine ⟨by rw [hms] at hlen; simpa using hlen, ?_, ?_, fun hi0 => by
      unfold TokState.mode; simpa using h0 hi0⟩
    · intro x hx
      cases rest with
      | nil => simp [List.dropLast] at hx
      | cons b rest2 =>
        rw [hms] at hdl
        simp only [List.dropLast, List.mem_cons] at hx
        rcases hx with rfl | hx
        · have ha := hdl a (by simp [List.dropLast])
          rw [hq, h10]; exact ha
        · exact hdl x (by simp [List.dropLast, hx])
    · intro x hx
      rw [hms] at hdrop
      simp only [List.drop_succ_cons, List.drop_zero] at hx
      exact hdrop x (by simpa using hx)

/-- Safe `done` invariant: never `E_INTERACT_STOP`, and `E_EOF` implies `cur = inp`. -/
def DoneSafe (s : TokState) : Prop :=
  s.done ≠ E_INTERACT_STOP ∧ (s.done = E_EOF → s.cur = s.inp)

/-- Boundary invariant between tokens: `TokInv`, `ModesInv`, `DoneSafe`, and `fstringMode → done = E_OK → cur < inp ∧ 1 ≤ lineno`. -/
def TokBoundary (s : TokState) : Prop :=
  TokInv s ∧ ModesInv s ∧ DoneSafe s ∧ (s.mode.fstringMode = true → s.done = E_OK → s.cur < s.inp ∧ 1 ≤ s.lineno)

/-- Valid non-error token emission from entry state `s0`. -/
def EmitOk (s0 : TokState) (r : Ret) (s' : TokState) : Prop :=
  r.fuelOut = false → r.type ≠ TokKind.ERRORTOKEN.num → s'.decodingErred = false →
    TokBoundary s' ∧
    posLe s0.lineno s0.colOffset s'.lineno s'.colOffset ∧
    r.typeCols = none ∧
    (r.type = TokKind.ENDMARKER.num → s'.done = E_EOF) ∧
    (isNonWs r.type = true →
      let lt := tokenSetup s' r
      LocValid (lexTokLoc lt) ∧
      posLe s0.lineno s0.colOffset lt.lineno lt.colOffset ∧
      lt.endLineno = s'.lineno ∧ lt.endColOffset = s'.colOffset ∧
      (isStrictWidth r.type = true → posLt lt.lineno lt.colOffset lt.endLineno lt.endColOffset))

theorem EmitOk.mono {s0 s1 : TokState} {r : Ret} {s' : TokState}
    (hle : posLe s0.lineno s0.colOffset s1.lineno s1.colOffset)
    (h : EmitOk s1 r s') : EmitOk s0 r s' := by
  intro hf ht hd
  obtain ⟨hb, hle', htc, hend, hnw⟩ := h hf ht hd
  refine ⟨hb, posLe_trans hle hle', htc, hend, fun hnw' => ?_⟩
  obtain ⟨hlv, hpos, hel, hec, hsw⟩ := hnw hnw'
  exact ⟨hlv, posLe_trans hle hpos, hel, hec, hsw⟩

theorem emitOk_errOnly (s0 : TokState) {r : Ret} (s' : TokState) (h : ErrOnly r) :
    EmitOk s0 r s' := by
  intro hf ht _
  rcases h with h | h <;> simp_all

theorem emitOk_ws {s0 s' : TokState} {ty : Nat} (hb : TokBoundary s')
    (hle : posLe s0.lineno s0.colOffset s'.lineno s'.colOffset)
    (hws : isNonWs ty = false) (hend : ty = TokKind.ENDMARKER.num → s'.done = E_EOF)
    (pStart pEnd : Option Nat) :
    EmitOk s0 { type := ty, pStart, pEnd } s' := by
  intro _ _ _
  exact ⟨hb, hle, rfl, hend, fun h => by simp [hws] at h⟩

theorem emitOk_sameLine {s0 s' : TokState} {ty a b : Nat}
    (hb : TokBoundary s')
    (hle0 : posLe s0.lineno s0.colOffset s'.lineno s'.startingColOffset)
    (hl1 : 1 ≤ s'.lineno) (hcol0 : 0 ≤ s'.startingColOffset)
    (hspan : s'.startingColOffset < s'.colOffset)
    (hnotStr : isStringLit ty = false) (hneEnd : ty ≠ TokKind.ENDMARKER.num) :
    EmitOk s0 { type := ty, pStart := some a, pEnd := some b } s' := by
  intro _ _ _
  have hle_end : posLe s0.lineno s0.colOffset s'.lineno s'.colOffset :=
    posLe_trans hle0 (Or.inr ⟨rfl, by omega⟩)
  refine ⟨hb, hle_end, rfl, fun he => absurd he hneEnd, fun _ => ?_⟩
  have hts : tokenSetup s' { type := ty, pStart := some a, pEnd := some b } =
      { level := s'.level, lineno := s'.lineno, endLineno := s'.lineno,
        colOffset := s'.startingColOffset, endColOffset := s'.colOffset,
        start := some a, end_ := some b, metadata := s'.metadata } := by
    simp [tokenSetup, hnotStr]
  rw [hts]
  refine ⟨?_, hle0, rfl, rfl, fun _ => Or.inr ⟨rfl, hspan⟩⟩
  simp only [LocValid, lexTokLoc]
  exact ⟨by omega, hcol0, Or.inr ⟨rfl, by omega⟩⟩

theorem emitOk_str {s0 s' : TokState} {ty a b : Nat}
    (hb : TokBoundary s')
    (hle0 : posLe s0.lineno s0.colOffset s'.firstLineno s'.startingColOffset)
    (hl1 : 1 ≤ s'.firstLineno) (hcol0 : 0 ≤ s'.startingColOffset)
    (hspan : posLe s'.firstLineno s'.startingColOffset s'.lineno s'.colOffset)
    (hstrict : isStrictWidth ty = true → posLt s'.firstLineno s'.startingColOffset s'.lineno s'.colOffset)
    (hisStr : isStringLit ty = true) :
    EmitOk s0 { type := ty, pStart := some a, pEnd := some b } s' := by
  intro _ _ _
  have hneEnd : ty ≠ TokKind.ENDMARKER.num := by
    intro h; subst h; simp [isStringLit, TokKind.num] at hisStr
  refine ⟨hb, posLe_trans hle0 hspan, rfl, fun he => absurd he hneEnd, fun _ => ?_⟩
  have hts : tokenSetup s' { type := ty, pStart := some a, pEnd := some b } =
      { level := s'.level, lineno := s'.firstLineno, endLineno := s'.lineno,
        colOffset := s'.startingColOffset, endColOffset := s'.colOffset,
        start := some a, end_ := some b, metadata := s'.metadata } := by
    simp [tokenSetup, hisStr]
  rw [hts]
  refine ⟨?_, hle0, rfl, rfl, hstrict⟩
  simp only [LocValid, lexTokLoc]
  exact ⟨by omega, hcol0, hspan⟩

private theorem findEnd_some (s : TokState) :
    ∀ f i e, underflow.findEnd s s.src.size f i = some e →
      i < e ∧ e ≤ s.src.size ∧ s.src.getD (e - 1) 0 = 10 := by
  intro f
  induction f with
  | zero => intro i e h; cases h
  | succ f ih =>
    intro i e h
    unfold underflow.findEnd at h
    split at h
    · cases h
    · split at h
      · rename_i hlt h10
        injection h with he; subst he
        exact ⟨Nat.lt_succ_self i, by omega, by simpa using h10⟩
      · obtain ⟨h1, h2, h3⟩ := ih (i + 1) e h
        exact ⟨by omega, h2, h3⟩

private theorem findEnd_none (s : TokState) (hend : EndsNL s.src) :
    ∀ f i, i + f > s.src.size → underflow.findEnd s s.src.size f i = none → i ≥ s.src.size := by
  intro f
  induction f with
  | zero => intro i h _; omega
  | succ f ih =>
    intro i h hnone
    by_cases hge : i ≥ s.src.size
    · exact hge
    · unfold underflow.findEnd at hnone
      simp only [hge, ↓reduceIte] at hnone
      split at hnone
      · cases hnone
      · rename_i h10
        have hge' := ih (i + 1) (by omega) hnone
        have hi : i = s.src.size - 1 := by omega
        rcases hend with h0 | hlast
        · omega
        · rw [hi] at h10
          exact absurd (by simp [hlast]) h10

theorem TokInv.with_done_ne {s : TokState} (h : TokInv s) {d : Nat} (hd : d ≠ E_OK) :
    TokInv { s with done := d } :=
  ⟨h.endsNL, h.noExtra, h.noTypeComments, h.noReadline, h.noPrompt, h.linenoNN,
   fun hok => absurd hok hd⟩

private theorem ne_eok_eof : E_EOF ≠ E_OK := by decide
private theorem ne_eok_col : E_COLUMNOVERFLOW ≠ E_OK := by decide
private theorem ne_eok_err : E_ERROR ≠ E_OK := by decide

theorem underflow_spec {s : TokState} (h : TokInv s) (hd : s.done = E_OK) (hce : s.cur = s.inp) :
    let (rc, s') := underflow s
    (rc = false ∧ s' = { s with done := E_EOF }) ∨
    (rc = true ∧ TokInv s' ∧ s'.done = E_OK ∧
      s'.src = s.src ∧ s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
      s'.lineno = s.lineno + 1 ∧ s'.lineStart = s.cur ∧ s'.cur = s.cur ∧
      s'.cur < s'.inp ∧ s'.colOffset = 0 ∧
      s'.firstLineno = s.firstLineno ∧ s'.startingColOffset = s.startingColOffset) := by
  obtain ⟨_, hinp, _, _, _, _⟩ := h.ok hd
  unfold underflow; dsimp only
  cases hf : underflow.findEnd s s.src.size (s.src.size - s.inp + 1) s.inp with
  | none =>
    have hge := findEnd_none s h.endsNL (s.src.size - s.inp + 1) s.inp (by omega) hf
    simp only [hge, ↓reduceIte, h.noReadline, Bool.false_eq_true]
    exact Or.inl ⟨trivial, trivial⟩
  | some e =>
    obtain ⟨hlt, hle, h10⟩ := findEnd_some s (s.src.size - s.inp + 1) s.inp e hf
    simp only [h.noReadline, Bool.false_eq_true, ↓reduceIte]
    right
    cases hs : s.start
    · simp only [Option.isNone_none, ↓reduceIte]
      refine ⟨trivial, ?_, hd, trivial, trivial, trivial, trivial, trivial, trivial, by omega, trivial, trivial, trivial⟩
      exact ⟨h.endsNL, h.noExtra, h.noTypeComments, rfl, h.noPrompt,
        by dsimp only; have := h.linenoNN; omega,
        fun _ => by dsimp only; exact ⟨by omega, hle, Nat.le_refl _, by omega, fun _ => h10,
          Or.inr ⟨by have := h.linenoNN; omega, by omega⟩⟩⟩
    · simp only [Option.isNone_some, Bool.false_eq_true, ↓reduceIte]
      refine ⟨trivial, ?_, hd, trivial, trivial, trivial, trivial, trivial, trivial, by omega, trivial, trivial, trivial⟩
      exact ⟨h.endsNL, h.noExtra, h.noTypeComments, h.noReadline, h.noPrompt,
        by dsimp only; have := h.linenoNN; omega,
        fun _ => by dsimp only; exact ⟨by omega, hle, Nat.le_refl _, by omega, fun _ => h10,
          Or.inr ⟨by have := h.linenoNN; omega, by omega⟩⟩⟩

theorem nextcFast_spec {s : TokState} (h : TokInv s) (hd : s.done = E_OK) (hlt : s.cur < s.inp) :
    let (c, s') := nextcFast s
    (c = EOF ∧ s' = { s with done := E_COLUMNOVERFLOW }) ∨
    (c ≠ EOF ∧ c = (s.at s.cur : Int) ∧ TokInv s' ∧ s'.done = E_OK ∧
      s'.src = s.src ∧ s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
      s'.lineno = s.lineno ∧ s'.lineStart = s.lineStart ∧ s'.inp = s.inp ∧
      s'.cur = s.cur + 1 ∧ s'.colOffset = s.colOffset + 1 ∧
      1 ≤ s'.lineno ∧ s'.lineStart < s'.cur ∧
      s'.firstLineno = s.firstLineno ∧ s'.startingColOffset = s.startingColOffset ∧
      (c ≠ 10 → s'.cur < s'.inp)) := by
  obtain ⟨_, hinp, hls, _, hnl, hpos⟩ := h.ok hd
  have hp : 1 ≤ s.lineno ∧ s.colOffset = (s.cur : Int) - (s.lineStart : Int) := by
    rcases hpos with ⟨_, _, hi, _⟩ | hp
    · omega
    · exact hp
  unfold nextcFast
  by_cases hov : s.colOffset.toNat ≥ 2147483647
  · simp only [hov, ↓reduceIte]
    exact Or.inl ⟨trivial, trivial⟩
  · simp only [hov, ↓reduceIte]
    right
    have hc_ne : (s.at s.cur : Int) ≠ EOF := by unfold EOF; omega
    have hinv' : TokInv { s with colOffset := s.colOffset + 1, cur := s.cur + 1 } :=
      ⟨h.endsNL, h.noExtra, h.noTypeComments, h.noReadline, h.noPrompt, h.linenoNN,
       fun _ => by dsimp only; exact ⟨by omega, hinp, by omega, by omega, hnl, Or.inr ⟨hp.1, by omega⟩⟩⟩
    refine ⟨hc_ne, trivial, hinv', hd, trivial, trivial, trivial, trivial, trivial, trivial,
      trivial, trivial, hp.1, by omega, trivial, trivial, fun hne10 => ?_⟩
    by_cases hlt' : s.cur + 1 < s.inp
    · exact hlt'
    · exfalso
      have heq : s.cur = s.inp - 1 := by omega
      have h10 := hnl (by omega)
      have hget : s.at s.cur = 10 := by
        unfold TokState.at
        simpa [heq] using h10
      exact hne10 (by omega)

theorem nextcS_spec {s : TokState} (h : TokInv s) :
    let (c, s') := nextcS s
    TokInv s' ∧ posLe s.lineno s.colOffset s'.lineno s'.colOffset ∧
    s'.src = s.src ∧ s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
    s'.firstLineno = s.firstLineno ∧ s'.startingColOffset = s.startingColOffset ∧
    (s'.done = E_OK → s.done = E_OK) ∧
    (c = EOF → s'.done ≠ E_OK) ∧
    (s'.done = E_OK →
      c ≠ EOF ∧ 1 ≤ s'.lineno ∧ s'.lineStart < s'.cur ∧
      posLt s.lineno s.colOffset s'.lineno s'.colOffset ∧
      (s.cur < s.inp →
        s'.lineno = s.lineno ∧ s'.lineStart = s.lineStart ∧ s'.inp = s.inp ∧
        s'.cur = s.cur + 1 ∧ s'.colOffset = s.colOffset + 1) ∧
      (c ≠ 10 → s'.cur < s'.inp)) := by
  unfold nextcS
  by_cases hd : s.done = E_OK
  · by_cases hci : (s.cur != s.inp) = true
    · simp only [hci, ↓reduceIte]
      have hlt : s.cur < s.inp := by have := (h.ok hd).1; simp at hci; omega
      have hnf := nextcFast_spec h hd hlt
      generalize hnf_eq : nextcFast s = r at hnf ⊢
      obtain ⟨c, s'⟩ := r
      dsimp only at hnf ⊢
      rcases hnf with ⟨rfl, rfl⟩ | ⟨hne, _, hinv', hd', hsrc, hmd, hmi, hln, hls, hinp, hcur, hcol, h1, hlsc, hfl, hsc, h10⟩
      · exact ⟨h.with_done_ne ne_eok_col, posLe_refl _ _, rfl, rfl, rfl, rfl, rfl,
          fun _ => hd, fun _ => ne_eok_col, fun hok => absurd hok ne_eok_col⟩
      · exact ⟨hinv', Or.inr ⟨hln.symm, by omega⟩, hsrc, hmd, hmi, hfl, hsc,
          fun _ => hd, fun he => absurd he hne,
          fun _ => ⟨hne, h1, hlsc, Or.inr ⟨hln.symm, by omega⟩,
            fun _ => ⟨hln, hls, hinp, hcur, hcol⟩, h10⟩⟩
    · simp only [hci, ↓reduceIte, hd, bne_self_eq_false, Bool.false_eq_true]
      have hce : s.cur = s.inp := by
        by_cases hne : s.cur = s.inp
        · exact hne
        · exact absurd (bne_iff_ne.mpr hne) hci
      have hu := underflow_spec h hd hce
      generalize hu_eq : underflow s = r at hu ⊢
      obtain ⟨rc, s1⟩ := r
      dsimp only at hu ⊢
      rcases hu with ⟨rfl, rfl⟩ | ⟨rfl, hinv1, hd1, hsrc1, hmd1, hmi1, hln1, hls1, hcur1, hlt1, hcol1, hfl1, hsc1⟩
      · simp only [Bool.not_false, ↓reduceIte]
        have heq : { s with done := E_EOF, cur := s.inp } = { s with done := E_EOF } := by
          cases s; simp at hce; subst hce; rfl
        rw [heq]
        exact ⟨h.with_done_ne ne_eok_eof, posLe_refl _ _, trivial, trivial, trivial, trivial, trivial,
          fun _ => trivial, fun _ => ne_eok_eof, fun hok => absurd hok ne_eok_eof⟩
      · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
        have hls_eq : { s1 with lineStart := s1.cur } = s1 := by
          cases s1; simp at hls1 hcur1; rw [hls1, hcur1]
        rw [hls_eq]
        split
        · unfold syntaxErrorRange; dsimp only
          have hne_err : (s1.done == E_ERROR) = false := by
            rw [hd1]; decide
          simp only [hne_err, Bool.false_eq_true, ↓reduceIte]
          exact ⟨⟨hinv1.endsNL, hinv1.noExtra, hinv1.noTypeComments, hinv1.noReadline,
            hinv1.noPrompt, hinv1.linenoNN, fun hok => absurd hok ne_eok_err⟩,
            Or.inl (by omega), hsrc1, hmd1, hmi1, hfl1, hsc1,
            fun hok => absurd hok ne_eok_err, fun _ => ne_eok_err, fun hok => absurd hok ne_eok_err⟩
        · have hnf := nextcFast_spec hinv1 hd1 hlt1
          generalize hnf_eq : nextcFast s1 = r2 at hnf ⊢
          obtain ⟨c, s'⟩ := r2
          dsimp only at hnf ⊢
          rcases hnf with ⟨rfl, rfl⟩ | ⟨hne, _, hinv', hd', hsrc', hmd', hmi', hln', hls', hinp', hcur', hcol', h1', hlsc', hfl', hsc', h10'⟩
          · exact ⟨hinv1.with_done_ne ne_eok_col, Or.inl (by dsimp only; omega), hsrc1, hmd1, hmi1, hfl1, hsc1,
              fun hok => absurd hok ne_eok_col, fun _ => ne_eok_col, fun hok => absurd hok ne_eok_col⟩
          · exact ⟨hinv', Or.inl (by omega), by rw [hsrc', hsrc1], by rw [hmd', hmd1],
              by rw [hmi', hmi1], by rw [hfl', hfl1], by rw [hsc', hsc1],
              fun _ => trivial, fun he => absurd he hne,
              fun _ => ⟨hne, h1', hlsc', Or.inl (by omega),
                fun hlt => absurd hlt (by omega), h10'⟩⟩
  · by_cases hci : (s.cur != s.inp) = true
    · simp only [hci, ↓reduceIte]
      unfold nextcFast
      by_cases hov : s.colOffset.toNat ≥ 2147483647
      · simp only [hov, ↓reduceIte]
        exact ⟨h.with_done_ne ne_eok_col, posLe_refl _ _, trivial, trivial, trivial, trivial, trivial,
          fun hok => absurd hok ne_eok_col, fun _ => ne_eok_col, fun hok => absurd hok ne_eok_col⟩
      · simp only [hov, ↓reduceIte]
        exact ⟨⟨h.endsNL, h.noExtra, h.noTypeComments, h.noReadline, h.noPrompt, h.linenoNN,
          fun hok => absurd hok hd⟩, Or.inr ⟨rfl, by omega⟩, trivial, trivial, trivial, trivial, trivial,
          fun hok => absurd hok hd, fun _ => hd, fun hok => absurd hok hd⟩
    · have hne_d : (s.done != E_OK) = true := bne_iff_ne.mpr hd
      simp only [hci, Bool.false_eq_true, ↓reduceIte, hne_d]
      exact ⟨h, posLe_refl _ _, trivial, trivial, trivial, trivial, trivial,
        fun hok => absurd hok hd, fun _ => hd, fun hok => absurd hok hd⟩

theorem nextcS_doneSafe {s : TokState} (h : TokInv s) (hd : DoneSafe s) :
    let (c, s') := nextcS s
    DoneSafe s' ∧ (c ≠ EOF → s'.done ≠ E_EOF) := by
  unfold nextcS
  by_cases hci : (s.cur != s.inp) = true
  · simp only [hci, ↓reduceIte]
    have hne_ci : s.cur ≠ s.inp := by simpa using hci
    have hne_eof : s.done ≠ E_EOF := fun he => hne_ci (hd.2 he)
    unfold nextcFast
    by_cases hov : s.colOffset.toNat ≥ 2147483647
    · simp only [hov, ↓reduceIte]
      exact ⟨⟨by dsimp only; decide, fun he => absurd he (by dsimp only; decide)⟩, fun h => absurd rfl h⟩
    · simp only [hov, ↓reduceIte]
      exact ⟨⟨hd.1, fun he => absurd he hne_eof⟩, fun _ => hne_eof⟩
  · simp only [hci, Bool.false_eq_true, ↓reduceIte]
    have hce : s.cur = s.inp := by
      by_cases hne : s.cur = s.inp; exact hne
      exact absurd (bne_iff_ne.mpr hne) hci
    by_cases hok : s.done = E_OK
    · simp only [hok, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
      have hu := underflow_spec h hok hce
      generalize hur : underflow s = ur at hu ⊢
      obtain ⟨rc, s1⟩ := ur
      dsimp only at hu ⊢
      rcases hu with ⟨rfl, rfl⟩ | ⟨rfl, _, hd1, _, _, _, _, _, _, _, _, _, _⟩
      · simp only [Bool.not_false, ↓reduceIte]
        exact ⟨⟨by dsimp only; decide, fun _ => rfl⟩, fun h => absurd rfl h⟩
      · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
        split
        · unfold syntaxErrorRange; dsimp only
          have hne_err : (s1.done == E_ERROR) = false := by rw [hd1]; decide
          simp only [hne_err, Bool.false_eq_true, ↓reduceIte]
          exact ⟨⟨by dsimp only; decide, fun he => absurd he (by dsimp only; decide)⟩, fun h => absurd rfl h⟩
        · unfold nextcFast
          split
          · exact ⟨⟨by dsimp only; decide, fun he => absurd he (by dsimp only; decide)⟩, fun h => absurd rfl h⟩
          · exact ⟨⟨by dsimp only; rw [hd1]; decide, fun he => absurd (hd1.symm.trans he) (by decide)⟩,
              fun _ => by dsimp only; rw [hd1]; decide⟩
    · have hnd : (s.done != E_OK) = true := bne_iff_ne.mpr hok
      simp only [hnd, ↓reduceIte]
      exact ⟨hd, fun h => absurd rfl h⟩

/-- State after `backup c s`. -/
def backupState (c : Int) (s : TokState) : TokState :=
  if c != EOF then { s with cur := s.cur - 1, colOffset := s.colOffset - 1 } else s

theorem backup_eq (c : Int) (s : TokState) :
    backup c s = .ok () (backupState c s) := by
  unfold backup backupState
  simp only [modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]

theorem backupState_spec {s : TokState} (h : TokInv s) (c : Int)
    (hstep : c ≠ EOF → s.done = E_OK → s.lineStart < s.cur) :
    let s' := backupState c s
    TokInv s' ∧ s'.done = s.done ∧ s'.lineno = s.lineno ∧
    s'.lineStart = s.lineStart ∧ s'.inp = s.inp ∧
    s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
    s'.firstLineno = s.firstLineno ∧ s'.startingColOffset = s.startingColOffset ∧
    (c = EOF → s' = s) ∧
    (c ≠ EOF → s'.cur = s.cur - 1 ∧ s'.colOffset = s.colOffset - 1 ∧
      (s.done = E_OK → s'.cur < s'.inp ∧ 1 ≤ s'.lineno)) := by
  unfold backupState
  by_cases hc : c = EOF
  · subst hc; simp [h]
  · have hne : (c != EOF) = true := bne_iff_ne.mpr hc
    simp only [hne, ↓reduceIte]
    refine ⟨?_, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial,
      fun h => absurd h hc, fun _ => ⟨trivial, trivial, fun hd => ?_⟩⟩
    · refine ⟨h.endsNL, h.noExtra, h.noTypeComments, h.noReadline, h.noPrompt, h.linenoNN, fun hd => ?_⟩
      dsimp only
      obtain ⟨hci, hinp, _, hcolle, hnl, hpos⟩ := h.ok hd
      have hlt := hstep hc hd
      have hp : 1 ≤ s.lineno ∧ s.colOffset = (s.cur : Int) - (s.lineStart : Int) := by
        rcases hpos with ⟨_, hcur0, _, hls0, _⟩ | hp
        · omega
        · exact hp
      exact ⟨by omega, hinp, by omega, by omega, hnl, Or.inr ⟨hp.1, by omega⟩⟩
    · obtain ⟨hci, _, _, _, _, hpos⟩ := h.ok hd
      have hlt := hstep hc hd
      rcases hpos with ⟨_, hcur0, _, hls0, _⟩ | ⟨h1, _⟩
      · omega
      · exact ⟨by omega, h1⟩

/-- Same-line stepping invariant: `done = E_OK`, `1 ≤ lineno`, fixed line/modes/start metadata,
and `cur ≥ base` (with `lineStart ≤ base`). -/
structure SameLine (s0 : TokState) (base : Nat) (s : TokState) : Prop where
  inv : TokInv s
  doneOk : s.done = E_OK
  linePos : 1 ≤ s.lineno
  linenoEq : s.lineno = s0.lineno
  lsEq : s.lineStart = s0.lineStart
  inpEq : s.inp = s0.inp
  modesEq : s.modes = s0.modes
  modeIdxEq : s.modeIndex = s0.modeIndex
  flEq : s.firstLineno = s0.firstLineno
  scEq : s.startingColOffset = s0.startingColOffset
  curGe : base ≤ s.cur
  baseGeLs : s0.lineStart ≤ base

theorem SameLine.weaken {s0 s : TokState} {b1 b2 : Nat} (h : SameLine s0 b2 s)
    (hle : b1 ≤ b2) (hls : s0.lineStart ≤ b1) : SameLine s0 b1 s :=
  ⟨h.inv, h.doneOk, h.linePos, h.linenoEq, h.lsEq, h.inpEq, h.modesEq, h.modeIdxEq,
   h.flEq, h.scEq, Nat.le_trans hle h.curGe, hls⟩

theorem SameLine.col_eq {s0 s : TokState} {base : Nat} (h : SameLine s0 base s) :
    s.colOffset = (s.cur : Int) - (s.lineStart : Int) := by
  obtain ⟨_, _, _, _, _, hpos⟩ := h.inv.ok h.doneOk
  rcases hpos with ⟨h0, _⟩ | ⟨_, hc⟩
  · have := h.linePos; omega
  · exact hc

theorem SameLine.mode_eq {s0 s : TokState} {base : Nat} (h : SameLine s0 base s) :
    s.mode = s0.mode := by
  unfold TokState.mode; rw [h.modesEq]

theorem SameLine.step_nextc {s0 s : TokState} {base : Nat} (h : SameLine s0 base s)
    (hlt : s.cur < s.inp) :
    let (c, s') := nextcS s
    TokInv s' ∧
    (s'.done = E_OK →
      SameLine s0 (base + 1) s' ∧ c ≠ EOF ∧ s'.cur = s.cur + 1 ∧ (c ≠ 10 → s'.cur < s'.inp)) := by
  have hn := nextcS_spec h.inv
  generalize hns : nextcS s = r at hn ⊢
  obtain ⟨c, s'⟩ := r
  dsimp only at hn ⊢
  obtain ⟨hinv', _, _, hmd', hmi', hfl', hsc', _, _, hok'⟩ := hn
  refine ⟨hinv', fun hd' => ?_⟩
  obtain ⟨hne, h1, _, _, hsame, h10⟩ := hok' hd'
  obtain ⟨hln, hls, hinp, hcur, _⟩ := hsame hlt
  exact ⟨⟨hinv', hd', h1, by rw [hln, h.linenoEq], by rw [hls, h.lsEq], by rw [hinp, h.inpEq],
    by rw [hmd', h.modesEq], by rw [hmi', h.modeIdxEq], by rw [hfl', h.flEq], by rw [hsc', h.scEq],
    by have := h.curGe; omega, by have := h.baseGeLs; omega⟩, hne, hcur, h10⟩

theorem SameLine.step_backup {s0 s : TokState} {base : Nat} (h : SameLine s0 (base + 1) s)
    (hbg : s0.lineStart ≤ base) (c : Int) (hc : c ≠ EOF) :
    SameLine s0 base (backupState c s) ∧ (backupState c s).cur < (backupState c s).inp ∧
    (backupState c s).cur = s.cur - 1 := by
  have hb := backupState_spec h.inv c (fun _ _ => by have := h.curGe; have := h.lsEq; omega)
  obtain ⟨hinv', hd', hln', hls', hinp', hmd', hmi', hfl', hsc', _, hne⟩ := hb
  obtain ⟨hcur', _, hlt'⟩ := hne hc
  exact ⟨⟨hinv', by rw [hd', h.doneOk], by rw [hln']; exact h.linePos,
    by rw [hln', h.linenoEq], by rw [hls', h.lsEq], by rw [hinp', h.inpEq],
    by rw [hmd', h.modesEq], by rw [hmi', h.modeIdxEq], by rw [hfl', h.flEq], by rw [hsc', h.scEq],
    by have := h.curGe; omega, hbg⟩, (hlt' h.doneOk).1, hcur'⟩

theorem SameLine.step_parserWarn {s0 s : TokState} {base : Nat} (h : SameLine s0 base s)
    (cat msg : String) :
    ∃ s', parserWarn cat msg s = .ok () s' ∧ SameLine s0 base s' ∧ s'.cur = s.cur := by
  unfold parserWarn
  simp only [modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
  refine ⟨_, rfl, ?_, by split <;> rfl⟩
  split
  · exact ⟨⟨h.inv.endsNL, h.inv.noExtra, h.inv.noTypeComments, h.inv.noReadline, h.inv.noPrompt,
      h.inv.linenoNN, h.inv.ok⟩, h.doneOk, h.linePos, h.linenoEq, h.lsEq, h.inpEq,
      h.modesEq, h.modeIdxEq, h.flEq, h.scEq, h.curGe, h.baseGeLs⟩
  · exact h

theorem skipWhile_spec (p : Int → Bool) :
    ∀ f s, TokInv s →
      match skipWhile p f s with
      | .error r _ => ErrOnly r
      | .ok c s' =>
        TokInv s' ∧ posLe s.lineno s.colOffset s'.lineno s'.colOffset ∧
        s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
        s'.firstLineno = s.firstLineno ∧ s'.startingColOffset = s.startingColOffset ∧
        (s'.done = E_OK → s.done = E_OK ∧ c ≠ EOF ∧ 1 ≤ s'.lineno ∧ s'.lineStart < s'.cur ∧
          posLt s.lineno s.colOffset s'.lineno s'.colOffset ∧ (c ≠ 10 → s'.cur < s'.inp)) := by
  intro f
  induction f with
  | zero => intro s _; exact Or.inl rfl
  | succ f ih =>
    intro s h
    unfold skipWhile
    simp only [bind, EStateM.bind, nextc]
    have hn := nextcS_spec h
    generalize hns : nextcS s = r at hn ⊢
    obtain ⟨c, s1⟩ := r
    dsimp only at hn ⊢
    obtain ⟨hinv1, hle1, _, hmd1, hmi1, hfl1, hsc1, hd1, _, hok1⟩ := hn
    by_cases hp : p c = true
    · simp only [hp, ↓reduceIte]
      have hr := ih s1 hinv1
      cases hsw : skipWhile p f s1 with
      | error r s' => rw [hsw] at hr; exact hr
      | ok c' s' =>
        rw [hsw] at hr
        obtain ⟨hinv', hle', hmd', hmi', hfl', hsc', hok'⟩ := hr
        refine ⟨hinv', posLe_trans hle1 hle', by rw [hmd', hmd1], by rw [hmi', hmi1],
          by rw [hfl', hfl1], by rw [hsc', hsc1], fun hd' => ?_⟩
        obtain ⟨hd1', hne', h1', hlsc', hlt', h10'⟩ := hok' hd'
        exact ⟨hd1 hd1', hne', h1', hlsc', posLe_lt_trans hle1 hlt', h10'⟩
    · simp only [hp, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure]
      refine ⟨hinv1, hle1, hmd1, hmi1, hfl1, hsc1, fun hd' => ?_⟩
      obtain ⟨hne, h1, hlsc, hlt, _, h10⟩ := hok1 hd'
      exact ⟨hd1 hd', hne, h1, hlsc, hlt, h10⟩

theorem skipWhile_sameLine (p : Int → Bool) (hp10 : p 10 = false) :
    ∀ f s0 s base, SameLine s0 base s → s.cur < s.inp →
      match skipWhile p f s with
      | .error r _ => ErrOnly r
      | .ok c s' =>
        TokInv s' ∧
        (s'.done = E_OK → SameLine s0 (base + 1) s' ∧ c ≠ EOF ∧ (c ≠ 10 → s'.cur < s'.inp)) := by
  intro f
  induction f with
  | zero => intro _ _ _ _ _; exact Or.inl rfl
  | succ f ih =>
    intro s0 s base hsl hlt
    unfold skipWhile
    simp only [bind, EStateM.bind, nextc]
    have hst := hsl.step_nextc hlt
    generalize hns : nextcS s = r at hst ⊢
    obtain ⟨c, s1⟩ := r
    dsimp only at hst ⊢
    by_cases hp : p c = true
    · simp only [hp, ↓reduceIte]
      have hne10 : c ≠ 10 := fun h => by subst h; simp [hp10] at hp
      by_cases hd1 : s1.done = E_OK
      · obtain ⟨hsl1, _, _, hlt1⟩ := hst.2 hd1
        have hr := ih s0 s1 (base + 1) hsl1 (hlt1 hne10)
        cases hsw : skipWhile p f s1 with
        | error r s' => rw [hsw] at hr; exact hr
        | ok c' s' =>
          rw [hsw] at hr
          refine ⟨hr.1, fun hd' => ?_⟩
          obtain ⟨hsl', hne', h10'⟩ := hr.2 hd'
          exact ⟨hsl'.weaken (Nat.le_succ _) (by have := hsl.baseGeLs; omega), hne', h10'⟩
      · have hr := skipWhile_spec p f s1 hst.1
        cases hsw : skipWhile p f s1 with
        | error r s' => rw [hsw] at hr; exact hr
        | ok c' s' =>
          rw [hsw] at hr
          exact ⟨hr.1, fun hd' => absurd (hr.2.2.2.2.2.2 hd').1 hd1⟩
    · simp only [hp, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure]
      refine ⟨hst.1, fun hd1 => ?_⟩
      obtain ⟨hsl1, hne, _, h10⟩ := hst.2 hd1
      exact ⟨hsl1, hne, h10⟩

private theorem forM_backup_nat (xs : List Nat) :
    ∀ s0 s base, SameLine s0 (base + xs.length) s → s0.lineStart ≤ base →
      ∃ s', (xs.forM (fun x => backup (x : Int))) s = .ok () s' ∧
        SameLine s0 base s' ∧ s'.cur = s.cur - xs.length := by
  induction xs with
  | nil =>
    intro s0 s base hsl _
    simp only [List.length_nil, Nat.add_zero] at hsl ⊢
    exact ⟨s, rfl, hsl, by simp⟩
  | cons x rest ih =>
    intro s0 s base hsl hbg
    simp only [List.length_cons] at hsl ⊢
    have hsl' : SameLine s0 ((base + rest.length) + 1) s := hsl
    have hne : (x : Int) ≠ EOF := by unfold EOF; omega
    obtain ⟨hsl1, _, hcur1⟩ := hsl'.step_backup (by omega) (x : Int) hne
    obtain ⟨s', hrun, hsl2, hcur2⟩ := ih s0 (backupState (x : Int) s) base hsl1 hbg
    refine ⟨s', ?_, hsl2, by omega⟩
    simp only [List.forM, bind, estatem_bind_ok (backup_eq _ _)]
    exact hrun

private theorem forM_backup_nat_notOk (xs : List Nat) :
    ∀ s, TokInv s → s.done ≠ E_OK →
      ∃ s', (xs.forM (fun x => backup (x : Int))) s = .ok () s' ∧ TokInv s' ∧ s'.done = s.done ∧
        s'.lineno = s.lineno ∧ s'.startingColOffset = s.startingColOffset ∧
        s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
        s'.colOffset = s.colOffset - (xs.length : Int) ∧
        s'.cur = s.cur - xs.length ∧ s'.inp = s.inp := by
  induction xs with
  | nil => intro s h _; exact ⟨s, rfl, h, rfl, rfl, rfl, rfl, rfl, by simp, by simp, rfl⟩
  | cons x rest ih =>
    intro s h hd
    have hne : (x : Int) ≠ EOF := by unfold EOF; omega
    have hbx := backupState_spec h (x : Int) (fun _ hok => absurd hok hd)
    have hcur1 : (backupState (x : Int) s).cur = s.cur - 1 := (hbx.2.2.2.2.2.2.2.2.2.2 hne).1
    have hcol1 : (backupState (x : Int) s).colOffset = s.colOffset - 1 := (hbx.2.2.2.2.2.2.2.2.2.2 hne).2.1
    obtain ⟨s', hs', hi', hd', hln', hsc', hmd', hmi', hcol', hcur', hinp'⟩ := ih _ hbx.1 (by rw [hbx.2.1]; exact hd)
    refine ⟨s', by simp only [List.forM, bind, estatem_bind_ok (backup_eq _ _)]; exact hs',
      hi', by rw [hd', hbx.2.1], by rw [hln', hbx.2.2.1], by rw [hsc', hbx.2.2.2.2.2.2.2.2.1],
      by rw [hmd', hbx.2.2.2.2.2.1], by rw [hmi', hbx.2.2.2.2.2.2.1],
      by simp only [List.length_cons]; omega,
      by simp only [List.length_cons]; omega, by rw [hinp', hbx.2.2.2.2.1]⟩

private theorem lookahead_go_spec (test : List Nat) (hno10 : ∀ x ∈ test, x ≠ 10) :
    ∀ consumed s0 s base,
      SameLine s0 (base + consumed.length) s → s0.lineStart ≤ base → s.cur < s.inp →
      ∃ b s', lookahead.go test consumed s = .ok b s' ∧
        TokInv s' ∧ (s'.done = E_OK ∨ s'.done = E_COLUMNOVERFLOW) ∧
        s'.lineno = s.lineno ∧ s'.startingColOffset = s.startingColOffset ∧
        s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
        s'.colOffset = s.colOffset - (consumed.length : Int) ∧
        s'.cur = s.cur - consumed.length ∧ s'.inp = s.inp ∧
        (s'.done = E_OK → SameLine s0 base s' ∧ s'.cur < s'.inp) := by
  induction test with
  | nil =>
    intro consumed s0 s base hsl hbg hlt
    unfold lookahead.go
    simp only [bind, EStateM.bind, nextc, pure, EStateM.pure]
    have hst := hsl.step_nextc hlt
    have hnf_raw : nextcS s = nextcFast s := by
      unfold nextcS; simp [bne_iff_ne.mpr (by omega : s.cur ≠ s.inp)]
    have hnf := nextcFast_spec hsl.inv hsl.doneOk hlt
    rw [← hnf_raw] at hnf
    generalize hns : nextcS s = r at hst hnf ⊢
    obtain ⟨c, s1⟩ := r
    dsimp only at hst hnf ⊢
    by_cases hd1 : s1.done = E_OK
    · obtain ⟨hsl1, hne, hcur1, _⟩ := hst.2 hd1
      have hcol1 : s1.colOffset = s.colOffset + 1 := by
        have := hsl1.col_eq; have := hsl.col_eq; have := hsl1.lsEq; have := hsl.lsEq; omega
      obtain ⟨hsl2, hlt2, hcur2⟩ := hsl1.step_backup (by omega) c hne
      obtain ⟨s', hfm, hsl', hcur'⟩ := forM_backup_nat consumed s0 (backupState c s1) base hsl2 hbg
      have hcur_eq : s'.cur = s.cur - consumed.length := by omega
      have hinp_eq : s'.inp = s.inp := by rw [hsl'.inpEq, hsl.inpEq]
      have hcol' : s'.colOffset = s.colOffset - (consumed.length : Int) := by
        have := hsl'.col_eq; have := hsl.col_eq; have := hsl'.lsEq; have := hsl.lsEq
        have := hsl.curGe; omega
      refine ⟨!isIdChar c, s', by simp only [backup_eq, hfm], hsl'.inv, Or.inl hsl'.doneOk,
        by rw [hsl'.linenoEq, hsl.linenoEq], by rw [hsl'.scEq, hsl.scEq],
        by rw [hsl'.modesEq, hsl.modesEq], by rw [hsl'.modeIdxEq, hsl.modeIdxEq],
        hcol', hcur_eq, hinp_eq, fun _ => ⟨hsl', by omega⟩⟩
    · rcases hnf with ⟨rfl, rfl⟩ | ⟨_, _, _, hd_ok, _⟩
      · have hbe : backupState EOF { s with done := E_COLUMNOVERFLOW } = { s with done := E_COLUMNOVERFLOW } := by
          simp [backupState]
        obtain ⟨s', hfm_eq, hinv', hd', hln', hsc', hmd', hmi', hcol', hcur', hinp'⟩ :=
          forM_backup_nat_notOk consumed { s with done := E_COLUMNOVERFLOW } hst.1 hd1
        refine ⟨!isIdChar EOF, s', by simp only [backup_eq, hbe, hfm_eq], hinv', Or.inr hd',
          hln', hsc', hmd', hmi', hcol', hcur', hinp', fun hok => absurd (hd'.symm.trans hok) ne_eok_col⟩
      · exact absurd hd_ok hd1
  | cons t ts ih =>
    intro consumed s0 s base hsl hbg hlt
    have ht10 : t ≠ 10 := hno10 t (by simp)
    have hts10 : ∀ x ∈ ts, x ≠ 10 := fun x hx => hno10 x (by simp [hx])
    unfold lookahead.go
    simp only [bind, EStateM.bind, nextc, pure]
    have hst := hsl.step_nextc hlt
    have hnf_raw : nextcS s = nextcFast s := by
      unfold nextcS; simp [bne_iff_ne.mpr (by omega : s.cur ≠ s.inp)]
    have hnf := nextcFast_spec hsl.inv hsl.doneOk hlt
    rw [← hnf_raw] at hnf
    generalize hns : nextcS s = r at hst hnf ⊢
    obtain ⟨c, s1⟩ := r
    dsimp only at hst hnf ⊢
    by_cases hct : (c == (t : Int)) = true
    · simp only [hct, ↓reduceIte]
      have hc_eq : c = (t : Int) := by simpa using hct
      have hne10 : c ≠ 10 := by omega
      by_cases hd1 : s1.done = E_OK
      · obtain ⟨hsl1, _, hcur1, hlt1⟩ := hst.2 hd1
        have hcol1 : s1.colOffset = s.colOffset + 1 := by
          have := hsl1.col_eq; have := hsl.col_eq; have := hsl1.lsEq; have := hsl.lsEq; omega
        have hsl1' : SameLine s0 (base + (t :: consumed).length) s1 := hsl1
        obtain ⟨b, s', hrun, hinv', hdone', hln', hsc', hmd', hmi', hcol', hcur', hinp', hok'⟩ :=
          ih hts10 (t :: consumed) s0 s1 base hsl1' hbg (hlt1 hne10)
        refine ⟨b, s', hrun, hinv', hdone', by rw [hln', hsl1.linenoEq, hsl.linenoEq],
          by rw [hsc', hsl1.scEq, hsl.scEq], by rw [hmd', hsl1.modesEq, hsl.modesEq],
          by rw [hmi', hsl1.modeIdxEq, hsl.modeIdxEq],
          by simp only [List.length_cons] at hcol'; omega,
          by simp only [List.length_cons] at hcur'; omega,
          by rw [hinp', hsl1.inpEq, hsl.inpEq], hok'⟩
      · rcases hnf with ⟨hce, _⟩ | ⟨_, _, _, hd_ok, _⟩
        · unfold EOF at hce; omega
        · exact absurd hd_ok hd1
    · simp only [hct, Bool.false_eq_true, ↓reduceIte]
      by_cases hd1 : s1.done = E_OK
      · obtain ⟨hsl1, hne, hcur1, _⟩ := hst.2 hd1
        obtain ⟨hsl2, hlt2, hcur2⟩ := hsl1.step_backup (by omega) c hne
        obtain ⟨s', hfm, hsl', hcur'⟩ := forM_backup_nat consumed s0 (backupState c s1) base hsl2 hbg
        have hcur_eq : s'.cur = s.cur - consumed.length := by omega
        have hinp_eq : s'.inp = s.inp := by rw [hsl'.inpEq, hsl.inpEq]
        have hcol' : s'.colOffset = s.colOffset - (consumed.length : Int) := by
          have := hsl'.col_eq; have := hsl.col_eq; have := hsl'.lsEq; have := hsl.lsEq
          have := hsl.curGe; omega
        refine ⟨false, s', ?_, hsl'.inv, Or.inl hsl'.doneOk, by rw [hsl'.linenoEq, hsl.linenoEq],
          by rw [hsl'.scEq, hsl.scEq], by rw [hsl'.modesEq, hsl.modesEq],
          by rw [hsl'.modeIdxEq, hsl.modeIdxEq], hcol',
          hcur_eq, hinp_eq, fun _ => ⟨hsl', by omega⟩⟩
        rw [estatem_bind_ok (backup_eq c s1), estatem_bind_ok hfm]; rfl
      · rcases hnf with ⟨rfl, rfl⟩ | ⟨_, _, _, hd_ok, _⟩
        · have hbe : backupState EOF { s with done := E_COLUMNOVERFLOW } = { s with done := E_COLUMNOVERFLOW } := by
            simp [backupState]
          obtain ⟨s', hfm_eq, hinv', hd', hln', hsc', hmd', hmi', hcol', hcur', hinp'⟩ :=
            forM_backup_nat_notOk consumed { s with done := E_COLUMNOVERFLOW } hst.1 hd1
          refine ⟨false, s', ?_, hinv', Or.inr hd', hln', hsc', hmd', hmi', hcol', hcur', hinp',
            fun hok => absurd (hd'.symm.trans hok) ne_eok_col⟩
          rw [estatem_bind_ok (backup_eq EOF _), hbe, estatem_bind_ok hfm_eq]; rfl
        · exact absurd hd_ok hd1

private theorem verifyEnd_tail (c : Int) (kind : String) {s0 s1 : TokState} {base : Nat}
    (hinv1 : TokInv s1) (hbg : s0.lineStart ≤ base) (hc : c ≠ EOF)
    (hcur_lt : s1.done ≠ E_OK → s1.cur < s1.inp ∧ s1.colOffset ≤ 2147483647)
    (hok1 : s1.done = E_OK → SameLine s0 (base + 1) s1) (r : Bool) :
    ∃ b s',
      ((if r = true then
          EStateM.bind (backup c) fun _ =>
            EStateM.bind (parserWarn "SyntaxWarning" s!"invalid {kind} literal") fun _ =>
              EStateM.bind nextc fun _ => EStateM.pure true
        else if (decide (c < 128) && isIdChar c) = true then
          EStateM.bind (backup c) fun _ =>
            EStateM.bind (syntaxerror s!"invalid {kind} literal") fun _ => EStateM.pure false
        else EStateM.pure true) s1) = .ok b s' ∧
      TokInv s' ∧
      (b = true →
        s'.done = s1.done ∧
        s'.lineno = s1.lineno ∧ s'.startingColOffset = s1.startingColOffset ∧
        s'.modes = s1.modes ∧ s'.modeIndex = s1.modeIndex ∧ s1.colOffset ≤ s'.colOffset ∧
        (s'.done = E_OK → SameLine s0 (base + 1) s')) := by
  cases r with
  | true =>
    simp only [↓reduceIte]
    rw [estatem_bind_ok (backup_eq c s1)]
    by_cases hd1 : s1.done = E_OK
    · have hsl1 := hok1 hd1
      have hcol1_le : s1.colOffset ≤ 2147483647 := (hsl1.inv.ok hd1).2.2.2.1
      obtain ⟨hsl2, hlt2, hcur2⟩ := hsl1.step_backup hbg c hc
      obtain ⟨s2, hw, hsl3, hcur3⟩ := hsl2.step_parserWarn "SyntaxWarning" s!"invalid {kind} literal"
      rw [estatem_bind_ok hw]
      simp only [EStateM.bind, nextc, EStateM.pure]
      have hlt3 : s2.cur < s2.inp := by
        rw [hcur3, hsl3.inpEq, ← hsl2.inpEq]; exact hlt2
      have hcol2 : s2.colOffset = s1.colOffset - 1 := by
        have := hsl3.col_eq; have := hsl1.col_eq; have := hsl3.lsEq; have := hsl1.lsEq
        have := hsl1.curGe; omega
      have hnext : nextcS s2 = ((s2.at s2.cur : Int), { s2 with colOffset := s2.colOffset + 1, cur := s2.cur + 1 }) := by
        unfold nextcS
        simp only [bne_iff_ne.mpr (by omega : s2.cur ≠ s2.inp), ↓reduceIte]
        unfold nextcFast
        have hnov : ¬ (s2.colOffset.toNat ≥ 2147483647) := by omega
        simp only [hnov, ↓reduceIte]
      have hst := hsl3.step_nextc hlt3
      rw [hnext] at hst ⊢
      dsimp only at hst ⊢
      obtain ⟨hsl4, _, _, _⟩ := hst.2 hsl3.doneOk
      exact ⟨true, _, rfl, hsl4.inv, fun _ =>
        ⟨by rw [hsl4.doneOk, hd1], by rw [hsl4.linenoEq, hsl1.linenoEq], by rw [hsl4.scEq, hsl1.scEq],
         by rw [hsl4.modesEq, hsl1.modesEq], by rw [hsl4.modeIdxEq, hsl1.modeIdxEq],
         by dsimp only; omega, fun _ => hsl4⟩⟩
    · obtain ⟨hlt1, hle1⟩ := hcur_lt hd1
      have hb := backupState_spec hinv1 c (fun _ hd => absurd hd hd1)
      have hcol_b : (backupState c s1).colOffset = s1.colOffset - 1 := (hb.2.2.2.2.2.2.2.2.2.2 hc).2.1
      have hcur_b : (backupState c s1).cur = s1.cur - 1 := (hb.2.2.2.2.2.2.2.2.2.2 hc).1
      unfold parserWarn
      simp only [modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
        EStateM.bind, nextc, EStateM.pure]
      let s2 := if (backupState c s1).reportWarnings = true then
          { backupState c s1 with warnings := ("SyntaxWarning", s!"invalid {kind} literal", (backupState c s1).lineno) :: (backupState c s1).warnings }
          else backupState c s1
      have hinv2 : TokInv s2 := by
        dsimp only [s2]; split
        · exact ⟨hb.1.endsNL, hb.1.noExtra, hb.1.noTypeComments, hb.1.noReadline, hb.1.noPrompt, hb.1.linenoNN, hb.1.ok⟩
        · exact hb.1
      have hd2_eq : s2.done = s1.done := by dsimp only [s2]; split <;> exact hb.2.1
      have hd2 : s2.done ≠ E_OK := by rw [hd2_eq]; exact hd1
      have hln2 : s2.lineno = s1.lineno := by dsimp only [s2]; split <;> simp [hb.2.2.1]
      have hsc2 : s2.startingColOffset = s1.startingColOffset := by dsimp only [s2]; split <;> simp [hb.2.2.2.2.2.2.2.2.1]
      have hmd2 : s2.modes = s1.modes := by dsimp only [s2]; split <;> simp [hb.2.2.2.2.2.1]
      have hmi2 : s2.modeIndex = s1.modeIndex := by dsimp only [s2]; split <;> simp [hb.2.2.2.2.2.2.1]
      have hcol2 : s2.colOffset = s1.colOffset - 1 := by dsimp only [s2]; split <;> simp [hcol_b]
      have hcur2 : s2.cur < s2.inp := by
        have : s2.cur = (backupState c s1).cur ∧ s2.inp = (backupState c s1).inp := by
          dsimp only [s2]; split <;> exact ⟨rfl, rfl⟩
        rw [this.1, this.2, hcur_b, hb.2.2.2.2.1]; omega
      have hnext : nextcS s2 = ((s2.at s2.cur : Int), { s2 with colOffset := s2.colOffset + 1, cur := s2.cur + 1 }) := by
        unfold nextcS
        have hci : (s2.cur != s2.inp) = true := bne_iff_ne.mpr (by omega)
        simp only [hci, ↓reduceIte]
        unfold nextcFast
        have hnov : ¬ (s2.colOffset.toNat ≥ 2147483647) := by omega
        simp only [hnov, ↓reduceIte]
      change ∃ b s', (match nextcS s2 with | (a, s) => EStateM.Result.ok true s) = EStateM.Result.ok b s' ∧ _
      rw [hnext]
      refine ⟨true, _, rfl, ⟨hinv2.endsNL, hinv2.noExtra, hinv2.noTypeComments, hinv2.noReadline,
        hinv2.noPrompt, hinv2.linenoNN, fun hok => absurd hok hd2⟩, fun _ =>
        ⟨hd2_eq, hln2, hsc2, hmd2, hmi2, by dsimp only; omega, fun hok => absurd hok hd2⟩⟩
  | false =>
    simp only [Bool.false_eq_true, ↓reduceIte]
    by_cases hid : (decide (c < 128) && isIdChar c) = true
    · simp only [hid, ↓reduceIte]
      rw [estatem_bind_ok (backup_eq c s1)]
      unfold syntaxerror
      simp only [bind, EStateM.bind, pure, EStateM.pure, modify, modifyGet,
        MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
      unfold syntaxErrorRange; dsimp only
      have hb := backupState_spec hinv1 c (fun _ hd => by
        have hsl1 := hok1 hd
        have := hsl1.curGe; have := hsl1.lsEq; omega)
      refine ⟨false, _, rfl, ?_, fun h => Bool.noConfusion h⟩
      split
      · exact hb.1
      · exact ⟨hb.1.endsNL, hb.1.noExtra, hb.1.noTypeComments, hb.1.noReadline, hb.1.noPrompt,
          hb.1.linenoNN, fun hok => absurd hok ne_eok_err⟩
    · simp only [hid, Bool.false_eq_true, ↓reduceIte, EStateM.pure]
      exact ⟨true, s1, rfl, hinv1, fun _ => ⟨rfl, rfl, rfl, rfl, rfl, Int.le_refl _, hok1⟩⟩

theorem verifyEndOfNumber_spec (c : Int) (kind : String) {s0 s : TokState} {base : Nat}
    (hsl : SameLine s0 (base + 1) s) (hbg : s0.lineStart ≤ base) (hc : c ≠ EOF)
    (h10 : c ≠ 10 → s.cur < s.inp) :
    ∃ b s', verifyEndOfNumber c kind s = .ok b s' ∧
      TokInv s' ∧
      (b = true →
        (s'.done = E_OK ∨ s'.done = E_COLUMNOVERFLOW) ∧
        s'.lineno = s.lineno ∧ s'.startingColOffset = s.startingColOffset ∧
        s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧ s.colOffset ≤ s'.colOffset ∧
        (s'.done = E_OK → SameLine s0 (base + 1) s')) := by
  have hcol_le : s.colOffset ≤ 2147483647 := (hsl.inv.ok hsl.doneOk).2.2.2.1
  unfold verifyEndOfNumber
  simp only [bind, EStateM.bind, pure, get, getThe, MonadStateOf.get, EStateM.get,
    hsl.inv.noExtra, Bool.false_eq_true, ↓reduceIte]
  split
  · rename_i hca
    have hne10 : c ≠ 10 := by simp at hca; omega
    obtain ⟨r, s1, hrun, hinv1, hdone1, hln1, hsc1, hmd1, hmi1, hcol1, hcur1, hinp1, hok1⟩ :=
      lookahead_go_spec [110, 100] (by decide) [] s0 s (base + 1) hsl (by omega) (h10 hne10)
    unfold lookahead; rw [estatem_bind_ok hrun]
    simp only [List.length_nil, Int.ofNat_zero, Int.sub_zero, Nat.sub_zero] at hcol1 hcur1
    obtain ⟨b, s', hrun', hinv', hok'⟩ := verifyEnd_tail c kind hinv1 hbg hc
      (fun _ => ⟨by have := h10 hne10; omega, by omega⟩) (fun hd => (hok1 hd).1) r
    exact ⟨b, s', hrun', hinv', fun hb => by
      obtain ⟨hd', hln', hsc', hmd', hmi', hcol', hok''⟩ := hok' hb
      exact ⟨by rw [hd']; exact hdone1, by rw [hln', hln1], by rw [hsc', hsc1], by rw [hmd', hmd1], by rw [hmi', hmi1], by omega, hok''⟩⟩
  · split
    · rename_i hce
      have hne10 : c ≠ 10 := by simp at hce; omega
      obtain ⟨r, s1, hrun, hinv1, hdone1, hln1, hsc1, hmd1, hmi1, hcol1, hcur1, hinp1, hok1⟩ :=
        lookahead_go_spec [108, 115, 101] (by decide) [] s0 s (base + 1) hsl (by omega) (h10 hne10)
      unfold lookahead; rw [estatem_bind_ok hrun]
      simp only [List.length_nil, Int.ofNat_zero, Int.sub_zero, Nat.sub_zero] at hcol1 hcur1
      obtain ⟨b, s', hrun', hinv', hok'⟩ := verifyEnd_tail c kind hinv1 hbg hc
        (fun _ => ⟨by have := h10 hne10; omega, by omega⟩) (fun hd => (hok1 hd).1) r
      exact ⟨b, s', hrun', hinv', fun hb => by
        obtain ⟨hd', hln', hsc', hmd', hmi', hcol', hok''⟩ := hok' hb
        exact ⟨by rw [hd']; exact hdone1, by rw [hln', hln1], by rw [hsc', hsc1], by rw [hmd', hmd1], by rw [hmi', hmi1], by omega, hok''⟩⟩
    · split
      · rename_i hcf
        have hne10 : c ≠ 10 := by simp at hcf; omega
        obtain ⟨r, s1, hrun, hinv1, hdone1, hln1, hsc1, hmd1, hmi1, hcol1, hcur1, hinp1, hok1⟩ :=
          lookahead_go_spec [111, 114] (by decide) [] s0 s (base + 1) hsl (by omega) (h10 hne10)
        unfold lookahead; rw [estatem_bind_ok hrun]
        simp only [List.length_nil, Int.ofNat_zero, Int.sub_zero, Nat.sub_zero] at hcol1 hcur1
        obtain ⟨b, s', hrun', hinv', hok'⟩ := verifyEnd_tail c kind hinv1 hbg hc
          (fun _ => ⟨by have := h10 hne10; omega, by omega⟩) (fun hd => (hok1 hd).1) r
        exact ⟨b, s', hrun', hinv', fun hb => by
          obtain ⟨hd', hln', hsc', hmd', hmi', hcol', hok''⟩ := hok' hb
          exact ⟨by rw [hd']; exact hdone1, by rw [hln', hln1], by rw [hsc', hsc1], by rw [hmd', hmd1], by rw [hmi', hmi1], by omega, hok''⟩⟩
      · split
        · rename_i hci
          have hne10 : c ≠ 10 := by simp at hci; omega
          simp only [EStateM.bind, nextc, backup_eq, EStateM.pure]
          have hst := hsl.step_nextc (h10 hne10)
          have hnf_raw : nextcS s = nextcFast s := by
            unfold nextcS; simp [bne_iff_ne.mpr (by have := h10 hne10; omega : s.cur ≠ s.inp)]
          have hnf := nextcFast_spec hsl.inv hsl.doneOk (h10 hne10)
          rw [← hnf_raw] at hnf
          generalize hns : nextcS s = r at hst hnf ⊢
          obtain ⟨c2, s1⟩ := r
          dsimp only at hst hnf ⊢
          by_cases hd1 : s1.done = E_OK
          · obtain ⟨hsl1, hne2, hcur1, _⟩ := hst.2 hd1
            obtain ⟨hsl2, _, hcur2⟩ := hsl1.step_backup (by omega) c2 hne2
            obtain ⟨b, s', hrun', hinv', hok'⟩ := verifyEnd_tail c kind hsl2.inv hbg hc
              (fun h => absurd hsl2.doneOk h) (fun _ => hsl2) _
            exact ⟨b, s', hrun', hinv', fun hb => by
              obtain ⟨hd', hln', hsc', hmd', hmi', hcol', hok''⟩ := hok' hb
              have hcol2 : (backupState c2 s1).colOffset = s.colOffset := by
                have := hsl2.col_eq; have := hsl.col_eq; have := hsl2.lsEq; have := hsl.lsEq
                have := hsl1.curGe; omega
              exact ⟨Or.inl (by rw [hd']; exact hsl2.doneOk), by rw [hln', hsl2.linenoEq, hsl.linenoEq], by rw [hsc', hsl2.scEq, hsl.scEq],
                by rw [hmd', hsl2.modesEq, hsl.modesEq], by rw [hmi', hsl2.modeIdxEq, hsl.modeIdxEq],
                by omega, hok''⟩⟩
          · rcases hnf with ⟨rfl, rfl⟩ | ⟨_, _, _, hd_ok, _⟩
            · have hbe : backupState EOF { s with done := E_COLUMNOVERFLOW } = { s with done := E_COLUMNOVERFLOW } := by
                simp [backupState]
              rw [hbe]
              obtain ⟨b, s', hrun', hinv', hok'⟩ := verifyEnd_tail c kind hst.1 hbg hc
                (fun _ => ⟨h10 hne10, hcol_le⟩) (fun hd => absurd hd ne_eok_col) _
              exact ⟨b, s', hrun', hinv', fun hb => by
                obtain ⟨hd', hln', hsc', hmd', hmi', hcol', hok''⟩ := hok' hb
                exact ⟨Or.inr hd', hln', hsc', hmd', hmi', hcol', hok''⟩⟩
            · exact absurd hd_ok hd1
        · split
          · rename_i hco
            have hne10 : c ≠ 10 := by simp at hco; omega
            obtain ⟨r, s1, hrun, hinv1, hdone1, hln1, hsc1, hmd1, hmi1, hcol1, hcur1, hinp1, hok1⟩ :=
              lookahead_go_spec [114] (by decide) [] s0 s (base + 1) hsl (by omega) (h10 hne10)
            unfold lookahead; rw [estatem_bind_ok hrun]
            simp only [List.length_nil, Int.ofNat_zero, Int.sub_zero, Nat.sub_zero] at hcol1 hcur1
            obtain ⟨b, s', hrun', hinv', hok'⟩ := verifyEnd_tail c kind hinv1 hbg hc
              (fun _ => ⟨by have := h10 hne10; omega, by omega⟩) (fun hd => (hok1 hd).1) r
            exact ⟨b, s', hrun', hinv', fun hb => by
              obtain ⟨hd', hln', hsc', hmd', hmi', hcol', hok''⟩ := hok' hb
              exact ⟨by rw [hd']; exact hdone1, by rw [hln', hln1], by rw [hsc', hsc1], by rw [hmd', hmd1], by rw [hmi', hmi1], by omega, hok''⟩⟩
          · split
            · rename_i hcn
              have hne10 : c ≠ 10 := by simp at hcn; omega
              obtain ⟨r, s1, hrun, hinv1, hdone1, hln1, hsc1, hmd1, hmi1, hcol1, hcur1, hinp1, hok1⟩ :=
                lookahead_go_spec [111, 116] (by decide) [] s0 s (base + 1) hsl (by omega) (h10 hne10)
              unfold lookahead; rw [estatem_bind_ok hrun]
              simp only [List.length_nil, Int.ofNat_zero, Int.sub_zero, Nat.sub_zero] at hcol1 hcur1
              obtain ⟨b, s', hrun', hinv', hok'⟩ := verifyEnd_tail c kind hinv1 hbg hc
                (fun _ => ⟨by have := h10 hne10; omega, by omega⟩) (fun hd => (hok1 hd).1) r
              exact ⟨b, s', hrun', hinv', fun hb => by
                obtain ⟨hd', hln', hsc', hmd', hmi', hcol', hok''⟩ := hok' hb
                exact ⟨by rw [hd']; exact hdone1, by rw [hln', hln1], by rw [hsc', hsc1], by rw [hmd', hmd1], by rw [hmi', hmi1], by omega, hok''⟩⟩
            · simp only [EStateM.bind, EStateM.pure]
              obtain ⟨b, s', hrun', hinv', hok'⟩ := verifyEnd_tail c kind hsl.inv hbg hc (fun h => absurd hsl.doneOk h) (fun _ => hsl) false
              exact ⟨b, s', hrun', hinv', fun hb => by
                obtain ⟨hd', hln', hsc', hmd', hmi', hcol', hok''⟩ := hok' hb
                exact ⟨Or.inl (by rw [hd']; exact hsl.doneOk), hln', hsc', hmd', hmi', hcol', hok''⟩⟩

end PyLean.PyGrammar.Peg
