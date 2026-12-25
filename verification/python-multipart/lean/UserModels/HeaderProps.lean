import UserModels.Header
import UserModels.HeaderFile

/-! Properties of header parsing and of `File`'s filename handling and spill. -/

namespace UserModels.Header

open UserModels

theorem forall_u8 (P : UInt8 → Prop) (h : ∀ i : Fin 256, P (UInt8.ofNat i.val)) : ∀ c, P c := by
  intro c
  have := h ⟨c.toNat, UInt8.toNat_lt c⟩
  simpa using this

theorem isWS_lowerB : ∀ c : UInt8, isWS (lowerB c) = isWS c :=
  forall_u8 _ (by decide +kernel)
theorem lowerB_idem : ∀ c : UInt8, lowerB (lowerB c) = lowerB c :=
  forall_u8 _ (by decide +kernel)
theorem lowerB_semi : ∀ c : UInt8, lowerB c = SEMI → c = SEMI :=
  forall_u8 _ (by decide +kernel)
theorem lowerB_eq : ∀ c : UInt8, lowerB c = EQ → c = EQ :=
  forall_u8 _ (by decide +kernel)
theorem lowerB_star : ∀ c : UInt8, lowerB c = STAR → c = STAR :=
  forall_u8 _ (by decide +kernel)

theorem mem_lower {x : UInt8} {s : Bytes} (hx : ∀ c, lowerB c = x → c = x) (h : x ∉ s) :
    x ∉ lower s := by
  intro hm
  obtain ⟨c, hc, he⟩ := List.mem_map.1 hm
  exact h (hx c he ▸ hc)

/-! ## The encoder of RFC 9110 quoted-strings -/

/-- Backslash-escape `\` and `"`. -/
def esc : Bytes → Bytes
  | [] => []
  | c :: v => if c = BSL ∨ c = QUOTE then BSL :: c :: esc v else c :: esc v

/-- One parameter as a sender may write it: the value quoted or bare, with
optional spaces and tabs around the name, the `=` and the value. -/
structure Param where
  name : Bytes
  value : Bytes
  quoted : Bool
  ws1 : Bytes := []
  ws2 : Bytes := []
  ws3 : Bytes := []
  ws4 : Bytes := []

def body (p : Param) : Bytes := if p.quoted then QUOTE :: (esc p.value ++ [QUOTE]) else p.value

/-- What stands between two `;`. -/
def seg (p : Param) : Bytes := p.ws1 ++ p.name ++ p.ws2 ++ EQ :: (p.ws3 ++ body p ++ p.ws4)

def param (p : Param) : Bytes := SEMI :: seg p

def encode (ct : Bytes) (ps : List Param) : Bytes := ct ++ ps.flatMap param

/-- A content type or parameter name: no `;`, `"` or `=`, no surrounding space
(32) or tab (9). -/
def Name (n : Bytes) : Prop :=
  SEMI ∉ n ∧ QUOTE ∉ n ∧ EQ ∉ n ∧
    n.head? ≠ some 32 ∧ n.head? ≠ some 9 ∧ n.getLast? ≠ some 32 ∧ n.getLast? ≠ some 9

/-- Only spaces (32) and tabs (9). -/
def Blank (w : Bytes) : Prop := ∀ c ∈ w, c = 32 ∨ c = 9

/-- A bare value: no `;` or `"`, no surrounding space or tab. -/
def Token (v : Bytes) : Prop :=
  SEMI ∉ v ∧ QUOTE ∉ v ∧ v.head? ≠ some 32 ∧ v.head? ≠ some 9 ∧ v.getLast? ≠ some 32 ∧ v.getLast? ≠ some 9

def Sent (p : Param) : Prop :=
  Name p.name ∧ Blank p.ws1 ∧ Blank p.ws2 ∧ Blank p.ws3 ∧ Blank p.ws4 ∧ (p.quoted = false → Token p.value)

/-! The specification is written with literal byte values and shares no function
with the mirror. -/

/-- Latin-1 lower-casing: `A-Z` and `À-Þ` except `×` move up by 32. -/
def specLower (s : Bytes) : Bytes :=
  s.map fun c =>
    if (65 ≤ c.toNat ∧ c.toNat ≤ 90) ∨ (192 ≤ c.toNat ∧ c.toNat ≤ 222 ∧ c.toNat ≠ 215)
    then UInt8.ofNat (c.toNat + 32) else c

/-- A Windows full path: `?:\...` or `\\...`. -/
def FullPath (v : Bytes) : Prop :=
  (v[1]? = some 58 ∧ v[2]? = some 92) ∨ (v[0]? = some 92 ∧ v[1]? = some 92)

instance (v : Bytes) : Decidable (FullPath v) := by unfold FullPath; infer_instance

/-- The part after the last backslash. -/
def lastPart (v : Bytes) : Bytes := v.foldl (fun acc c => if c = 92 then [] else acc ++ [c]) []

/-- The IE6 rule: only `filename` (in any case), only a full path, is cut. -/
def stored (k v : Bytes) : Bytes :=
  if specLower k = [102, 105, 108, 101, 110, 97, 109, 101] ∧ FullPath v then lastPart v else v

/-- The plain (not `name*`) parameters as the parser should see them. -/
def plain (ps : List (Bytes × Bytes)) : List (Bytes × Bytes) :=
  (ps.filter fun p => !p.1.contains 42).map fun p => (specLower p.1, stored p.1 p.2)

/-- Each name once, in order of first appearance. -/
def firstKeys (l : List (Bytes × Bytes)) : List Bytes :=
  l.foldl (fun ks p => if p.1 ∈ ks then ks else ks ++ [p.1]) []

/-- The value given last under `k`. -/
def lastVal (l : List (Bytes × Bytes)) (k : Bytes) : Bytes :=
  ((l.reverse.find? fun p => p.1 == k).map Prod.snd).getD []

def specDict (l : List (Bytes × Bytes)) : Dict := (firstKeys l).map fun k => (k, lastVal l k)

/-! ### The scanner -/

theorem scan_plain (s rest : Bytes) (h1 : SEMI ∉ s) (h2 : QUOTE ∉ s) :
    ∀ cur, scan false false cur (s ++ rest) = scan false false (cur ++ s) rest := by
  induction s with
  | nil => simp
  | cons c s ih =>
    intro cur
    simp only [List.mem_cons, not_or] at h1 h2
    have hq : c ≠ QUOTE := fun e => h2.1 e.symm
    have hs : c ≠ SEMI := fun e => h1.1 e.symm
    simp [scan, hq, hs, ih h1.2 h2.2]

theorem scan_esc (v rest : Bytes) :
    ∀ cur, scan true false cur (esc v ++ rest) = scan true false (cur ++ esc v) rest := by
  induction v with
  | nil => simp [esc]
  | cons c v ih =>
    intro cur
    by_cases h : c = BSL ∨ c = QUOTE
    · simp [esc, h, scan, ih]
    · have h1 : c ≠ BSL := fun e => h (Or.inl e)
      have h2 : c ≠ QUOTE := fun e => h (Or.inr e)
      simp [esc, h, scan, h1, h2, ih]

theorem blank_not {w : Bytes} (h : Blank w) : SEMI ∉ w ∧ QUOTE ∉ w ∧ EQ ∉ w := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · intro hm
    rcases h _ hm with e | e <;> exact absurd e (by decide)

theorem scan_seg (p : Param) (h : Sent p) (rest : Bytes) :
    scan false false [] (seg p ++ rest) = scan false false (seg p) rest := by
  obtain ⟨⟨n1, n2, -⟩, b1, b2, b3, b4, htok⟩ := h
  have w1 := blank_not b1
  have w2 := blank_not b2
  have w3 := blank_not b3
  have w4 := blank_not b4
  cases hq : p.quoted with
  | false =>
    have ht := htok hq
    refine (scan_plain (seg p) rest ?_ ?_ []).trans (by simp)
    · simp [seg, body, hq, w1.1, w2.1, w3.1, w4.1, n1, ht.1, show SEMI ≠ EQ by decide]
    · simp [seg, body, hq, w1.2.1, w2.2.1, w3.2.1, w4.2.1, n2, ht.2.1, show QUOTE ≠ EQ by decide]
  | true =>
    have hpre : seg p ++ rest
        = (p.ws1 ++ p.name ++ p.ws2 ++ EQ :: p.ws3) ++ (QUOTE :: (esc p.value ++ (QUOTE :: (p.ws4 ++ rest)))) := by
      simp [seg, body, hq]
    rw [hpre, scan_plain _ _ (by simp [w1.1, w2.1, w3.1, n1, show SEMI ≠ EQ by decide])
      (by simp [w1.2.1, w2.2.1, w3.2.1, n2, show QUOTE ≠ EQ by decide])]
    have hq' : ∀ cur r, scan false false cur (QUOTE :: r) = scan true false (cur ++ [QUOTE]) r := by
      intro cur r
      simp [scan, show QUOTE ≠ BSL by decide]
    have hc : ∀ cur r, scan true false cur (QUOTE :: r) = scan false false (cur ++ [QUOTE]) r := by
      intro cur r
      simp [scan, show QUOTE ≠ BSL by decide]
    rw [hq', scan_esc, hc, scan_plain _ _ w4.1 w4.2.1]
    simp [seg, body, hq]

theorem scan_params (ps : List Param) (h : ∀ p ∈ ps, Sent p) :
    ∀ cur, scan false false cur (ps.flatMap param) = cur :: ps.map seg := by
  induction ps with
  | nil => simp [scan]
  | cons p ps ih =>
    intro cur
    have : (p :: ps).flatMap param = SEMI :: (seg p ++ ps.flatMap param) := by
      simp [param]
    rw [this]
    have hs : ∀ r, scan false false cur (SEMI :: r) = cur :: scan false false [] r := by
      intro r
      simp [scan, show SEMI ≠ QUOTE by decide]
    rw [hs, scan_seg p (h p (by simp)), ih (fun q hq => h q (by simp [hq]))]
    simp

/-! ### Stripping -/

theorem lstrip_id_of_strip {n : Bytes} (h : strip n = n) : lstrip n = n ∧ rstrip n = n := by
  have l1 : (lstrip n).length ≤ n.length := (List.dropWhile_sublist _).length_le
  have r1 : ∀ m : Bytes, (rstrip m).length ≤ m.length := by
    intro m
    have := (List.dropWhile_sublist (l := m.reverse) isWS).length_le
    simpa [rstrip] using this
  have hl : lstrip n = n := by
    have h2 := r1 (lstrip n)
    have h3 : n.length ≤ (lstrip n).length := by
      have : (rstrip (lstrip n)).length = n.length := congrArg List.length h
      omega
    exact (List.dropWhile_sublist _).eq_of_length (Nat.le_antisymm l1 h3)
  refine ⟨hl, ?_⟩
  unfold strip at h
  rwa [hl] at h

theorem isWS_blank {w : Bytes} (h : Blank w) : ∀ c ∈ w, isWS c = true := by
  intro c hc
  rcases h c hc with e | e <;> subst e <;> decide

theorem lower_blank {w : Bytes} (h : Blank w) : lower w = w := by
  unfold lower
  conv => rhs; rw [← List.map_id w]
  refine List.map_congr_left fun c hc => ?_
  rcases h c hc with e | e <;> subst e <;> decide

theorem lower_head {m : Bytes} (h : ∀ c, m.head? = some c → isWS c = false) :
    ∀ c, (lower m).head? = some c → isWS c = false := by
  intro c hc
  cases m with
  | nil => simp [lower] at hc
  | cons x m =>
    simp [lower] at hc
    rw [← hc, isWS_lowerB]; exact h x rfl

theorem dropWhile_blank (a m : Bytes) (ha : ∀ c ∈ a, isWS c = true)
    (hm : ∀ c, m.head? = some c → isWS c = false) : (a ++ m).dropWhile isWS = m := by
  rw [List.dropWhile_append_of_pos ha]
  cases m with
  | nil => rfl
  | cons c t => simp [hm c rfl]

theorem strip_wrap (a m b : Bytes) (ha : ∀ c ∈ a, isWS c = true) (hb : ∀ c ∈ b, isWS c = true)
    (hne : m ≠ []) (h1 : ∀ c, m.head? = some c → isWS c = false)
    (h2 : ∀ c, m.getLast? = some c → isWS c = false) : strip (a ++ m ++ b) = m := by
  have e : lstrip (a ++ (m ++ b)) = m ++ b := by
    refine dropWhile_blank a (m ++ b) ha fun c hc => h1 c ?_
    cases m with
    | nil => exact absurd rfl hne
    | cons x t => simpa using hc
  unfold strip
  rw [List.append_assoc, e]
  unfold rstrip
  rw [List.reverse_append, dropWhile_blank b.reverse m.reverse (by simpa using hb)
    (fun c hc => h2 c (by rwa [List.head?_reverse] at hc)), List.reverse_reverse]

theorem lstrip_lower {n : Bytes} (h : lstrip n = n) : lstrip (lower n) = lower n := by
  cases n with
  | nil => rfl
  | cons c n =>
    have hc : isWS c = false := by
      cases hw : isWS c
      · rfl
      · simp only [lstrip, List.dropWhile_cons, hw, if_true] at h
        have := (List.dropWhile_sublist (l := n) isWS).length_le
        rw [h] at this
        exfalso; simp only [List.length_cons] at this; omega
    simp [lstrip, lower, List.dropWhile_cons, isWS_lowerB, hc]

theorem getLast_app (a b : Bytes) (h : b ≠ []) : (a ++ b).getLast? = b.getLast? := by
  rw [List.getLast?_append]
  cases hb : b.getLast? with
  | none => exact absurd (List.getLast?_eq_none_iff.1 hb) h
  | some x => rfl

theorem rstrip_quote (s : Bytes) : rstrip (s ++ [QUOTE]) = s ++ [QUOTE] := by
  simp [rstrip, show isWS QUOTE = false by decide]

/-! ### `partition("=")` -/

theorem partition_at (k v : Bytes) (h : EQ ∉ k) : partitionEq (k ++ EQ :: v) = (k, true, v) := by
  have hk : ∀ x ∈ k, (x != EQ) = true := by
    intro x hx
    simp only [bne_iff_ne, ne_eq]
    exact fun e => h (e ▸ hx)
  have hd : (k ++ EQ :: v).dropWhile (· != EQ) = EQ :: v := by
    rw [List.dropWhile_append_of_pos hk]; simp
  have ht : (k ++ EQ :: v).takeWhile (· != EQ) = k := by
    rw [List.takeWhile_append_of_pos hk]; simp
  simp [partitionEq, hd, ht]

theorem dropWhile_all (f : UInt8 → Bool) (l : Bytes) (h : ∀ x ∈ l, f x = true) : l.dropWhile f = [] := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    rw [List.dropWhile_cons, if_pos (h x (by simp))]
    exact ih fun y hy => h y (by simp [hy])

theorem dropWhile_nil_mem (f : UInt8 → Bool) (l : Bytes) (h : l.dropWhile f = []) : ∀ x ∈ l, f x = true := by
  induction l with
  | nil => simp
  | cons y l ih =>
    rw [List.dropWhile_cons] at h
    split at h
    next hy =>
      intro x hx
      rcases List.mem_cons.1 hx with e | e
      · rw [e]; exact hy
      · exact ih h x e
    · cases h

theorem partition_none (n : Bytes) (h : EQ ∉ n) : partitionEq n = (n, false, []) := by
  have : n.dropWhile (· != EQ) = [] := by
    refine dropWhile_all _ _ ?_
    intro x hx
    simp only [bne_iff_ne, ne_eq]
    exact fun e => h (e ▸ hx)
  simp [partitionEq, this]

theorem strip_of_name {n : Bytes} (h : Name n) : strip n = n := by
  obtain ⟨-, -, -, h1, h2, h3, h4⟩ := h
  have key : ∀ m : Bytes, m.head? ≠ some 32 → m.head? ≠ some 9 → m.dropWhile isWS = m := by
    intro m a b
    cases m with
    | nil => rfl
    | cons c t =>
      have hc : isWS c = false := by
        simp only [List.head?_cons, ne_eq, Option.some.injEq] at a b
        simp [isWS, SPACE, TAB, a, b]
      simp [hc]
  unfold strip lstrip rstrip
  rw [key n h1 h2, key n.reverse (by rwa [List.head?_reverse]) (by rwa [List.head?_reverse]),
    List.reverse_reverse]

theorem ends_of {m : Bytes} (h1 : m.head? ≠ some 32) (h2 : m.head? ≠ some 9) :
    ∀ c, m.head? = some c → isWS c = false := by
  intro c hc
  have a : c ≠ 32 := fun e => h1 (e ▸ hc)
  have b : c ≠ 9 := fun e => h2 (e ▸ hc)
  simp [isWS, SPACE, TAB, a, b]

theorem lasts_of {m : Bytes} (h1 : m.getLast? ≠ some 32) (h2 : m.getLast? ≠ some 9) :
    ∀ c, m.getLast? = some c → isWS c = false := by
  intro c hc
  have a : c ≠ 32 := fun e => h1 (e ▸ hc)
  have b : c ≠ 9 := fun e => h2 (e ▸ hc)
  simp [isWS, SPACE, TAB, a, b]

theorem body_ends (p : Param) (h : p.quoted = false → Token p.value) :
    (∀ c, (body p).head? = some c → isWS c = false) ∧ (∀ c, (body p).getLast? = some c → isWS c = false) := by
  unfold body
  cases hq : p.quoted with
  | false =>
    obtain ⟨-, -, a, b, c, d⟩ := h hq
    exact ⟨ends_of a b, lasts_of c d⟩
  | true =>
    have hq' : isWS QUOTE = false := by decide
    constructor
    · intro c hc
      simp at hc; rw [← hc]; exact hq'
    · intro c hc
      rw [if_pos rfl, ← List.cons_append, List.getLast?_concat] at hc
      rw [← Option.some.inj hc]; exact hq'

theorem normalize_seg (p : Param) (h : Sent p) :
    normalize (seg p) = lower p.name ++ EQ :: body p := by
  obtain ⟨hn, b1, b2, b3, b4, htok⟩ := h
  obtain ⟨-, -, heq, n1, n2, n3, n4⟩ := id hn
  have w1 := blank_not b1
  have w2 := blank_not b2
  have hk : EQ ∉ p.ws1 ++ p.name ++ p.ws2 := by simp [w1.2.2, w2.2.2, heq]
  have ⟨bh, bl⟩ := body_ends p htok
  -- the key loses its trailing blanks
  have hr : ∃ a, (∀ c ∈ a, isWS c = true) ∧ lower (rstrip (p.ws1 ++ p.name ++ p.ws2)) = a ++ lower p.name := by
    have hrev : (p.ws1 ++ p.name ++ p.ws2).reverse.dropWhile isWS
        = (p.ws1 ++ p.name).reverse.dropWhile isWS := by
      rw [List.reverse_append, List.dropWhile_append_of_pos (by simpa using isWS_blank b2)]
    by_cases h0 : p.name = []
    · refine ⟨[], by simp, ?_⟩
      have : (p.ws1 ++ p.name).reverse.dropWhile isWS = [] :=
        dropWhile_all _ _ (by simpa [h0] using isWS_blank b1)
      unfold rstrip
      rw [hrev, this, h0]; rfl
    · refine ⟨p.ws1, isWS_blank b1, ?_⟩
      have : (p.ws1 ++ p.name).reverse.dropWhile isWS = (p.ws1 ++ p.name).reverse := by
        have := dropWhile_blank [] (p.ws1 ++ p.name).reverse (by simp) fun c hc => by
          rw [List.head?_reverse, getLast_app _ _ h0] at hc
          exact lasts_of n3 n4 c hc
        simpa using this
      unfold rstrip
      rw [hrev, this, List.reverse_reverse]
      have := lower_blank b1
      unfold lower at this ⊢
      rw [List.map_append, this]
  -- the value loses its leading blanks, and its trailing ones when it starts at once
  have hl : ∃ z, (∀ c ∈ z, isWS c = true) ∧ lstrip (p.ws3 ++ body p ++ p.ws4) = body p ++ z := by
    by_cases h0 : body p = []
    · refine ⟨[], by simp, ?_⟩
      rw [h0]
      refine dropWhile_all _ _ fun c hc => ?_
      rcases List.mem_append.1 hc with e | e
      · exact isWS_blank b3 c (by simpa using e)
      · exact isWS_blank b4 c e
    · refine ⟨p.ws4, isWS_blank b4, ?_⟩
      rw [List.append_assoc]
      refine dropWhile_blank _ _ (isWS_blank b3) fun c hc => bh c ?_
      cases hb : body p with
      | nil => exact absurd hb h0
      | cons x t => rw [hb] at hc; simpa using hc
  obtain ⟨a, ha, er⟩ := hr
  obtain ⟨z, hz, el⟩ := hl
  unfold normalize seg
  rw [partition_at _ _ hk]
  simp only [if_true]
  rw [er, el, show a ++ lower p.name ++ [EQ] ++ (body p ++ z) = a ++ (lower p.name ++ EQ :: body p) ++ z by simp]
  refine strip_wrap a _ z ha hz (by simp) ?_ ?_
  · intro c hc
    cases hp : p.name with
    | nil =>
      rw [hp] at hc
      simp [lower] at hc; rw [← hc]; decide
    | cons x t =>
      rw [hp] at hc n1 n2
      have := lower_head (ends_of n1 n2) c
      simp [lower] at hc this
      exact this hc
  · intro c hc
    rw [getLast_app _ _ (by simp)] at hc
    cases hb : body p with
    | nil =>
      rw [hb] at hc
      simp at hc; rw [← hc]; decide
    | cons x t =>
      rw [hb, List.getLast?_cons_cons, ← hb] at hc
      exact bl c hc

/-! ### Unquoting -/

theorem replace2_skip {a b z x : UInt8} (h : x ≠ a) (s : Bytes) :
    replace2 a b z (x :: s) = x :: replace2 a b z s := by
  cases s <;> simp [replace2, h]

/-- `esc` after the first `replace`: only quotes are still escaped. -/
def escQ : Bytes → Bytes
  | [] => []
  | c :: v => if c = QUOTE then BSL :: QUOTE :: escQ v else c :: escQ v

theorem replace_bsl (v : Bytes) : replace2 BSL BSL BSL (esc v) = escQ v := by
  induction v with
  | nil => rfl
  | cons c v ih =>
    by_cases hb : c = BSL
    · subst hb
      simp [esc, escQ, replace2, ih, show BSL ≠ QUOTE by decide]
    by_cases hq : c = QUOTE
    · subst hq
      have h1 : esc (QUOTE :: v) = BSL :: QUOTE :: esc v := by simp [esc]
      have h2 : replace2 BSL BSL BSL (BSL :: QUOTE :: esc v)
          = BSL :: replace2 BSL BSL BSL (QUOTE :: esc v) := by
        simp [replace2, show QUOTE ≠ BSL by decide]
      rw [h1, h2, replace2_skip (by decide), ih]
      simp [escQ]
    · simp [esc, escQ, hb, hq, replace2_skip hb, ih]

theorem escQ_head (v : Bytes) : (escQ v).head? ≠ some QUOTE := by
  cases v with
  | nil => simp [escQ]
  | cons c v =>
    by_cases hq : c = QUOTE
    · simp [escQ, hq, show BSL ≠ QUOTE by decide]
    · simp [escQ, hq]

theorem replace_quote (v : Bytes) : replace2 BSL QUOTE QUOTE (escQ v) = v := by
  induction v with
  | nil => rfl
  | cons c v ih =>
    by_cases hq : c = QUOTE
    · subst hq
      simp [escQ, replace2, ih]
    have h1 : escQ (c :: v) = c :: escQ v := by simp [escQ, hq]
    rw [h1]
    by_cases hb : c = BSL
    · subst hb
      have hh := escQ_head v
      cases he : escQ v with
      | nil => rw [he] at ih; simp [replace2, ← ih]
      | cons y s =>
        rw [he] at ih hh
        have hy : y ≠ QUOTE := fun e => hh (by simp [e])
        simp [replace2, hy, ih]
    · rw [replace2_skip hb, ih]

theorem unquote_quoted (v : Bytes) : unquote (QUOTE :: (esc v ++ [QUOTE])) = v := by
  have h : 2 ≤ (QUOTE :: (esc v ++ [QUOTE])).length
      ∧ (QUOTE :: (esc v ++ [QUOTE])).head? = some QUOTE
      ∧ (QUOTE :: (esc v ++ [QUOTE])).getLast? = some QUOTE := by
    refine ⟨by simp, rfl, ?_⟩
    rw [← List.cons_append, List.getLast?_concat]
  unfold unquote
  rw [if_pos h]
  have : ((QUOTE :: (esc v ++ [QUOTE])).drop 1).dropLast = esc v := by simp
  rw [this, replace_bsl, replace_quote]

theorem unquote_body (p : Param) (h : p.quoted = false → Token p.value) : unquote (body p) = p.value := by
  unfold body
  cases hq : p.quoted with
  | true => exact unquote_quoted p.value
  | false =>
    have hn : ¬p.value.head? = some QUOTE := fun e => (h hq).2.1 (List.mem_of_head? e)
    simp [unquote, hn]

theorem lowerB_spec : ∀ c : UInt8,
    lowerB c = (if (65 ≤ c.toNat ∧ c.toNat ≤ 90) ∨ (192 ≤ c.toNat ∧ c.toNat ≤ 222 ∧ c.toNat ≠ 215)
      then UInt8.ofNat (c.toNat + 32) else c) :=
  forall_u8 _ (by decide +kernel)

theorem lower_spec (s : Bytes) : lower s = specLower s :=
  List.map_congr_left fun c _ => lowerB_spec c

theorem ie6_spec (v : Bytes) : ie6 v = true ↔ FullPath v := by
  unfold ie6 FullPath
  match v with
  | [] => simp [COLON, BSL]
  | [a] => simp [COLON, BSL]
  | [a, b] => simp [COLON, BSL]
  | a :: b :: c :: t => simp [COLON, BSL]

theorem lastPart_snoc (v : Bytes) (c : UInt8) :
    lastPart (v ++ [c]) = if c = 92 then [] else lastPart v ++ [c] := by
  simp [lastPart, List.foldl_append]

theorem afterLastBsl_spec (v : Bytes) : afterLastBsl v = lastPart v := by
  suffices h : ∀ r : Bytes, afterLastBsl r.reverse = lastPart r.reverse by
    simpa using h v.reverse
  intro r
  induction r with
  | nil => rfl
  | cons c r ih =>
    rw [List.reverse_cons, lastPart_snoc, ← ih]
    unfold afterLastBsl
    rw [List.reverse_append, List.reverse_reverse]
    by_cases h : c = 92
    · simp [h, BSL]
    · simp [h, BSL]

/-- What one parameter does to the dictionary: extended syntax (`*`) is ignored. -/
def apply1 (d : Dict) (p : Bytes × Bytes) : Dict :=
  if STAR ∈ p.1 then d else insert d (lower p.1) (stored p.1 p.2)

def pair (p : Param) : Bytes × Bytes := (p.name, p.value)

theorem stored_spec (k v : Bytes) :
    (if lower k = FILENAME ∧ ie6 v = true then afterLastBsl v else v) = stored k v := by
  unfold stored
  simp only [lower_spec, ie6_spec, afterLastBsl_spec, FILENAME]

theorem addSegment_seg (d : Dict) (p : Param) (h : Sent p) :
    addSegment d (normalize (seg p)) = apply1 d (pair p) := by
  have heq : EQ ∉ lower p.name := mem_lower lowerB_eq h.1.2.2.1
  have hstar : STAR ∈ lower p.name ↔ STAR ∈ p.name := by
    constructor
    · intro hm
      obtain ⟨c, hc, he⟩ := List.mem_map.1 hm
      exact lowerB_star c he ▸ hc
    · intro hm
      exact List.mem_map.2 ⟨STAR, hm, by decide⟩
  rw [normalize_seg p h]
  unfold addSegment apply1 pair
  rw [partition_at _ _ heq]
  by_cases hs : STAR ∈ p.name
  · simp [hs, hstar.2 hs]
  · have hst : (lower p.name).contains STAR = false := by simpa using fun hm => hs (hstar.1 hm)
    simp only [hst, Bool.false_eq_true, if_false, if_neg hs, unquote_body p h.2.2.2.2.2, stored_spec]

/-! ### The dictionary -/

theorem firstKeys_snoc (l : List (Bytes × Bytes)) (p : Bytes × Bytes) :
    firstKeys (l ++ [p]) = if p.1 ∈ firstKeys l then firstKeys l else firstKeys l ++ [p.1] := by
  unfold firstKeys
  rw [List.foldl_append]
  rfl

theorem lastVal_snoc (l : List (Bytes × Bytes)) (p : Bytes × Bytes) (k : Bytes) :
    lastVal (l ++ [p]) k = if k = p.1 then p.2 else lastVal l k := by
  unfold lastVal
  by_cases h : k = p.1
  · simp [h]
  · have : (p.1 == k) = false := by simpa using fun e => h e.symm
    simp [this, h]

theorem insert_map (f : Bytes → Bytes) (k v : Bytes) : ∀ ks : List Bytes, ks.Nodup →
    insert (ks.map fun x => (x, f x)) k v
      = (if k ∈ ks then ks else ks ++ [k]).map fun x => (x, if x = k then v else f x) := by
  intro ks
  induction ks with
  | nil => simp [insert]
  | cons x ks ih =>
    intro hn
    rw [List.nodup_cons] at hn
    by_cases h : x = k
    · subst h
      have : ks.map (fun y => (y, f y)) = ks.map (fun y => (y, if y = x then v else f y)) :=
        List.map_congr_left fun y hy => by
          have : y ≠ x := fun e => hn.1 (e ▸ hy)
          simp [this]
      simp [insert, this]
    · have h' : ¬k = x := fun e => h e.symm
      simp only [List.map_cons, insert, if_neg h, ih hn.2, List.mem_cons, h', false_or]
      split <;> simp [h]

theorem firstKeys_nodup (l : List (Bytes × Bytes)) : (firstKeys l).Nodup := by
  suffices h : ∀ (l : List (Bytes × Bytes)) (ks : List Bytes), ks.Nodup →
      (l.foldl (fun ks p => if p.1 ∈ ks then ks else ks ++ [p.1]) ks).Nodup by
    exact h l [] (by simp)
  intro l
  induction l with
  | nil => exact fun _ h => h
  | cons p l ih =>
    intro ks h
    apply ih
    dsimp only
    split
    · exact h
    next hm =>
      rw [List.nodup_append]
      refine ⟨h, by simp, ?_⟩
      intro a ha b hb e
      rw [List.mem_singleton] at hb
      exact hm (hb ▸ e ▸ ha)

theorem dict_spec (l : List (Bytes × Bytes)) :
    l.foldl (fun d p => insert d p.1 p.2) [] = specDict l := by
  suffices h : ∀ r : List (Bytes × Bytes),
      r.reverse.foldl (fun d p => insert d p.1 p.2) [] = specDict r.reverse by
    simpa using h l.reverse
  intro r
  induction r with
  | nil => rfl
  | cons p r ih =>
    rw [List.reverse_cons, List.foldl_append, ih]
    simp only [List.foldl_cons, List.foldl_nil, specDict]
    rw [insert_map _ _ _ _ (firstKeys_nodup _), firstKeys_snoc]
    exact List.map_congr_left fun x _ => by rw [lastVal_snoc]

theorem apply1_plain (ps : List (Bytes × Bytes)) : ∀ d,
    ps.foldl apply1 d = (plain ps).foldl (fun d p => insert d p.1 p.2) d := by
  induction ps with
  | nil => intro d; rfl
  | cons p ps ih =>
    intro d
    by_cases h : STAR ∈ p.1
    · have h' : (42 : UInt8) ∈ p.1 := h
      have e : plain (p :: ps) = plain ps := by simp [plain, h']
      rw [List.foldl_cons, e, ← ih]
      simp [apply1, h]
    · have h' : (42 : UInt8) ∉ p.1 := h
      have e : plain (p :: ps) = (specLower p.1, stored p.1 p.2) :: plain ps := by simp [plain, h']
      rw [List.foldl_cons, e, List.foldl_cons, ← ih]
      simp [apply1, h, lower_spec]

/-- **Round trip.** A content type and any list of parameters, written with
quoted-string or bare values and optional spaces and tabs, parse back to the lower-cased type and, in order of first
appearance, one entry per lower-cased plain name holding the last value given:
no value can add, remove or overwrite another parameter, whatever bytes it holds.
`name*` parameters are ignored (RFC 7578 §4.2), and the only value ever changed
is a `filename` that looks like a Windows full path, cut after its last `\`. -/
def HeaderRoundTrip : Prop :=
  ∀ (ct : Bytes) (ps : List Param), Name ct → (∀ p ∈ ps, Sent p) →
    parseOptionsHeader (encode ct ps) = (specLower ct, specDict (plain (ps.map pair)))

theorem headerRoundTrip_proven : HeaderRoundTrip := by
  intro ct ps hct hps
  have hstrip := strip_of_name hct
  cases ps with
  | nil =>
    have he : encode ct [] = ct := by simp [encode]
    have hd : specDict (plain (([] : List Param).map pair)) = [] := rfl
    rw [he, hd, ← lower_spec]
    by_cases h0 : ct = []
    · subst h0; rfl
    have hsemi : ct.contains SEMI = false := by simpa using hct.1
    have hlow : strip (lower ct) = lower ct := by
      have ⟨hl, hr⟩ := lstrip_id_of_strip hstrip
      have h1 : lstrip (lower ct) = lower ct := lstrip_lower hl
      have h2 : rstrip (lower ct) = lower ct := by
        have e : lstrip ct.reverse = ct.reverse := by
          have := congrArg List.reverse hr
          simpa [rstrip, lstrip] using this
        have := congrArg List.reverse (lstrip_lower e)
        simpa [rstrip, lstrip, lower, List.map_reverse] using this
      unfold strip
      rw [h1, h2]
    simp [parseOptionsHeader, h0, show SEMI ∉ ct from hct.1, hlow]
  | cons p ps =>
    rw [← lower_spec, ← dict_spec, ← apply1_plain]
    have hne : encode ct (p :: ps) ≠ [] := by simp [encode, param]
    have hsemi : (encode ct (p :: ps)).contains SEMI = true := by
      simp [encode, param]
    have hscan : scan false false [] (encode ct (p :: ps)) = ct :: (p :: ps).map seg := by
      unfold encode
      rw [scan_plain _ _ hct.1 hct.2.1, scan_params _ hps]
      simp
    have hfold : ∀ (l : List Param), (∀ q ∈ l, Sent q) → ∀ d,
        ((l.map seg).map normalize).foldl addSegment d = (l.map pair).foldl apply1 d := by
      intro l
      induction l with
      | nil => intro _ d; rfl
      | cons q l ih =>
        intro h d
        simp only [List.map_cons, List.foldl_cons]
        rw [addSegment_seg d q (h q (by simp)), ih (fun r hr => h r (by simp [hr]))]
    have hnorm : normalize ct = ct := by
      simp [normalize, partition_none ct hct.2.2.1, hstrip]
    unfold parseOptionsHeader parseparam
    rw [if_neg hne, hsemi, hscan]
    simp only [Bool.not_true, Bool.false_eq_true, if_false, List.map_cons (a := ct), hnorm]
    rw [hfold _ hps]

end UserModels.Header

namespace UserModels.HeaderFile

open UserModels

theorem basename_noSep (nt : Bool) (p : Bytes) : ∀ c ∈ basename nt p, isSep nt c = false := by
  have h : ∀ (b : Bool) (q : Bytes), ∀ c ∈ afterLastSep b q, isSep b c = false := by
    intro b q c hc
    unfold afterLastSep at hc
    rw [List.mem_reverse] at hc
    have : ∀ l : Bytes, ∀ x ∈ l.takeWhile (fun c => !isSep b c), isSep b x = false := by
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
        · simp at hx
    exact this _ c hc
  unfold basename
  cases nt <;> simp only [Bool.false_eq_true, if_true, if_false]
  · exact h false p
  · exact h true _

theorem stripDrives_spec : ∀ s : Bytes,
    (∀ c ∈ stripDrives s, c ∈ s) ∧ (stripDrives s)[1]? ≠ some COLON
  | [] => by simp [stripDrives]
  | [a] => by simp [stripDrives]
  | a :: b :: rest => by
    have ih := stripDrives_spec rest
    by_cases h : b = COLON
    · have e : stripDrives (a :: b :: rest) = stripDrives rest := by simp [stripDrives, h]
      rw [e]
      exact ⟨fun c hc => by simp [ih.1 c hc], ih.2⟩
    · have e : stripDrives (a :: b :: rest) = a :: b :: rest := by simp [stripDrives, h]
      rw [e]
      exact ⟨fun _ hc => hc, by simpa using h⟩

theorem splitext_append (p : Bytes) : (splitext p).1 ++ (splitext p).2 = p := by
  unfold splitext
  split
  · simp
  · dsimp only
    split <;> simp

theorem splitext_prefix (p : Bytes) : (splitext p).1 <+: p :=
  ⟨(splitext p).2, splitext_append p⟩

theorem saveName_sub (nt keep : Bool) (name : Bytes) : saveName nt keep name <+: clientBase nt name := by
  unfold saveName
  cases keep
  · exact splitext_prefix _
  · simp [splitext_append]

theorem afterLastSep_noSep (nt : Bool) (p : Bytes) (h : ∀ c ∈ p, isSep nt c = false) :
    afterLastSep nt p = p := by
  unfold afterLastSep
  have : p.reverse.takeWhile (fun c => !isSep nt c) = p.reverse := by
    have hall : ∀ x ∈ p.reverse, (!isSep nt x) = true := by
      intro x hx; simp [h x (by simpa using hx)]
    have := List.takeWhile_append_of_pos (p := fun c => !isSep nt c) (l₂ := []) hall
    simpa using this
  rw [this, List.reverse_reverse]

/-! ### The specification of the saved name, independent of the mirror -/

/-- A path separator: `/`, and on Windows also `\`. -/
def sepB (nt : Bool) (c : UInt8) : Bool := decide (c = 47 ∨ (nt = true ∧ c = 92))

/-- The part after the last separator. -/
def lastComp (nt : Bool) (p : Bytes) : Bytes := p.foldl (fun acc c => if sepB nt c then [] else acc ++ [c]) []

/-- Drop leading `x:` drive prefixes. -/
def dropPairs : Bytes → Bytes
  | a :: b :: r => if b = 58 then dropPairs r else a :: b :: r
  | s => s

/-- Where the server name of a UNC path starts: after `\\`, or after `\\?\UNC\`. -/
def uncStart (p : Bytes) : Nat :=
  if (p.take 8).map (fun c => if c = 47 then 92 else if 97 ≤ c.toNat ∧ c.toNat ≤ 122 then UInt8.ofNat (c.toNat - 32) else c)
      = [92, 92, 63, 92, 85, 78, 67, 92] then 8 else 2

/-- A Windows `\\server\share` with nothing after it (or less): no file name at all. -/
def BareShare (p : Bytes) : Prop :=
  (p[0]?.any (sepB true)) = true ∧ (p[1]?.any (sepB true)) = true ∧ (p.drop (uncStart p)).countP (sepB true) < 2

instance (p : Bytes) : Decidable (BareShare p) := by unfold BareShare; infer_instance

/-- The client's name without its directories (and, on Windows, drives). -/
def specBase (nt : Bool) (name : Bytes) : Bytes :=
  if nt then (if BareShare name then [] else dropPairs (lastComp true name)) else lastComp false name

/-- `r` is `b` without its extension: the last `.` and what follows go, unless
only dots precede it. -/
def IsRoot (b r : Bytes) : Prop :=
  (∃ e, b = r ++ 46 :: e ∧ (46 : UInt8) ∉ e ∧ ∃ c ∈ r, c ≠ 46)
    ∨ (r = b ∧ ∀ p e, b = p ++ 46 :: e → (46 : UInt8) ∉ e → ∀ c ∈ p, c = 46)

/-- `n` is the name under which a client's `name` should be saved. -/
def Saved (nt keepExt : Bool) (name n : Bytes) : Prop :=
  (keepExt = true → n = specBase nt name) ∧ (keepExt = false → IsRoot (specBase nt name) n)

/-- `dir` ready to have a file name appended. -/
def withSlash (dir : Bytes) : Bytes := if dir = [] ∨ dir.getLast? = some 47 then dir else dir ++ [47]

/-! ### The mirror meets it -/

theorem isSep_sepB (nt : Bool) (c : UInt8) : isSep nt c = sepB nt c := by
  revert c
  cases nt <;> exact UserModels.Header.forall_u8 _ (by decide +kernel)

theorem lastComp_snoc (nt : Bool) (p : Bytes) (c : UInt8) :
    lastComp nt (p ++ [c]) = if sepB nt c then [] else lastComp nt p ++ [c] := by
  simp [lastComp, List.foldl_append]

theorem afterLastSep_spec (nt : Bool) (p : Bytes) : afterLastSep nt p = lastComp nt p := by
  suffices h : ∀ r : Bytes, afterLastSep nt r.reverse = lastComp nt r.reverse by
    simpa using h p.reverse
  intro r
  induction r with
  | nil => rfl
  | cons c r ih =>
    rw [List.reverse_cons, lastComp_snoc, ← ih]
    unfold afterLastSep
    rw [List.reverse_append, List.reverse_reverse]
    cases h : sepB nt c <;> simp [isSep_sepB, h]

theorem lastComp_after_sep (nt : Bool) (a b : Bytes) (s : UInt8) (h : sepB nt s = true) :
    lastComp nt (a ++ s :: b) = lastComp nt b := by
  simp [lastComp, List.foldl_append, h]

theorem lastComp_drop (nt : Bool) (p : Bytes) (k : Nat) (c : UInt8) (hk : p[k]? = some c)
    (h : sepB nt c = true) : lastComp nt (p.drop (k + 1)) = lastComp nt p := by
  obtain ⟨hlt, he⟩ := List.getElem?_eq_some_iff.1 hk
  have : p = p.take k ++ c :: p.drop (k + 1) := by
    rw [← he, ← List.drop_eq_getElem_cons hlt, List.take_append_drop]
  conv => rhs; rw [this]
  rw [lastComp_after_sep nt _ _ _ h]

theorem dropPairs_spec : ∀ s : Bytes, stripDrives s = dropPairs s
  | [] => by simp [stripDrives, dropPairs]
  | [a] => by simp [stripDrives, dropPairs]
  | a :: b :: r => by
    simp only [stripDrives, dropPairs, dropPairs_spec r, COLON, beq_iff_eq]

theorem findIdx_count (q : UInt8 → Bool) : ∀ l : Bytes,
    (l.findIdx? q = none → l.countP q = 0) ∧
    ∀ k, l.findIdx? q = some k → ∃ c, l[k]? = some c ∧ q c = true ∧ l.countP q = (l.drop (k + 1)).countP q + 1
  | [] => by simp
  | x :: l => by
    have ih := findIdx_count q l
    rw [List.findIdx?_cons]
    by_cases h : q x = true
    · simp [h]
    · simp only [h, if_neg, Bool.false_eq_true, not_false_eq_true, Option.map_eq_none_iff, Option.map_eq_some_iff,
        List.countP_cons_of_neg]
      refine ⟨ih.1, ?_⟩
      rintro k ⟨j, hj, rfl⟩
      obtain ⟨c, h1, h2, h3⟩ := ih.2 j hj
      exact ⟨c, by simpa using h1, h2, by simpa using h3⟩

def norm (c : UInt8) : UInt8 := if c == SLASH then BSL else c

theorem norm_bsl : ∀ c : UInt8, (norm c == BSL) = sepB true c :=
  UserModels.Header.forall_u8 _ (by decide +kernel)

theorem find_norm (p : Bytes) (i : Nat) :
    (findFrom (p.map norm) i = none → (p.drop i).countP (sepB true) = 0) ∧
    ∀ j, findFrom (p.map norm) i = some j → i ≤ j ∧ ∃ c, p[j]? = some c ∧ sepB true c = true
      ∧ (p.drop i).countP (sepB true) = (p.drop (j + 1)).countP (sepB true) + 1 := by
  have e : (((p.map norm).drop i).findIdx? (· == BSL)) = (p.drop i).findIdx? (sepB true) := by
    rw [← List.map_drop, List.findIdx?_map]
    congr 1
    funext c
    exact norm_bsl c
  unfold findFrom
  rw [e]
  have h := findIdx_count (sepB true) (p.drop i)
  refine ⟨fun hn => h.1 (by simpa using hn), fun j hj => ?_⟩
  obtain ⟨k, hk, rfl⟩ := Option.map_eq_some_iff.1 hj
  obtain ⟨c, h1, h2, h3⟩ := h.2 k hk
  refine ⟨by omega, c, ?_, h2, ?_⟩
  · rw [List.getElem?_drop] at h1; rwa [Nat.add_comm]
  · rw [h3, List.drop_drop]; congr 3; omega

theorem uncUpper : ∀ c : UInt8, upperB (norm c)
    = (if c = 47 then 92 else if 97 ≤ c.toNat ∧ c.toNat ≤ 122 then UInt8.ofNat (c.toNat - 32) else c) :=
  UserModels.Header.forall_u8 _ (by decide +kernel)

theorem take1_norm (l : Bytes) : (l.map norm).take 1 = [BSL] ↔ l[0]?.any (sepB true) = true := by
  cases l with
  | nil => simp
  | cons c t => simp [← norm_bsl]

theorem basename_nt (name : Bytes) :
    basename true name = if BareShare name then [] else
      (if (name.map norm).take 1 ≠ [BSL] ∧ ((name.map norm).drop 1).take 1 = [COLON]
          ∧ ((name.map norm).drop 2).take 1 ≠ [BSL] then lastComp true (name.drop 2) else lastComp true name) := by
  have e1 : basename true name = lastComp true (ntTail name) := by
    simp [basename, afterLastSep_spec]
  have en : name.map (fun c => if c == SLASH then BSL else c) = name.map norm := rfl
  have t1 : (name.map norm).take 1 = [BSL] ↔ name[0]?.any (sepB true) = true := take1_norm name
  have t2 : ((name.map norm).drop 1).take 1 = [BSL] ↔ name[1]?.any (sepB true) = true := by
    rw [← List.map_drop, take1_norm, List.getElem?_drop]
  have hs : (if ((name.map norm).take 8).map upperB = uncPrefix then 8 else 2) = uncStart name := by
    have : ((name.map norm).take 8).map upperB
        = (name.take 8).map (fun c => if c = 47 then 92
            else if 97 ≤ c.toNat ∧ c.toNat ≤ 122 then UInt8.ofNat (c.toNat - 32) else c) := by
      rw [← List.map_take, List.map_map]
      exact List.map_congr_left fun c _ => uncUpper c
    simp only [this, uncStart, uncPrefix, BSL]
  have drop1 : ∀ k, name[k]?.any (sepB true) = true → lastComp true (name.drop (k + 1)) = lastComp true name := by
    intro k hk
    cases h : name[k]? with
    | none => simp [h] at hk
    | some c => exact lastComp_drop true name k c h (by simpa [h] using hk)
  rw [e1]
  simp only [ntTail, en, hs]
  by_cases a : (name.map norm).take 1 = [BSL]
  · have a' := t1.1 a
    by_cases b : ((name.map norm).drop 1).take 1 = [BSL]
    · have b' := t2.1 b
      rw [if_pos a, if_pos b]
      have h1 := find_norm name (uncStart name)
      cases f1 : findFrom (name.map norm) (uncStart name) with
      | none =>
        have : BareShare name := ⟨a', b', by have := h1.1 f1; omega⟩
        simp [this, lastComp]
      | some i =>
        obtain ⟨-, c, -, -, n1⟩ := h1.2 i f1
        have h2 := find_norm name (i + 1)
        dsimp only
        cases f2 : findFrom (name.map norm) (i + 1) with
        | none =>
          have : BareShare name := ⟨a', b', by have := h2.1 f2; omega⟩
          simp [this, lastComp]
        | some j =>
          obtain ⟨-, d, hd, hsd, n2⟩ := h2.2 j f2
          have : ¬BareShare name := fun h => by have := h.2.2; omega
          dsimp only
          rw [if_neg this, if_neg (fun h => h.1 a), lastComp_drop true name j d hd hsd]
    · have : ¬BareShare name := fun h => b (t2.2 h.2.1)
      rw [if_pos a, if_neg b, if_neg this, if_neg (fun h => h.1 a)]
      exact drop1 0 a'
  · have : ¬BareShare name := fun h => a (t1.2 h.1)
    rw [if_neg a, if_neg this]
    by_cases c : ((name.map norm).drop 1).take 1 = [COLON]
    · rw [if_pos c]
      by_cases d : ((name.map norm).drop 2).take 1 = [BSL]
      · rw [if_pos d, if_neg (fun h => h.2.2 d)]
        apply drop1 2
        rw [← List.map_drop, take1_norm, List.getElem?_drop] at d
        exact d
      · rw [if_neg d, if_pos ⟨a, c, d⟩]
    · rw [if_neg c, if_neg (fun h => c h.2.1)]

theorem clientBase_spec (nt : Bool) (name : Bytes) : clientBase nt name = specBase nt name := by
  cases nt with
  | false => simp [clientBase, specBase, basename, afterLastSep_spec]
  | true =>
    have e : clientBase true name = stripDrives (basename true name) := rfl
    rw [e, dropPairs_spec, basename_nt]
    unfold specBase
    simp only [if_true]
    by_cases hb : BareShare name
    · simp [hb, dropPairs]
    rw [if_neg hb, if_neg hb]
    split
    next h =>
      match name, h with
      | [], h => simp [COLON] at h
      | [x], h => simp [COLON] at h
      | x :: y :: r, h =>
        obtain ⟨h0, h1, h2⟩ := h
        have hy : y = 58 := by
          have : norm y = 58 := by simpa [COLON] using h1
          unfold norm at this
          split at this
          · exact absurd this (by decide)
          · exact this
        subst hy
        have hx : sepB true x = false := by
          rw [← norm_bsl]
          simpa using h0
        have : lastComp true (x :: 58 :: r) = if r.any (sepB true) then lastComp true r else x :: 58 :: r := by
          have gen : ∀ (r acc pre : Bytes),
              r.foldl (fun acc c => if sepB true c then [] else acc ++ [c]) (pre ++ acc)
                = if r.any (sepB true) then r.foldl (fun acc c => if sepB true c then [] else acc ++ [c]) acc
                  else pre ++ (acc ++ r) := by
            intro r
            induction r with
            | nil => intro acc pre; simp
            | cons c r ih =>
              intro acc pre
              cases hc : sepB true c
              · simp only [List.foldl_cons, hc, Bool.false_eq_true, if_false, List.any_cons, Bool.false_or,
                  List.append_assoc, ih (acc ++ [c]) pre, List.singleton_append]
              · simp [hc]
          have := gen r [] [x, 58]
          simp only [List.append_nil, List.nil_append] at this
          unfold lastComp
          simp only [List.foldl_cons, hx, Bool.false_eq_true, if_false, List.nil_append,
            show sepB true 58 = false by decide, List.singleton_append]
          rw [this]; rfl
        rw [this]
        simp only [List.drop_succ_cons, List.drop_zero]
        split
        · rfl
        next hn =>
          have : lastComp true r = r := by
            rw [← afterLastSep_spec]
            apply afterLastSep_noSep
            intro c hc
            rw [isSep_sepB]
            simp only [List.any_eq_true, not_exists, not_and, Bool.not_eq_true] at hn
            exact hn c hc
          rw [this, dropPairs]
          simp
    · rfl

theorem uniq_dot {a b e e' : Bytes} (h : a ++ (46 : UInt8) :: e = b ++ 46 :: e')
    (h1 : (46 : UInt8) ∉ e) (h2 : (46 : UInt8) ∉ e') : a = b := by
  have key : ∀ (x y : Bytes), (46 : UInt8) ∉ y → (x ++ 46 :: y).reverse.dropWhile (· != 46) = 46 :: x.reverse := by
    intro x y hy
    have hall : ∀ c ∈ y.reverse, (c != 46) = true := by
      intro c hc
      simp only [bne_iff_ne, ne_eq]
      exact fun e => hy (e ▸ by simpa using hc)
    rw [List.reverse_append, List.reverse_cons, List.append_assoc, List.dropWhile_append_of_pos hall]
    simp
  have := congrArg (fun l => l.reverse.dropWhile (· != (46 : UInt8))) h
  simp only [key a e h1, key b e' h2, List.cons.injEq, true_and] at this
  simpa using congrArg List.reverse this

theorem splitext_root (b : Bytes) : IsRoot b (splitext b).1 := by
  unfold splitext
  cases h : b.reverse.findIdx? (· == DOT) with
  | none =>
    refine Or.inr ⟨rfl, fun p e hb _ => ?_⟩
    rw [List.findIdx?_eq_none_iff] at h
    have := h 46 (by rw [hb]; simp)
    simp [DOT] at this
  | some k =>
    obtain ⟨hk, hd, hmin⟩ := List.findIdx?_eq_some_iff_getElem.1 h
    rw [List.length_reverse] at hk
    have hlen : b.length - 1 - k < b.length := by omega
    have hget : b[b.length - 1 - k] = 46 := by
      simpa [DOT, List.getElem_reverse] using hd
    have hdec : b = b.take (b.length - 1 - k) ++ 46 :: b.drop (b.length - 1 - k + 1) := by
      rw [← hget, ← List.drop_eq_getElem_cons hlen, List.take_append_drop]
    have hfree : (46 : UInt8) ∉ b.drop (b.length - 1 - k + 1) := by
      intro hm
      obtain ⟨i, hi, he⟩ := List.getElem_of_mem hm
      rw [List.length_drop] at hi
      rw [List.getElem_drop] at he
      have hj : b.length - 1 - (b.length - 1 - k + 1 + i) < k := by omega
      apply hmin _ hj
      rw [List.getElem_reverse]
      have : b.length - 1 - (b.length - 1 - (b.length - 1 - k + 1 + i)) = b.length - 1 - k + 1 + i := by omega
      simp [this, he, DOT]
    dsimp only
    split
    next ha =>
      refine Or.inl ⟨b.drop (b.length - 1 - k + 1), hdec, hfree, ?_⟩
      obtain ⟨c, hc, hn⟩ := List.any_eq_true.1 ha
      exact ⟨c, hc, by simpa [DOT] using hn⟩
    next ha =>
      refine Or.inr ⟨rfl, fun p e hb he c hc => ?_⟩
      have : p = b.take (b.length - 1 - k) := uniq_dot (hb.symm.trans hdec) he hfree
      rw [this] at hc
      simp only [List.any_eq_true, not_exists, not_and] at ha
      have := ha c hc
      simpa [DOT] using this

theorem saveName_saved (nt keep : Bool) (name : Bytes) : Saved nt keep name (saveName nt keep name) := by
  unfold Saved saveName
  rw [clientBase_spec]
  cases keep
  · exact ⟨by simp, fun _ => splitext_root _⟩
  · exact ⟨fun _ => splitext_append _, by simp⟩

theorem saveName_clean (nt keep : Bool) (name : Bytes) :
    (∀ c ∈ saveName nt keep name, isSep nt c = false)
      ∧ (nt = true → (saveName nt keep name)[1]? ≠ some COLON) := by
  have hp := saveName_sub nt keep name
  refine ⟨?_, ?_⟩
  · intro c hc
    have hc' := hp.subset hc
    unfold clientBase at hc'
    cases nt <;> simp only [Bool.false_eq_true, if_true, if_false] at hc'
    · exact basename_noSep false name c hc'
    · exact basename_noSep true name c ((stripDrives_spec _).1 c hc')
  · intro hnt h
    subst hnt
    obtain ⟨z, hz⟩ := hp
    have h2 := (stripDrives_spec (basename true name)).2
    apply h2
    have : clientBase true name = stripDrives (basename true name) := rfl
    rw [← this, ← hz]
    have hlen : 1 < (saveName true keep name).length := by
      rcases Nat.lt_or_ge 1 (saveName true keep name).length with h1 | h1
      · exact h1
      · rw [List.getElem?_eq_none h1] at h; cases h
    rw [List.getElem?_append_left hlen]; exact h

theorem join_clean (dir n : Bytes) (h : ∀ c ∈ n, isSep false c = false) :
    joinPosix dir n = withSlash dir ++ n := by
  have h0 : n.head? ≠ some SLASH := by
    intro e
    have := h SLASH (List.mem_of_head? e)
    simp [isSep] at this
  unfold joinPosix withSlash
  rw [if_neg h0]
  by_cases c : dir = [] ∨ dir.getLast? = some 47
  · rw [if_pos c, if_pos (show dir = [] ∨ dir.getLast? = some SLASH from c)]
  · rw [if_neg c, if_neg (show ¬(dir = [] ∨ dir.getLast? = some SLASH) from c)]
    simp [SLASH]

theorem last_join (dir n : Bytes) (h : ∀ c ∈ n, isSep false c = false) :
    afterLastSep false (withSlash dir ++ n) = n := by
  have hn : afterLastSep false n = n := afterLastSep_noSep false n h
  have hall : ∀ x ∈ n.reverse, (!isSep false x) = true := by
    intro x hx; simp [h x (by simpa using hx)]
  unfold withSlash
  split
  next c =>
    rcases c with c | c
    · simp [c, hn]
    · have hne : dir ≠ [] := by intro e; simp [e] at c
      have : dir = dir.dropLast ++ [47] := by
        rw [List.getLast?_eq_some_getLast hne, Option.some.injEq] at c
        rw [← c, List.dropLast_concat_getLast hne]
      rw [this]
      unfold afterLastSep
      rw [List.reverse_append, List.takeWhile_append_of_pos hall]
      simp [isSep, SLASH]
  next =>
    unfold afterLastSep
    rw [List.reverse_append, List.takeWhile_append_of_pos hall]
    simp [isSep, SLASH]

theorem openKept_eq (fixed : Bool) (busy : Bytes → Bool) (keep : Bool) (dir name : Bytes) (hd : (0 : UInt8) ∉ dir) :
    openKept fixed busy keep dir name =
      let n := saveName false keep name
      if (0 : UInt8) ∈ n then (if fixed then .fileError else .valueError)
      else if n = [] ∨ n = [46] ∨ n = [46, 46] ∨ 255 < n.length ∨ busy (withSlash dir ++ n) = true then .fileError
      else .ok (withSlash dir ++ n) := by
  have hc := (saveName_clean false keep name).1
  have hw : (0 : UInt8) ∈ withSlash dir ↔ False := by
    unfold withSlash
    split <;> simp [hd]
  unfold openKept
  simp only [join_clean _ _ hc, last_join _ _ hc, List.contains_iff_mem, List.mem_append, hw, false_or,
    isDirName, DOT, Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq, or_assoc]

/-- **The file stays in `UPLOAD_DIR`, under the client's base name.** For every
client filename, on posix and Windows, the name joined to `UPLOAD_DIR` is the
client's name without directories and drives (and without its extension unless
extensions are kept), has no separator and no drive prefix; on posix the join is
`UPLOAD_DIR/<that name>` and whatever is opened is exactly that path, never for
`""`, `"."` or `".."`. -/
def FilenameContained : Prop :=
  ∀ (nt keepExt : Bool) (name : Bytes), ∃ n, saveName nt keepExt name = n ∧ Saved nt keepExt name n
    ∧ (∀ c ∈ n, sepB nt c = false)
    ∧ (nt = true → n[1]? ≠ some 58)
    ∧ (nt = false → ∀ dir, joinPosix dir n = withSlash dir ++ n
        ∧ ∀ (fixed : Bool) (busy : Bytes → Bool) (path : Bytes), (0 : UInt8) ∉ dir →
            openKept fixed busy keepExt dir name = .ok path →
              path = withSlash dir ++ n ∧ n ≠ [] ∧ n ≠ [46] ∧ n ≠ [46, 46])

theorem filenameContained_proven : FilenameContained := by
  intro nt keep name
  have hc := saveName_clean nt keep name
  refine ⟨_, rfl, saveName_saved nt keep name, fun c h => by rw [← isSep_sepB]; exact hc.1 c h, hc.2, ?_⟩
  intro hnt dir
  subst hnt
  refine ⟨join_clean _ _ hc.1, fun fixed busy path hd h => ?_⟩
  rw [openKept_eq fixed busy keep dir name hd] at h
  dsimp only at h
  split at h
  · split at h <;> cases h
  split at h
  · cases h
  next hn =>
    simp only [not_or] at hn
    injection h with h
    exact ⟨h.symm, hn.1, hn.2.1, hn.2.2.1⟩

/-- **Which names are saved.** A name without separators (on Windows also without
a drive) keeps its whole self when extensions are kept and loses exactly its
extension otherwise; on posix directories in front of it change nothing. On posix
with the fixed code, for every name: opening raises `FileError` exactly when the
saved name holds a NUL, is `""`, `"."` or `".."`, is over 255 bytes, or the file
system refuses it, and otherwise `UPLOAD_DIR/<name>` is opened. (The original
raises `ValueError` for the NUL.) -/
def FilenameKept : Prop :=
  (∀ (nt : Bool) (name : Bytes), (∀ c ∈ name, sepB nt c = false) → (nt = true → name[1]? ≠ some 58) →
      saveName nt true name = name ∧ IsRoot name (saveName nt false name)
        ∧ (nt = false → ∀ (keepExt : Bool) (dir : Bytes),
            saveName nt keepExt (dir ++ 47 :: name) = saveName nt keepExt name))
  ∧ ∀ (busy : Bytes → Bool) (keepExt : Bool) (dir name : Bytes), (0 : UInt8) ∉ dir →
      ∃ n, Saved false keepExt name n ∧ openKept true busy keepExt dir name =
        if (0 : UInt8) ∈ n ∨ n = [] ∨ n = [46] ∨ n = [46, 46] ∨ 255 < n.length ∨ busy (withSlash dir ++ n) = true
        then .fileError else .ok (withSlash dir ++ n)

theorem specBase_plain (nt : Bool) (name : Bytes) (hsep : ∀ c ∈ name, sepB nt c = false)
    (hcol : nt = true → name[1]? ≠ some 58) : specBase nt name = name := by
  have hl : lastComp nt name = name := by
    rw [← afterLastSep_spec]
    exact afterLastSep_noSep nt name fun c hc => by rw [isSep_sepB]; exact hsep c hc
  cases nt with
  | false => simpa [specBase] using hl
  | true =>
    have hb : ¬BareShare name := by
      intro h
      cases name with
      | nil => simp [BareShare] at h
      | cons c t => simpa [hsep c (by simp)] using h.1
    have hc := hcol rfl
    simp only [specBase, if_true, if_neg hb, hl]
    match name, hc with
    | [], _ => rfl
    | [_], _ => rfl
    | a :: b :: t, h =>
      have : b ≠ 58 := by simpa using h
      simp [dropPairs, this]

theorem filenameKept_proven : FilenameKept := by
  refine ⟨fun nt name hsep hcol => ?_, fun busy keep dir name hd => ?_⟩
  · have hb : clientBase nt name = name := by rw [clientBase_spec, specBase_plain nt name hsep hcol]
    refine ⟨?_, ?_, ?_⟩
    · simp [saveName, hb, splitext_append]
    · have := splitext_root name
      simpa [saveName, hb] using this
    · intro hnt keep dir
      subst hnt
      have : clientBase false (dir ++ 47 :: name) = clientBase false name := by
        simp only [clientBase_spec, specBase, Bool.false_eq_true, if_false]
        exact lastComp_after_sep false dir name 47 (by decide)
      unfold saveName
      rw [this]
  · refine ⟨_, saveName_saved false keep name, ?_⟩
    rw [openKept_eq true busy keep dir name hd]
    dsimp only
    by_cases h : (0 : UInt8) ∈ saveName false keep name
    · simp [h]
    · simp only [h, if_false, false_or]

/-! ### The spill -/

/-- What should happen, call by call, when `n` bytes have been written and `disk`
says whether the file has moved: whether each call raises, and where it ends up. -/
def expect (max : Option Nat) : Nat → Bool → List Op → List Bool × Bool
  | _, disk, [] => ([], disk)
  | n, disk, op :: ops =>
    let n' := if op.isFlush then n else n + op.data.length
    let tries := !disk && (op.isFlush || max.any (fun m => decide (n' > m)))
    let rest := expect max n' (disk || (tries && op.ok)) ops
    ((tries && !op.ok) :: rest.1, rest.2)

/-- The data handed to the file. -/
def given (ops : List Op) : Bytes := (ops.map fun op => if op.isFlush then [] else op.data).flatten

/-- Over any sequence of writes and explicit flushes, with any disk openings
failing and the caller carrying on: the file holds exactly the bytes given,
positioned at the end; a call raises exactly when it had to move the file to disk
and the opening failed; and it is on disk exactly when some such opening
succeeded. -/
def Keeps (fixed : Bool) (max : Option Nat) (ops : List Op) : Prop :=
  let r := run fixed max {} ops
  r.1.obj.content = given ops ∧ r.1.obj.pos = (given ops).length ∧ r.1.written = (given ops).length
    ∧ r.2 = (expect max 0 false ops).1 ∧ r.1.inMemory = !(expect max 0 false ops).2

def SpillKeepsContentOrig : Prop :=
  ∀ (max : Option Nat) (ops : List Op), Keeps false max ops

def SpillKeepsContent : Prop :=
  ∀ (max : Option Nat) (ops : List Op), Keeps true max ops

theorem spillKeepsContentOrig_refuted : ¬SpillKeepsContentOrig := by
  intro h
  have := (h (some 3) [⟨false, [97, 98, 99, 100, 101, 102], false⟩, ⟨false, [88, 89], false⟩]).1
  exact absurd this (by decide)

theorem step_spec (max : Option Nat) (f : FileSt) (acc : Bytes) (op : Op)
    (hc : f.obj.content = acc) (hp : f.obj.pos = acc.length) (hw : f.written = acc.length) :
    let data := if op.isFlush then [] else op.data
    let tries := f.inMemory && (op.isFlush || max.any (fun m => decide ((acc ++ data).length > m)))
    let r := step true max f op
    r.1.obj.content = acc ++ data ∧ r.1.obj.pos = (acc ++ data).length ∧ r.1.written = (acc ++ data).length
      ∧ (!r.2) = (tries && !op.ok) ∧ r.1.inMemory = (f.inMemory && !(tries && op.ok)) := by
  have hw0 : ∀ b : Bytes, Obj.write {} b = ⟨b, b.length⟩ := by
    intro b; cases b <;> simp [Obj.write]
  obtain ⟨⟨content, pos⟩, mem, written⟩ := f
  obtain ⟨isFlush, data, ok⟩ := op
  simp only at hc hp hw
  subst content pos written
  cases isFlush
  · have e : Obj.write ⟨acc, acc.length⟩ data = ⟨acc ++ data, acc.length + data.length⟩ := by
      cases data with
      | nil => simp [Obj.write]
      | cons x t => simp [Obj.write]
    simp only [step, Bool.false_eq_true, if_false, onData, e, Bool.false_or, List.length_append]
    cases mem <;> cases h : max.any (fun m => decide (acc.length + data.length > m)) <;> cases ok <;>
      simp [flush, hw0]
  · cases mem <;> cases ok <;> simp [step, flush, hw0]

theorem spillKeepsContent_proven : SpillKeepsContent := by
  intro max ops
  have gen : ∀ (ops : List Op) (f : FileSt) (acc : Bytes), f.obj.content = acc → f.obj.pos = acc.length →
      f.written = acc.length →
      let r := run true max f ops
      let e := expect max acc.length (!f.inMemory) ops
      r.1.obj.content = acc ++ given ops ∧ r.1.obj.pos = (acc ++ given ops).length
        ∧ r.1.written = (acc ++ given ops).length ∧ r.2 = e.1 ∧ r.1.inMemory = !e.2 := by
    intro ops
    induction ops with
    | nil => intro f acc hc hp hw; simp [run, expect, given, hc, hp, hw]
    | cons op ops ih =>
      intro f acc hc hp hw
      obtain ⟨s1, s2, s3, s4, s5⟩ := step_spec max f acc op hc hp hw
      have := ih _ _ s1 s2 s3
      have hn : (acc ++ if op.isFlush then [] else op.data).length
          = if op.isFlush then acc.length else acc.length + op.data.length := by
        cases op.isFlush <;> simp
      have hg : given (op :: ops) = (if op.isFlush then [] else op.data) ++ given ops := by
        simp [given]
      simp only [run, expect, Bool.not_not]
      rw [hg, ← List.append_assoc]
      refine ⟨this.1, this.2.1, this.2.2.1, ?_⟩
      have hd : (!(step true max f op).1.inMemory)
          = (!f.inMemory || ((f.inMemory && (op.isFlush || max.any (fun m => decide
              ((if op.isFlush then acc.length else acc.length + op.data.length) > m)))) && op.ok)) := by
        rw [s5, ← hn]
        cases f.inMemory <;> simp
      rw [this.2.2.2.1, this.2.2.2.2, s4, hn, hd]
      exact ⟨rfl, rfl⟩
  have := gen ops {} [] rfl rfl rfl
  simpa [Keeps] using this

end UserModels.HeaderFile
