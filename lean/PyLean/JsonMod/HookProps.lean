import PyLean.JsonMod.ApiProps

/-!
Hooks, `JSONDecoder.__init__`, custom encoders, and the properties that stay
open until the binary64 model exists.
-/

namespace PyLean.JsonMod

open PyLean

/-! ### `object_pairs_hook` takes priority -/

/-- Two decoder configurations that the scanners cannot tell apart. -/
structure Same (a b : DCfg) : Prop where
  strict : a.strict = b.strict
  flt : a.parseFloat = b.parseFloat
  int : a.parseIntFn = b.parseIntFn
  con : a.parseConstant = b.parseConstant
  pairs : a.pairsHook = b.pairsHook
  obj : a.pairsHook.isNone → a.objectHook = b.objectHook
  arr : ∀ xs, mkArr a xs = mkArr b xs

theorem Same.parseInt {a b : DCfg} (h : Same a b) (t : PStr) : parseInt a t = parseInt b t := by
  simp only [PyLean.JsonMod.parseInt, h.int]

theorem Same.fin {a b : DCfg} (h : Same a b) (acc : List (PStr × JVal)) : cFinish a acc = cFinish b acc := by
  unfold cFinish
  rw [← h.pairs]
  cases hp : a.pairsHook with
  | some g => rfl
  | none => simp only; rw [h.obj (by simp [hp])]

theorem Same.mkObj {a b : DCfg} (h : Same a b) (acc : List (PStr × JVal)) : pyMkObj a acc = pyMkObj b acc := by
  unfold pyMkObj
  rw [← h.pairs]
  cases hp : a.pairsHook with
  | some g => rfl
  | none => simp only; rw [h.obj (by simp [hp])]

theorem Same.add {a b : DCfg} (h : Same a b) (acc : List (PStr × JVal)) (k : PStr) (v : JVal) :
    cAddPair a acc k v = cAddPair b acc k v := by
  simp only [cAddPair, h.pairs]

theorem Same.matchNumber {a b : DCfg} (h : Same a b) (s : PStr) (i : Nat) :
    cMatchNumber a s i = cMatchNumber b s i := by
  simp only [cMatchNumber, h.flt, h.parseInt]

theorem same_c {a b : DCfg} (h : Same a b) (s : PStr) : ∀ n : Nat,
    (∀ i, cScanOnce a s n i = cScanOnce b s n i) ∧
    (∀ i acc, cArrLoop a s n i acc = cArrLoop b s n i acc) ∧
    (∀ i acc, cObjBody a s n i acc = cObjBody b s n i acc) := by
  intro n
  induction n with
  | zero => exact ⟨fun _ => by simp [cScanOnce], fun _ _ => by simp [cArrLoop], fun _ _ => by simp [cObjBody]⟩
  | succ n ih =>
    obtain ⟨hs, ha, ho⟩ := ih
    refine ⟨fun i => ?_, fun i acc => ?_, fun i acc => ?_⟩
    · simp only [cScanOnce, h.strict, h.fin, cConst, h.con, h.matchNumber, ho, ha, h.arr]
    · simp only [cArrLoop, hs, ha, h.arr]
    · simp only [cObjBody, h.strict, hs, h.add, h.fin, ho]

theorem same_py {a b : DCfg} (h : Same a b) (s : PStr) : ∀ n : Nat,
    (∀ i, pyScanOnce a s n i = pyScanOnce b s n i) ∧
    (∀ i acc, pyArrLoop a s n i acc = pyArrLoop b s n i acc) ∧
    (∀ i acc, pyObjLoop a s n i acc = pyObjLoop b s n i acc) := by
  intro n
  induction n with
  | zero => exact ⟨fun _ => by simp [pyScanOnce], fun _ _ => by simp [pyArrLoop], fun _ _ => by simp [pyObjLoop]⟩
  | succ n ih =>
    obtain ⟨hs, ha, ho⟩ := ih
    refine ⟨fun i => ?_, fun i acc => ?_, fun i acc => ?_⟩
    · simp only [pyScanOnce, pyScanNumber, h.strict, h.mkObj, h.flt, h.con, h.parseInt, ho, ha, h.arr]
    · simp only [pyArrLoop, hs, ha, h.arr]
    · simp only [pyObjLoop, h.strict, hs, h.mkObj, ho]

/-- `object_pairs_hook` takes priority (`JSONDecoder.__init__` docstring,
decoder.py:304-309): when it is given, `object_hook` is never called, for every
document, in both twins. -/
def PairsHookPriority : Prop :=
  ∀ (cfg : DCfg) (g : List (PStr × JVal) → DR JVal) (s : PStr), cfg.pairsHook.isSome = true →
    loadsC { cfg with objectHook := some g } s = loadsC cfg s ∧
    loadsPy { cfg with objectHook := some g } s = loadsPy cfg s

theorem pairsHookPriority_proven : PairsHookPriority := by
  intro cfg g s hp
  have h : Same { cfg with objectHook := some g } cfg :=
    { strict := rfl, flt := rfl, int := rfl, con := rfl, pairs := rfl, arr := fun _ => rfl
      obj := fun hn => by
        exfalso
        cases hq : cfg.pairsHook with
        | none => simp [hq] at hp
        | some _ => simp [hq] at hn }
  constructor
  · have hr : ∀ idx, rawDecodeC { cfg with objectHook := some g } s idx = rawDecodeC cfg s idx := by
      intro idx
      simp only [rawDecodeC, (same_c h s (docFuel s)).1]
    simp only [loadsC, decodeWith, hr]
  · have hr : ∀ idx, rawDecodePy { cfg with objectHook := some g } s idx = rawDecodePy cfg s idx := by
      intro idx
      simp only [rawDecodePy, (same_py h s (docFuel s)).1]
    simp only [loadsPy, decodeWith, hr]

/-! ### `array_hook` -/

/-- `array_hook` replaces the list (`JSONDecoder.__init__` docstring,
decoder.py:311-317): an `array_hook` that gives its list back changes nothing, for
every document and every other option, in both twins; and on `[]` the result is
what the hook does, value or exception, `StopIteration` turned into the
`JSONDecodeError` of `raw_decode`. -/
def ArrayHook : Prop :=
  (∀ (cfg : DCfg) (s : PStr),
    loadsC { cfg with arrayHook := some fun xs => .ok (.arr xs) } s = loadsC { cfg with arrayHook := none } s ∧
    loadsPy { cfg with arrayHook := some fun xs => .ok (.arr xs) } s = loadsPy { cfg with arrayHook := none } s) ∧
  (∀ (cfg : DCfg) (h : List JVal → DR JVal), cfg.arrayHook = some h →
    loadsC cfg [91, 93] = stopToJde (h []) ∧ loadsPy cfg [91, 93] = stopToJde (h []))

theorem arrayHook_proven : ArrayHook := by
  refine ⟨fun cfg s => ?_, fun cfg h hh => ?_⟩
  · have h : Same { cfg with arrayHook := some fun xs => .ok (.arr xs) } { cfg with arrayHook := none } :=
      { strict := rfl, flt := rfl, int := rfl, con := rfl, pairs := rfl, obj := fun _ => rfl
        arr := fun _ => rfl }
    constructor
    · have hr : ∀ idx, rawDecodeC { cfg with arrayHook := some fun xs => .ok (.arr xs) } s idx =
          rawDecodeC { cfg with arrayHook := none } s idx := by
        intro idx
        simp only [rawDecodeC, (same_c h s (docFuel s)).1]
      simp only [loadsC, decodeWith, hr]
    · have hr : ∀ idx, rawDecodePy { cfg with arrayHook := some fun xs => .ok (.arr xs) } s idx =
          rawDecodePy { cfg with arrayHook := none } s idx := by
        intro idx
        simp only [rawDecodePy, (same_py h s (docFuel s)).1]
      simp only [loadsPy, decodeWith, hr]
  · have hm : mkArr cfg [] = h [] := by simp [mkArr, hh]
    constructor
    · have hraw : rawDecodeC cfg [91, 93] ((wsEnd [91, 93] 0 : Nat) : Int) =
          (match stopToJde ((mkArr cfg []).map (·, (2 : Nat))) with
           | .ok (v, e) => .ok (v, (e : Int))
           | .error err => .error err) := rfl
      unfold loadsC decodeWith
      rw [hraw, hm]
      generalize h [] = r
      cases r with
      | ok v => rfl
      | error e => cases e <;> rfl
    · have hraw : rawDecodePy cfg [91, 93] ((wsEnd [91, 93] 0 : Nat) : Int) =
          stopToJde ((mkArr cfg []).map (·, (2 : Int))) := rfl
      unfold loadsPy decodeWith
      rw [hraw, hm]
      generalize h [] = r
      cases r with
      | ok v => rfl
      | error e => cases e <;> rfl

/-! ### `JSONDecoder.__init__` -/

/-- `JSONDecoder.__init__`: `parse_float or float` and its siblings: a false
callable is the same as no callable; the defaults give the default decoder; the
three object and array hooks are kept as given; an unknown keyword is rejected. -/
def DecoderInit : Prop :=
  (decoderInit { strict := some true } = .ok {}) ∧
  (∀ (a : DecArgs), a.kw = [] → ∃ c, decoderInit a = .ok c ∧ c.objectHook = a.objectHook ∧
    c.pairsHook = a.objectPairsHook ∧ c.arrayHook = a.arrayHook) ∧
  (∀ (a : DecArgs) (h : PStr → DR JVal),
    decoderInit { a with parseFloat := some (false, h) } = decoderInit { a with parseFloat := none } ∧
    decoderInit { a with parseInt := some (false, h) } = decoderInit { a with parseInt := none } ∧
    decoderInit { a with parseConstant := some (false, h) } = decoderInit { a with parseConstant := none }) ∧
  (∀ (a : DecArgs) (k : String) (ks : List String),
    decoderInit { a with kw := k :: ks } =
      .error (.typeError s!"JSONDecoder.__init__() got an unexpected keyword argument '{k}'"))

theorem decoderInit_proven : DecoderInit := by
  refine ⟨rfl, fun a ha => ?_, fun a h => ⟨?_, ?_, ?_⟩, fun _ _ _ => rfl⟩
  · simp only [decoderInit, ha]
    exact ⟨_, rfl, rfl, rfl, rfl⟩
  all_goals rfl

/-! ### `_decode_uXXXX` -/

/-- `_decode_uXXXX(s, pos)` reads back every `\uXXXX` the encoders write, and
reports the `u` position when the four digits are not there. -/
def DecodeUXXXX : Prop :=
  (∀ (s : PStr) (p n : Nat) (r : PStr), n < 0x10000 → s.drop p = uEsc n ++ r → decodeUXXXX s (p + 1) = .ok n) ∧
  (∀ (s : PStr) (p : Nat), hex4 s (p + 1) = none → decodeUXXXX s p = .error (.jde "Invalid \\uXXXX escape" (p : Int)))

theorem decodeUXXXX_proven : DecodeUXXXX := by
  refine ⟨fun s p n r hn hs => ?_, fun s p h => ?_⟩
  · have := hex4_uEsc s p n r hs hn
    simp only [decodeUXXXX, show p + 1 + 1 = p + 2 from rfl, this]
  · simp only [decodeUXXXX, h]

/-! ### `encoder_write_string` -/

/-- `encoder_write_string`: with `fast_encode` the C function; with any other
`encoder` its result, which must be a `str`. -/
def EncoderString : Prop :=
  ∀ (cfg : ECfg) (s : PStr),
    (cfg.customEnc = none → cEncStr cfg s = .ok (cStrEnc cfg s)) ∧
    (∀ g, cfg.customEnc = some g →
      (∀ r, g s = .ok (.str r) → cEncStr cfg s = .ok r) ∧
      (∀ t, g s = .ok (.nonstr t) →
        cEncStr cfg s = .error (.typeError s!"encoder() must return a string, not {truncName 80 t}")) ∧
      (∀ e, g s = .error e → cEncStr cfg s = .error e))

theorem encoderString_proven : EncoderString := by
  intro cfg s
  refine ⟨fun hc => cEncStr_std hc s, fun g hg => ⟨fun r h => ?_, fun t h => ?_, fun e h => ?_⟩⟩ <;>
    simp [cEncStr, hg, h]

/-! ### The API twins for `dumps` -/

/-- `json.dumps` with either encoder, for every keyword argument: the same text
or the same exception (type invariants of `ECfg.Ok`, `EVal.ok`). -/
def DumpsApiTwins : Prop :=
  ∀ (a : EncArgs) (cfg : ECfg) (v : EVal), encoderOf a = .ok cfg → cfg.Ok → v.ok = true →
    jsonDumps dumpsPy a v = jsonDumps dumpsC a v

theorem dumpsApiTwins_proven : DumpsApiTwins := by
  intro a cfg v h hO hv
  simp only [jsonDumps, h]
  exact dumpsTwins_proven cfg v hO hv

/-! ### The size of the indent cache -/

/-- Entry `2*k` of the indent cache is `1 + (k + i) * len(indent)` characters
long, for every level the cache has reached; entry `2*k-1` is longer by
`len(item_separator)`. The cache therefore holds about `n^2 * len(indent)`
characters at depth `n`, on top of the text written. -/
def IndentCacheSize : Prop :=
  ∀ (cfg : ECfg) (ind : PStr) (i n : Nat) (c : IndentCache), Cached cfg ind i c n → ∀ k, k ≤ n →
    (writeNewlineIndent k c).length = 1 + (k + i) * ind.length ∧
    (1 ≤ k → (c.getD (2 * k - 1) []).length = cfg.itemSep.length + 1 + (k + i) * ind.length)

theorem indentCacheSize_proven : IndentCacheSize := by
  intro cfg ind i n c h k hk
  constructor
  · have e : k * 2 = 2 * k := by omega
    simp only [writeNewlineIndent, e, List.getD_eq_getElem?_getD, h.nl k hk, Option.getD_some, cNewlineIndent,
      List.length_append, rep_length, List.length_cons, List.length_nil]
  · intro h1
    simp only [List.getD_eq_getElem?_getD, h.sep k h1 hk, Option.getD_some, cSepIndent, cNewlineIndent,
      List.length_append, rep_length, List.length_cons, List.length_nil]
    omega

/-! ### Open properties -/

/-- The text of a float that `NUMBER_RE` takes as a float: what `float.__repr__`
writes for a finite float. -/
def isFloatText (r : PStr) : Bool :=
  match numberRe r with
  | some (i, fr, ex) => (i ++ fr ++ ex == r) && (fr != [] || ex != [])
  | none => false

/-- Open. A finite float comes back through `parse_float`, whose argument is
exactly its `repr`: with the default `float`, `loads(dumps(x)) == x` once
`float(repr(x)) == x` is known from the binary64 model. -/
def RoundTripFloat : Prop :=
  ∀ (cfg : ECfg) (dcfg : DCfg) (b : Nat) (r d : PStr) (j : JVal), Layout cfg → dcfg.Rec →
    fltIsFinite b = true → isFloatText r = true → dcfg.parseFloat r = .ok j →
    dumpsC cfg (.flt b r) = .ok d → loadsPy dcfg d = .ok j ∧ loadsC dcfg d = .ok j

mutual
/-- Every `repr` in a value is float text. -/
def EVal.fltText : EVal → Bool
  | .flt _ r => isFloatText r
  | .list xs => EVal.fltTextList xs
  | .dict kvs => EVal.fltTextItems kvs
  | _ => true
def EVal.fltTextList : List EVal → Bool
  | [] => true
  | x :: xs => EVal.fltText x && EVal.fltTextList xs
def EVal.fltTextItems : List (EKey × EVal) → Bool
  | [] => true
  | (_, x) :: xs => EVal.fltText x && EVal.fltTextItems xs
end

/-- Open. `json-dumps-accepted` for values with floats: any text `dumps` writes,
`NaN` and `Infinity` included, is accepted by `loads`. -/
def DumpsAcceptedFloat : Prop :=
  ∀ (cfg : ECfg) (dcfg : DCfg) (v : EVal) (d : PStr), Layout cfg → dcfg.Rec →
    (∀ t, ∃ j, dcfg.parseFloat t = .ok j) → (∀ t, ∃ j, dcfg.parseConstant t = .ok j) →
    v.ok = true → v.fltText = true → dumpsC cfg v = .ok d →
    ∃ j, loadsPy dcfg d = .ok j ∧ loadsC dcfg d = .ok j

/-- Open. `json.loads` on `bytes`: a `str` whose first two characters are ASCII
and not NUL, encoded with `surrogatepass` in any of the five encodings, decodes to
the result of `json.loads` on the `str`. In UTF-16 a high surrogate followed by a
low surrogate becomes one character (`noSurrPair`, as in `json-roundtrip`). -/
def LoadsBytes : Prop :=
  ∀ (decode : DCfg → PStr → DR JVal) (a : DecArgs) (e : TextEnc) (c0 c1 : Nat) (t : PStr),
    0 < c0 → c0 < 128 → 0 < c1 → c1 < 128 → strOk t = true →
    (∀ le, e = .utf16 le → noSurrPair t = true) →
    jsonLoads decode a (.bytes (e.encode (c0 :: c1 :: t))) = jsonLoads decode a (.str (c0 :: c1 :: t))

/-! ### Proof of `RoundTripFloat` -/

private theorem digitsLen_take_append (r rest : PStr) (hr : digitsLen r = r.length)
    (h0 : ∀ c r', rest = c :: r' → isDigit c = false) :
    digitsLen (r ++ rest) = r.length := by
  induction r with
  | nil =>
    cases rest with
    | nil => rfl
    | cons c r' => simp [digitsLen_cons, h0 c r' rfl]
  | cons d r ih =>
    simp only [List.length_cons, digitsLen_cons] at hr ⊢
    have hd : isDigit d = true := by
      by_cases h : isDigit d = true
      · exact h
      · simp [h] at hr
    have hr' : digitsLen r = r.length := by simp [hd] at hr; omega
    rw [List.cons_append, digitsLen_cons, if_pos hd, ih hr']

private theorem take_digitsLen_all (r : PStr) (h : r.take (digitsLen r) = r) :
    digitsLen r = r.length := by
  have hl := congrArg List.length h
  rw [length_take_digits] at hl
  exact hl

private theorem digitsLen_all_take (l : PStr) : ∀ d ∈ l.take (digitsLen l), isDigit d = true := by
  intro d hd
  obtain ⟨k, hk, rfl⟩ := List.getElem_of_mem hd
  have hk' : k < digitsLen l := by
    rw [List.length_take, Nat.min_eq_left (digitsLen_le l)] at hk; exact hk
  have := digitsLen_digit l 0 k (by simpa using hk')
  simp only [Nat.zero_add] at this
  have hkl : k < l.length := by have := digitsLen_le l; omega
  simpa [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hkl, List.getElem_take] using this

private theorem digitsLen_take_idemp (l : PStr) : digitsLen (l.take (digitsLen l)) = digitsLen l := by
  have := digitsLen_append (l.take (digitsLen l)) [] (digitsLen_all_take l)
  rw [List.append_nil, length_take_digits, show digitsLen [] = 0 from rfl, Nat.add_zero] at this
  exact this

private theorem digitsLen_append_stop (r tail : PStr)
    (h : digitsLen r < r.length → ∃ c r', r.drop (digitsLen r) = c :: r' ∧ isDigit c = false)
    (htail : ∀ c r', tail = c :: r' → isDigit c = false) :
    digitsLen (r ++ tail) = digitsLen r := by
  have hsplit : r ++ tail = r.take (digitsLen r) ++ (r.drop (digitsLen r) ++ tail) := by
    rw [← List.append_assoc, List.take_append_drop]
  rw [hsplit, digitsLen_append _ _ (digitsLen_all_take r), length_take_digits]
  suffices digitsLen (r.drop (digitsLen r) ++ tail) = 0 by omega
  by_cases hlt : digitsLen r < r.length
  · obtain ⟨c', r', hcr, hnd⟩ := h hlt
    rw [hcr, List.cons_append, digitsLen_cons, hnd]; rfl
  · rw [List.drop_eq_nil_of_le (by omega), List.nil_append]
    cases tail with
    | nil => rfl
    | cons c' r' => simp [digitsLen_cons, htail c' r' rfl]

private theorem reInt_append_stop {t1 ip tail : PStr} (hi : reInt t1 = some ip)
    (ht : ip.length < t1.length → ∃ c r', t1.drop ip.length = c :: r' ∧ isDigit c = false)
    (htail : ∀ c r', tail = c :: r' → isDigit c = false) :
    reInt (t1 ++ tail) = some ip := by
  cases t1 with
  | nil => simp [reInt] at hi
  | cons c r =>
    rw [List.cons_append, reInt_cons]
    rw [reInt_cons] at hi
    by_cases h48 : c = 48
    · simp only [h48, ↓reduceIte] at hi ⊢; exact hi
    · by_cases h19 : 49 ≤ c ∧ c ≤ 57
      · simp only [h48, h19, and_self, ↓reduceIte, Option.some.injEq] at hi ⊢
        subst hi
        congr 1
        have hdrop : (c :: r).drop (c :: r.take (digitsLen r)).length = r.drop (digitsLen r) := by
          simp only [List.length_cons, length_take_digits]; rfl
        have hdl := digitsLen_append_stop r tail (fun hlt => by
          obtain ⟨c', r', hcr, hnd⟩ := ht (by simp only [List.length_cons, length_take_digits]; omega)
          rw [hdrop] at hcr; exact ⟨c', r', hcr, hnd⟩) htail
        rw [hdl, List.take_append_of_le_length (digitsLen_le r)]
      · simp [h48, h19] at hi

private theorem digitsLen_eq_append {r tail : PStr} (h : digitsLen r = r.length)
    (ht : ∀ c r', tail = c :: r' → isDigit c = false) :
    digitsLen (r ++ tail) = r.length := digitsLen_take_append r tail h ht

private theorem reExp_append_delim {ex rest : PStr} (h : reExp ex = ex) (hr : Delim rest) :
    reExp (ex ++ rest) = ex := by
  have hd0 : digitsLen rest = 0 := hr.stop.1
  have hr_nd : ∀ c r', rest = c :: r' → isDigit c = false := by
    intro c r' e
    rw [e, digitsLen_cons] at hd0
    by_cases hdig : isDigit c = true <;> simp [hdig] at hd0
    exact Bool.eq_false_iff.mpr hdig
  cases ex with
  | nil => simpa using hr.stop.2.2
  | cons e r =>
    by_cases he : e = 101 ∨ e = 69
    · cases r with
      | nil => rw [reExp_nosign e [] he (by simp)] at h; simp [digitsLen] at h
      | cons c r' =>
        by_cases hc : c = 45 ∨ c = 43
        · rw [reExp_sign e c r' he hc] at h
          rw [List.cons_append, List.cons_append, reExp_sign e c (r' ++ rest) he hc]
          by_cases h0 : digitsLen r' = 0
          · simp [h0] at h
          · simp only [h0, ↓reduceIte, List.cons.injEq, true_and] at h
            have hall := take_digitsLen_all r' h
            have hdl := digitsLen_eq_append hall hr_nd
            rw [hdl]
            have hne : r'.length ≠ 0 := by omega
            simp [hne, h]
        · have hn : ∀ c'' r'', c :: r' = c'' :: r'' → c'' ≠ 45 ∧ c'' ≠ 43 := by
            intro c'' r'' eq; cases eq; exact ⟨fun e' => hc (Or.inl e'), fun e' => hc (Or.inr e')⟩
          have hn' : ∀ c'' r'', (c :: r') ++ rest = c'' :: r'' → c'' ≠ 45 ∧ c'' ≠ 43 := by
            intro c'' r'' eq; simp only [List.cons_append, List.cons.injEq] at eq
            rw [← eq.1]; exact ⟨fun e' => hc (Or.inl e'), fun e' => hc (Or.inr e')⟩
          rw [reExp_nosign e (c :: r') he hn] at h
          rw [List.cons_append, reExp_nosign e ((c :: r') ++ rest) he hn']
          by_cases h0 : digitsLen (c :: r') = 0
          · simp [h0] at h
          · simp only [h0, ↓reduceIte, List.cons.injEq, true_and] at h
            have hall := take_digitsLen_all (c :: r') h
            have hdl := digitsLen_eq_append hall hr_nd
            have hne : (c :: r').length ≠ 0 := by simp
            rw [hdl, if_neg hne, List.take_append_of_le_length (Nat.le_refl _), List.take_length]
    · rw [reExp_not e r he] at h; cases h

private theorem reFrac_head_of_ne {t fr : PStr} (h : reFrac t = fr) (hne : fr ≠ []) :
    ∃ r, fr = 46 :: r := by
  cases t with
  | nil => simp [reFrac] at h; exact absurd h hne
  | cons c r =>
    rw [reFrac_cons] at h
    split at h
    · split at h
      · exact absurd h.symm hne
      · exact ⟨_, h.symm⟩
    · exact absurd h.symm hne

private theorem reExp_head_of_ne {t ex : PStr} (h : reExp t = ex) (hne : ex ≠ []) :
    ∃ e r, ex = e :: r ∧ (e = 101 ∨ e = 69) := by
  cases t with
  | nil => simp [reExp] at h; exact absurd h hne
  | cons e r =>
    by_cases he : e = 101 ∨ e = 69
    · cases r with
      | nil => rw [reExp_nosign e [] he (by simp)] at h; simp [digitsLen] at h; exact absurd h hne
      | cons c r' =>
        by_cases hc : c = 45 ∨ c = 43
        · rw [reExp_sign e c r' he hc] at h
          split at h
          · exact absurd h.symm hne
          · exact ⟨e, _, h.symm, he⟩
        · rw [reExp_nosign e (c :: r') he (by intro c'' r'' eq; cases eq; exact ⟨fun e' => hc (Or.inl e'), fun e' => hc (Or.inr e')⟩)] at h
          split at h
          · exact absurd h.symm hne
          · exact ⟨e, _, h.symm, he⟩
    · rw [reExp_not e r he] at h; exact absurd h.symm hne

private theorem isFloatText_spec {r : PStr} (hr : isFloatText r = true) :
    ∃ i fr ex, numberRe r = some (i, fr, ex) ∧ i ++ fr ++ ex = r ∧ (fr ≠ [] ∨ ex ≠ []) := by
  unfold isFloatText at hr
  cases h : numberRe r with
  | none => rw [h] at hr; cases hr
  | some p =>
    obtain ⟨i, fr, ex⟩ := p
    rw [h] at hr
    simp only [Bool.and_eq_true, beq_iff_eq, Bool.or_eq_true, bne_iff_ne] at hr
    exact ⟨i, fr, ex, rfl, hr.1, hr.2⟩

private theorem reFrac_append_float {t2 fr ex rest : PStr}
    (hfr : reFrac t2 = fr) (heq : t2 = fr ++ ex)
    (hex : ex ≠ [] → ∃ e r, ex = e :: r ∧ (e = 101 ∨ e = 69))
    (hr : Delim rest) :
    reFrac (t2 ++ rest) = fr := by
  have hd0 := hr.stop
  by_cases hne : fr = []
  · subst hne
    rw [List.nil_append] at heq
    rw [heq]
    cases hx : ex with
    | nil =>
      rw [List.nil_append]
      exact hd0.2.1
    | cons e r' =>
      obtain ⟨e', r'', eq, he_or⟩ := hex (by simp [hx])
      rw [hx] at eq; cases eq
      have h46 : e ≠ 46 := by rcases he_or with rfl | rfl <;> decide
      simp [List.cons_append, reFrac_cons, h46]
  · cases t2 with
    | nil => simp [reFrac] at hfr; exact absurd hfr hne
    | cons c r =>
      rw [reFrac_cons] at hfr
      by_cases h46 : c = 46
      · simp only [h46, ↓reduceIte] at hfr
        by_cases h0 : digitsLen r = 0
        · simp [h0] at hfr; exact absurd hfr hne
        · simp only [h0, ↓reduceIte] at hfr
          rw [List.cons_append, reFrac_cons, h46]
          simp only [↓reduceIte]
          have hdrop_fr : r.drop (digitsLen r) = ex := by
            have := congrArg (List.drop fr.length) heq
            rw [← hfr] at this
            simp only [List.length_cons, length_take_digits, List.drop_succ_cons] at this
            rw [List.drop_append_of_le_length (by simp [Nat.min_eq_left (digitsLen_le r)])] at this
            simpa [length_take_digits] using this
          have hdl := digitsLen_append_stop r rest (fun hlt => by
            rw [hdrop_fr]
            cases hx : ex with
            | nil =>
              have := List.drop_eq_nil_iff.mp (hdrop_fr.trans hx)
              omega
            | cons e r' =>
              obtain ⟨e', r'', eq, he_or⟩ := hex (by simp [hx])
              rw [hx] at eq; cases eq
              exact ⟨e, r', rfl, by rcases he_or with rfl | rfl <;> rfl⟩)
            (fun c' r' eq => by
              have h1 := hd0.1; rw [eq, digitsLen_cons] at h1
              by_cases hd : isDigit c' = true <;> simp [hd] at h1
              exact Bool.eq_false_iff.mpr hd)
          rw [hdl, if_neg h0, List.take_append_of_le_length (digitsLen_le r), hfr]
      · simp [h46] at hfr; exact absurd hfr hne

private theorem reFloat_idemp_exp {t : PStr} : reExp (reExp t) = reExp t := by
  cases t with
  | nil => rfl
  | cons e r =>
    by_cases he : e = 101 ∨ e = 69
    · cases r with
      | nil => rw [reExp_nosign e [] he (by simp)]; simp [digitsLen, reExp]
      | cons c r' =>
        by_cases hc : c = 45 ∨ c = 43
        · rw [reExp_sign e c r' he hc]
          split
          · rfl
          · rw [reExp_sign e c _ he hc, digitsLen_take_idemp r']
            simp only [*, ↓reduceIte, List.cons.injEq, true_and]
            rw [List.take_take, Nat.min_self]
        · have hn : ∀ c'' r'', c :: r' = c'' :: r'' → c'' ≠ 45 ∧ c'' ≠ 43 := by
            intro c'' r'' eq; cases eq; exact ⟨fun e' => hc (Or.inl e'), fun e' => hc (Or.inr e')⟩
          rw [reExp_nosign e _ he hn]
          split
          · rfl
          · rename_i h0
            have hdig_c : isDigit c = true := by
              rw [digitsLen_cons] at h0
              by_cases hd : isDigit c = true
              · exact hd
              · simp [hd] at h0
            have hcons : (c :: r').take (digitsLen (c :: r')) = c :: r'.take (digitsLen r') := by
              simp [digitsLen_cons, hdig_c]
            rw [hcons, reExp_nosign e _ he (by
              intro c'' r'' eq; cases eq; exact ⟨fun e' => hc (Or.inl e'), fun e' => hc (Or.inr e')⟩)]
            rw [← hcons, digitsLen_take_idemp (c :: r'), if_neg h0, List.take_take, Nat.min_self]
    · rw [reExp_not e r he]; rfl

private theorem numberRe_float_app {r rest i fr ex : PStr}
    (hn : numberRe r = some (i, fr, ex)) (heq : i ++ fr ++ ex = r)
    (hfe : fr ≠ [] ∨ ex ≠ []) (hd : Delim rest) :
    numberRe (r ++ rest) = some (i, fr, ex) := by
  have hd0 := hd.stop
  have hr_nd : ∀ c r', rest = c :: r' → isDigit c = false := by
    intro c r' e
    have h1 := hd0.1
    rw [e, digitsLen_cons] at h1
    by_cases hdig : isDigit c = true
    · simp [hdig] at h1
    · exact Bool.eq_false_iff.mpr hdig
  unfold numberRe at hn ⊢
  generalize hsg : reSign r = sg at hn
  obtain ⟨sign, t1⟩ := sg
  simp only at hn
  cases hi : reInt t1 with
  | none => rw [hi] at hn; cases hn
  | some ip =>
    rw [hi] at hn
    simp only [Option.some.injEq, Prod.mk.injEq] at hn
    obtain ⟨rfl, rfl, rfl⟩ := hn
    have hsign_eq : r = sign ++ t1 := by
      cases r with
      | nil => simp [reSign] at hsg; obtain ⟨rfl, rfl⟩ := hsg; rfl
      | cons c r' =>
        rw [reSign_cons] at hsg
        by_cases h45 : c = 45
        · simp only [h45, ↓reduceIte, Prod.mk.injEq] at hsg
          obtain ⟨rfl, rfl⟩ := hsg; simp [h45]
        · simp only [h45, ↓reduceIte, Prod.mk.injEq] at hsg
          obtain ⟨rfl, rfl⟩ := hsg; rfl
    have hsg_app : reSign (r ++ rest) = (sign, t1 ++ rest) := by
      cases r with
      | nil =>
        simp [reSign] at hsg; obtain ⟨rfl, rfl⟩ := hsg
        exact absurd hi (by simp [reInt])
      | cons c r' =>
        rw [reSign_cons] at hsg
        rw [List.cons_append, reSign_cons]
        by_cases h45 : c = 45
        · simp only [h45, ↓reduceIte, Prod.mk.injEq] at hsg ⊢
          obtain ⟨rfl, rfl⟩ := hsg; exact ⟨rfl, rfl⟩
        · simp only [h45, ↓reduceIte, Prod.mk.injEq] at hsg ⊢
          obtain ⟨rfl, rfl⟩ := hsg; exact ⟨rfl, rfl⟩
    have hdrop1 : t1 = ip ++ t1.drop ip.length := by
      have htake : ip = t1.take ip.length := by
        cases t1 with
        | nil => simp [reInt] at hi
        | cons c r' =>
          rw [reInt_cons] at hi
          by_cases h48 : c = 48
          · simp [h48] at hi; simp [← hi, h48]
          · by_cases h19 : 49 ≤ c ∧ c ≤ 57
            · simp [h48, h19] at hi; simp [← hi, length_take_digits]
            · simp [h48, h19] at hi
      have hsp := List.take_append_drop ip.length t1
      rw [← htake] at hsp
      exact hsp.symm
    let t2 := t1.drop ip.length
    let fr := reFrac t2
    let ex := reExp (t2.drop fr.length)
    have ht2_eq : t2 = fr ++ ex := by
      have h1 : sign ++ t1 = sign ++ ip ++ fr ++ ex := by rw [← hsign_eq]; exact heq.symm
      rw [hdrop1] at h1
      have h2 := congrArg (List.drop (sign.length + ip.length)) h1
      simpa [List.append_assoc, List.drop_left] using h2
    have ht2_nd : ip.length < t1.length → ∃ c r', t2 = c :: r' ∧ isDigit c = false := by
      intro _
      by_cases hf : fr = []
      · have hex_ne : ex ≠ [] := by rcases hfe with h | h; exact absurd hf h; exact h
        obtain ⟨e, r', he, he_or⟩ := reExp_head_of_ne (t := t2.drop fr.length) (ex := ex) rfl hex_ne
        exact ⟨e, r', by rw [ht2_eq, hf, List.nil_append]; exact he, by rcases he_or with rfl | rfl <;> rfl⟩
      · obtain ⟨r', hfr⟩ := reFrac_head_of_ne (t := t2) (fr := fr) rfl hf
        exact ⟨46, _, by rw [ht2_eq]; change fr ++ ex = _; rw [hfr]; rfl, rfl⟩
    rw [hsg_app]
    simp only [reInt_append_stop hi ht2_nd hr_nd]
    have hdrop_app : (t1 ++ rest).drop ip.length = t2 ++ rest :=
      List.drop_append_of_le_length (reInt_len hi)
    rw [hdrop_app]
    have hfr_app : reFrac (t2 ++ rest) = fr :=
      reFrac_append_float rfl ht2_eq (fun hne => reExp_head_of_ne rfl hne) hd
    rw [hfr_app]
    have hdrop2 : t2.drop fr.length = ex := by
      have := congrArg (List.drop fr.length) ht2_eq
      simpa [List.drop_left] using this
    rw [List.drop_append_of_le_length (reFrac_len t2), hdrop2]
    have hex_self : reExp ex = ex := reFloat_idemp_exp
    rw [reExp_append_delim hex_self hd, hex_self]

private theorem isFloatText_head {r : PStr} (hr : isFloatText r = true) :
    ∃ c r', r = c :: r' ∧ (c = 45 ∨ isDigit c = true) ∧ ¬ (c = 45 ∧ litAt r 0 "-Infinity" = true) := by
  obtain ⟨i, fr, ex, hn, _, _⟩ := isFloatText_spec hr
  unfold numberRe at hn
  generalize hsg : reSign r = sg at hn
  obtain ⟨sign, t1⟩ := sg
  simp only at hn
  cases hi : reInt t1 with
  | none => rw [hi] at hn; cases hn
  | some ip =>
    rw [hi] at hn
    cases t1 with
    | nil => simp [reInt] at hi
    | cons d t1' =>
      have hdig : isDigit d = true := by
        rw [reInt_cons] at hi
        split at hi
        · rename_i h; subst h; rfl
        · split at hi
          · rename_i h; simp [isDigit]; omega
          · cases hi
      cases r with
      | nil => simp [reSign] at hsg
      | cons c r' =>
        rw [reSign_cons] at hsg
        by_cases h45 : c = 45
        · simp only [h45, ↓reduceIte, Prod.mk.injEq] at hsg
          obtain ⟨rfl, hr'⟩ := hsg
          subst h45
          refine ⟨45, r', rfl, Or.inl rfl, ?_⟩
          rintro ⟨_, hl⟩
          have h9 := (lit_twin' (45 :: r') 0 "-Infinity" 9 (by decide) (by decide)).mpr hl
          rw [pySlice_nat] at h9
          have htake : (45 :: r').take 9 = cs "-Infinity" := by simpa using h9
          rw [hr'] at htake
          have h1 : d = 73 := by
            have := congrArg (fun l => l[1]?) htake
            simpa [cs] using this
          rw [h1] at hdig; cases hdig
        · simp only [h45, ↓reduceIte, Prod.mk.injEq] at hsg
          obtain ⟨rfl, h1⟩ := hsg
          cases h1
          exact ⟨d, t1', rfl, Or.inr hdig, fun ⟨e, _⟩ => absurd e h45⟩

private theorem scanOnce_float (dcfg : DCfg) (n : Nat) {s : PStr} {p : Nat} {r rest : PStr} {j : JVal}
    (hr : isFloatText r = true) (hf : dcfg.parseFloat r = .ok j)
    (hs : s.drop p = r ++ rest) (hd : Delim rest) :
    cScanOnce dcfg s (n + 1) p = .ok (j, p + r.length) := by
  obtain ⟨c, r', rfl, hcd, hnotInf⟩ := isFloatText_head hr
  obtain ⟨i, fr, ex, hn, heq, hfe⟩ := isFloatText_spec hr
  have hs' : s.drop p = c :: (r' ++ rest) := by rw [hs]; rfl
  obtain ⟨hlt, _, hg⟩ := char_at hs'
  have hnot : c ≠ 34 ∧ c ≠ 123 ∧ c ≠ 91 ∧ c ≠ 110 ∧ c ≠ 116 ∧ c ≠ 102 ∧ c ≠ 78 ∧ c ≠ 73 := by
    rcases hcd with rfl | hdig
    · decide
    · have : 48 ≤ c ∧ c ≤ 57 := by simp [isDigit] at hdig; exact hdig
      omega
  have hm : ¬ (c = 45 ∧ litAt s p "-Infinity" = true) := by
    rintro ⟨rfl, hl⟩
    apply hnotInf
    refine ⟨rfl, ?_⟩
    have h9 := (lit_twin' s p "-Infinity" 9 (by decide) (by decide)).mpr hl
    rw [pySlice_nat, hs] at h9
    have hlen : (45 :: r').length ≥ 9 ∨ rest = [] := by
      cases hd with
      | inl hnil => exact Or.inr hnil
      | inr hrest =>
        obtain ⟨c', r'', rfl, hc'⟩ := hrest
        by_cases hge : (45 :: r').length ≥ 9
        · exact Or.inl hge
        · exfalso
          have hmem : c' ∈ ((45 :: r') ++ c' :: r'').take 9 := by
            rw [List.take_append]
            simp only [List.mem_append]
            right
            cases h9s : 9 - (45 :: r').length with
            | zero => omega
            | succ m => simp
          rw [h9] at hmem
          have hnotws : isWs c' = false ∧ c' ≠ 44 ∧ c' ≠ 93 ∧ c' ≠ 125 := by
            simp [cs] at hmem
            rcases hmem with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
          rcases hc' with h1 | h1 | h1 | h1
          · rw [hnotws.1] at h1; cases h1
          · exact hnotws.2.1 h1
          · exact hnotws.2.2.1 h1
          · exact hnotws.2.2.2 h1
    rcases hlen with hge | hnil
    · have htake : (45 :: r').take 9 = cs "-Infinity" := by
        rw [List.take_append_of_le_length hge] at h9; exact h9
      exact (lit_twin' (45 :: r') 0 "-Infinity" 9 (by decide) (by decide)).mp
        (by rw [pySlice_nat]; simpa using htake)
    · rw [hnil, List.append_nil] at h9
      exact (lit_twin' (45 :: r') 0 "-Infinity" 9 (by decide) (by decide)).mp
        (by rw [pySlice_nat]; simpa using h9)
  have hl : ¬ p ≥ s.length := by omega
  have hstep : cScanOnce dcfg s (n + 1) p = cMatchNumber dcfg s p := by
    simp only [cScanOnce, hl, ↓reduceIte, hg, hnot.1, hnot.2.1, hnot.2.2.1, hnot.2.2.2.1,
      hnot.2.2.2.2.1, hnot.2.2.2.2.2.1, hnot.2.2.2.2.2.2.1, hnot.2.2.2.2.2.2.2, false_and, hm]
  rw [hstep]
  have hre := numberRe_float_app hn heq hfe hd
  rw [← hs] at hre
  rcases matchNumber_twin dcfg s p hlt with ⟨h1, _⟩ | ⟨i', fr', ex', h1, h2⟩
  · rw [hre] at h1; cases h1
  · rw [hre] at h1
    simp only [Option.some.injEq, Prod.mk.injEq] at h1
    obtain ⟨rfl, rfl, rfl⟩ := h1
    rw [h2]
    have hfl : ¬ fr = [] ∨ ¬ ex = [] := hfe
    rw [ite_eq_left hfl, heq, hf]
    have hl := congrArg List.length heq
    simp only [List.length_append, List.length_cons] at hl
    simp only [Except.map, Except.ok.injEq, Prod.mk.injEq, List.length_cons, true_and]
    omega

theorem roundTripFloat_proven : RoundTripFloat := by
  intro cfg dcfg b r d j hL _ hfin hr hf he
  rw [dumpsC_eq cfg hL.cst] at he
  simp only [encFuel, EVal.depth, show 0 + 1 + cfg.dfltDepth = cfg.dfltDepth + 1 by omega,
    cEnc, cEncodeFloat, hfin, Bool.not_true, Bool.false_eq_true, ↓reduceIte, Except.ok.injEq] at he
  subst he
  obtain ⟨c, r', hcr, hcd, _⟩ := isFloatText_head hr
  have hnotws : isWs c = false := by
    rcases hcd with rfl | hdig
    · decide
    · have : 48 ≤ c ∧ c ≤ 57 := by simp [isDigit] at hdig; exact hdig
      simp [isWs]; omega
  have hw0 : wsEnd r 0 = 0 := by rw [hcr]; simp [wsEnd, wsLen, hnotws]
  have hscan : cScanOnce dcfg r (docFuel r) 0 = .ok (j, r.length) := by
    have hdf : docFuel r = docFuel r - 1 + 1 := by simp [docFuel]
    rw [hdf]
    have := scanOnce_float dcfg (docFuel r - 1) (s := r) (p := 0) (rest := []) hr hf (by simp) (Or.inl rfl)
    simpa using this
  obtain ⟨hC, hPy⟩ := loads_of_scan dcfg r j hscan hw0
  exact ⟨hPy, hC⟩

/-! ### Proof of `DumpsAcceptedFloat` -/

private def DF {α : Type} (r : DR (α × Nat)) (k : Nat) : Prop := r = fuelOut ∨ ∃ j, r = .ok (j, k)

private def ValHeadF (c : Nat) : Prop := ValHead c ∨ c = 78 ∨ c = 73

private theorem ValHeadF.not {c : Nat} (h : ValHeadF c) : isWs c = false ∧ c ≠ 93 ∧ c ≠ 125 := by
  rcases h with h | rfl | rfl
  · exact h.not
  · decide
  · decide

private theorem scanOnce_const (dcfg : DCfg) (n : Nat) {s : PStr} {p : Nat} {lit : String} {c : Nat} {tl rest : PStr}
    {j : JVal} (hc : cs lit = c :: tl) (hs : s.drop p = cs lit ++ rest)
    (hlit : lit = "NaN" ∨ lit = "Infinity" ∨ lit = "-Infinity")
    (hcon : dcfg.parseConstant (cs lit) = .ok j) :
    cScanOnce dcfg s (n + 1) p = .ok (j, p + (cs lit).length) := by
  rcases hlit with rfl | rfl | rfl
  · have hcc : c = 78 := by
      have := congrArg List.head? hc; simpa [cs] using this.symm
    subst hcc
    obtain ⟨hl, h2⟩ := scanOnce_lit dcfg n "NaN" 78 rest tl hc hs (by decide) (by decide) (by decide)
    rw [h2]; simp [hl, cConst, hcon, Except.map]
  · have hcc : c = 73 := by
      have := congrArg List.head? hc; simpa [cs] using this.symm
    subst hcc
    obtain ⟨hl, h2⟩ := scanOnce_lit dcfg n "Infinity" 73 rest tl hc hs (by decide) (by decide) (by decide)
    rw [h2]; simp [hl, cConst, hcon, Except.map]
  · have hcc : c = 45 := by
      have := congrArg List.head? hc; simpa [cs] using this.symm
    subst hcc
    obtain ⟨hl, h2⟩ := scanOnce_lit dcfg n "-Infinity" 45 rest tl hc hs (by decide) (by decide) (by decide)
    rw [h2]; simp [hl, cConst, hcon, Except.map]

private theorem cEncodeFloat_spec {cfg : ECfg} {b : Nat} {r t : PStr}
    (hr : isFloatText r = true) (h : cEncodeFloat cfg b r = .ok t) :
    (t = cs "NaN" ∨ t = cs "Infinity" ∨ t = cs "-Infinity" ∨ t = r) ∧
    (∃ c r', t = c :: r' ∧ ValHeadF c) := by
  unfold cEncodeFloat at h
  split at h
  · split at h
    · cases h
    · split at h
      · simp only [Except.ok.injEq] at h; subst h
        exact ⟨Or.inr (Or.inl rfl), 73, _, rfl, Or.inr (Or.inr rfl)⟩
      · split at h
        · simp only [Except.ok.injEq] at h; subst h
          exact ⟨Or.inr (Or.inr (Or.inl rfl)), 45, _, rfl, Or.inl (by simp [ValHead])⟩
        · simp only [Except.ok.injEq] at h; subst h
          exact ⟨Or.inl rfl, 78, _, rfl, Or.inr (Or.inl rfl)⟩
  · simp only [Except.ok.injEq] at h; subst h
    obtain ⟨c, r', hcr, hh, _⟩ := isFloatText_head hr
    exact ⟨Or.inr (Or.inr (Or.inr rfl)), c, r', hcr, Or.inl (by simp [ValHead, hh])⟩

mutual
private theorem fltText_of_okJ : ∀ v : EVal, v.okJ = true → v.fltText = true
  | .none, _ => rfl
  | .bool _, _ => rfl
  | .int _, _ => rfl
  | .str _, _ => rfl
  | .flt _ _, h => by simp [EVal.okJ] at h
  | .list xs, h => fltTextList_of_okJ xs h
  | .dict kvs, h => fltTextItems_of_okJ kvs h
  | .back _, _ => rfl
  | .other _ _, _ => rfl
private theorem fltTextList_of_okJ : ∀ xs : List EVal, EVal.okJList xs = true → EVal.fltTextList xs = true
  | [], _ => rfl
  | x :: xs, h => by
    simp only [EVal.okJList, Bool.and_eq_true] at h
    simp only [EVal.fltTextList, Bool.and_eq_true]
    exact ⟨fltText_of_okJ x h.1, fltTextList_of_okJ xs h.2⟩
private theorem fltTextItems_of_okJ : ∀ xs : List (EKey × EVal), EVal.okJItems xs = true → EVal.fltTextItems xs = true
  | [], _ => rfl
  | (_, x) :: xs, h => by
    simp only [EVal.okJItems, Bool.and_eq_true] at h
    simp only [EVal.fltTextItems, Bool.and_eq_true]
    exact ⟨fltText_of_okJ x h.1.2, fltTextItems_of_okJ xs h.2⟩
end

private theorem fltTextItems_insert (p : EKey × EVal) (items : List (EKey × EVal)) :
    EVal.fltTextItems (insertItem p items) = (EVal.fltText p.2 && EVal.fltTextItems items) := by
  induction items with
  | nil => simp [insertItem, EVal.fltTextItems]
  | cons q t ih =>
    simp only [insertItem]
    split
    · simp [EVal.fltTextItems]
    · simp only [EVal.fltTextItems, ih]
      cases EVal.fltText p.2 <;> cases EVal.fltText q.2 <;> simp

private theorem fltTextItems_foldr (kvs : List (EKey × EVal)) :
    EVal.fltTextItems (kvs.foldr insertItem []) = EVal.fltTextItems kvs := by
  induction kvs with
  | nil => rfl
  | cons p t ih => simp only [List.foldr_cons, fltTextItems_insert, ih, EVal.fltTextItems]

private theorem sortItems_fltText {kvs items : List (EKey × EVal)} (h : sortItems kvs = .ok items) :
    EVal.fltTextItems items = EVal.fltTextItems kvs := by
  unfold sortItems at h
  split at h
  · cases h; rfl
  · cases h; rfl
  · split at h
    · cases h; exact fltTextItems_foldr _
    · cases h

private theorem sortedItems_okF {cfg : ECfg} {kvs : List (EKey × EVal)}
    (h : (if cfg.sortKeys then sortItems kvs else .ok kvs) = .ok (sortedItems cfg kvs))
    (hok : EVal.okItems kvs = true) (hft : EVal.fltTextItems kvs = true) :
    EVal.okItems (sortedItems cfg kvs) = true ∧ EVal.fltTextItems (sortedItems cfg kvs) = true := by
  by_cases hs : cfg.sortKeys = true
  · simp only [hs, ↓reduceIte] at h
    exact ⟨by rw [sortItems_ok h, hok], by rw [sortItems_fltText h, hft]⟩
  · simp only [hs, Bool.false_eq_true, ↓reduceIte, Except.ok.injEq] at h
    rw [← h]; exact ⟨hok, hft⟩

private theorem cEnc_headF {cfg : ECfg} (hL : Layout cfg) : ∀ {f lvl : Nat} {seen : List Nat} {v : EVal} {t : PStr},
    v.ok = true → v.fltText = true → cEnc cfg f lvl seen v = .ok t → ∃ c r, t = c :: r ∧ ValHeadF c := by
  intro f
  induction f with
  | zero => intro lvl seen v t _ _ h; simp [cEnc] at h
  | succ f ih =>
    intro lvl seen v t hok hft h
    cases v with
    | none =>
      simp only [cEnc, Except.ok.injEq] at h
      exact ⟨110, _, by rw [← h]; rfl, Or.inl (by simp [ValHead])⟩
    | bool b =>
      cases b
      · simp only [cEnc, Bool.false_eq_true, ↓reduceIte, Except.ok.injEq] at h
        exact ⟨102, _, by rw [← h]; rfl, Or.inl (by simp [ValHead])⟩
      · simp only [cEnc, ↓reduceIte, Except.ok.injEq] at h
        exact ⟨116, _, by rw [← h]; rfl, Or.inl (by simp [ValHead])⟩
    | int n =>
      simp only [cEnc] at h
      obtain ⟨c, r, h1, h2, _⟩ := intRepr_head h
      exact ⟨c, r, h1, Or.inl h2⟩
    | flt b r =>
      simp only [cEnc] at h
      exact (cEncodeFloat_spec hft h).2
    | str x =>
      simp only [cEnc, cEncStr_std hL.cst, Except.ok.injEq] at h
      obtain ⟨r, hr⟩ := cStrEnc_head cfg x
      exact ⟨34, r, by rw [← h, hr], Or.inl (by simp [ValHead])⟩
    | list xs =>
      simp only [cEnc] at h
      split at h
      · simp only [Except.ok.injEq] at h
        exact ⟨91, _, by rw [← h]; rfl, Or.inl (by simp [ValHead])⟩
      · split at h
        · cases h
        · simp only [Except.ok.injEq] at h
          exact ⟨91, _, by rw [← h]; rfl, Or.inl (by simp [ValHead])⟩
    | dict kvs =>
      simp only [cEnc] at h
      split at h
      · simp only [Except.ok.injEq] at h
        exact ⟨123, _, by rw [← h]; rfl, Or.inl (by simp [ValHead])⟩
      · split at h
        · cases h
        · split at h
          · cases h
          · simp only [Except.ok.injEq] at h
            exact ⟨123, _, by rw [← h]; rfl, Or.inl (by simp [ValHead])⟩
    | back k => simp only [cEnc] at h; cases h
    | other n t' =>
      simp only [cEnc] at h
      split at h
      · cases h
      · cases hd : cfg.dflt n t' with
        | error e => rw [hd] at h; cases h
        | ok v' =>
          rw [hd] at h
          have hj := hL.dfl n t' v' hd
          exact ih (EVal.ok_of_okJ v' hj) (fltText_of_okJ v' hj) h

private theorem cEncList_headF {cfg : ECfg} (hL : Layout cfg) {f lvl : Nat} {seen : List Nat} {sep : PStr}
    {xs : List EVal} {b : PStr} (hok : EVal.okList xs = true) (hft : EVal.fltTextList xs = true)
    (hne : xs ≠ []) (h : cEncList cfg f lvl seen sep 0 xs = .ok b) :
    ∃ c r, b = c :: r ∧ ValHeadF c := by
  cases xs with
  | nil => exact absurd rfl hne
  | cons x xs =>
    simp only [EVal.okList, Bool.and_eq_true] at hok
    simp only [EVal.fltTextList, Bool.and_eq_true] at hft
    obtain ⟨t, b1, h1, _, h3⟩ := cEncList_cons h
    obtain ⟨c, r, rfl, hc⟩ := cEnc_headF hL hok.1 hft.1 h1
    exact ⟨c, r ++ b1, by rw [h3]; simp, hc⟩

private theorem items_viewF (cfg : ECfg) (hc : cfg.customEnc = none) (f lvl : Nat) (seen : List Nat) (sep : PStr) :
    ∀ (items : List (EKey × EVal)) (first : Bool) (b : PStr) (fst : Bool),
    EVal.okItems items = true → EVal.fltTextItems items = true →
    cEncItems cfg f lvl seen sep first items = .ok (b, fst) →
    (b = [] ∧ fst = first) ∨
    (∃ ks x t items' b', strOk ks = true ∧ x.ok = true ∧ x.fltText = true ∧
      EVal.okItems items' = true ∧ EVal.fltTextItems items' = true ∧
      cEnc cfg f lvl seen x = .ok t ∧ cEncItems cfg f lvl seen sep false items' = .ok (b', fst) ∧
      b = (if first then firstPre cfg lvl else sep) ++ cStrEnc cfg ks ++ cfg.keySep ++ t ++ b') := by
  intro items
  induction items with
  | nil =>
    intro first b fst _ _ h
    simp only [cEncItems, Except.ok.injEq, Prod.mk.injEq] at h
    exact Or.inl ⟨h.1.symm, h.2.symm⟩
  | cons p items ih =>
    obtain ⟨k, x⟩ := p
    intro first b fst hok hft h
    simp only [EVal.okItems, Bool.and_eq_true] at hok
    simp only [EVal.fltTextItems, Bool.and_eq_true] at hft
    simp only [cEncItems, cEncStr_std hc] at h
    cases hk : cKeyStr cfg k with
    | error e => rw [hk] at h; cases h
    | ok o =>
      rw [hk] at h
      cases o with
      | none => exact ih first b fst hok.2 hft.2 h
      | some ks =>
        simp only at h
        cases h1 : cEnc cfg f lvl seen x with
        | error e => rw [h1] at h; cases h
        | ok t =>
          rw [h1] at h
          simp only at h
          cases h2 : cEncItems cfg f lvl seen sep false items with
          | error e => rw [h2] at h; cases h
          | ok r =>
            obtain ⟨b', fst'⟩ := r
            rw [h2] at h
            simp only [Except.ok.injEq, Prod.mk.injEq] at h
            obtain ⟨rfl, rfl⟩ := h
            refine Or.inr ⟨ks, x, t, items, b', keyStr_ok hok.1.1 hk, hok.1.2, hft.1, hok.2, hft.2, h1, h2, ?_⟩
            simp only [firstPre, List.append_assoc]
            cases cfg.indent <;> rfl

private theorem dec_encF (cfg : ECfg) (dcfg : DCfg) (s : PStr) (hL : Layout cfg) (hR : dcfg.Rec)
    (hfl : ∀ t, ∃ j, dcfg.parseFloat t = .ok j) (hco : ∀ t, ∃ j, dcfg.parseConstant t = .ok j) : ∀ n : Nat,
    (∀ (f lvl : Nat) (seen : List Nat) (v : EVal) (t : PStr) (p : Nat) (rest : PStr),
      v.ok = true → v.fltText = true →
      cEnc cfg f lvl seen v = .ok t → s.drop p = t ++ rest → Delim rest →
      DF (cScanOnce dcfg s n p) (p + t.length)) ∧
    (∀ (f lvl : Nat) (seen : List Nat) (sep : PStr) (xs : List EVal) (e : Nat) (acc : List JVal) (body post rest : PStr),
      SepOk sep 44 → EVal.okList xs = true → EVal.fltTextList xs = true → xs ≠ [] →
      cEncList cfg f lvl seen sep 0 xs = .ok body →
      s.drop e = body ++ post ++ 93 :: rest → wsOnly post = true →
      DF (cArrLoop dcfg s n e acc) (e + body.length + post.length + 1)) ∧
    (∀ (f lvl : Nat) (seen : List Nat) (sep ks : PStr) (x : EVal) (items : List (EKey × EVal)) (q : Nat)
      (acc : List (PStr × JVal)) (t body : PStr) (fst : Bool) (post rest : PStr),
      SepOk sep 44 → strOk ks = true → x.ok = true → x.fltText = true →
      EVal.okItems items = true → EVal.fltTextItems items = true →
      cEnc cfg f lvl seen x = .ok t → cEncItems cfg f lvl seen sep false items = .ok (body, fst) →
      s.drop q = cStrEnc cfg ks ++ cfg.keySep ++ t ++ body ++ post ++ 125 :: rest → wsOnly post = true →
      DF (cObjBody dcfg s n q acc)
        (q + (cStrEnc cfg ks).length + cfg.keySep.length + t.length + body.length + post.length + 1)) := by
  intro n
  induction n with
  | zero =>
    refine ⟨?_, ?_, ?_⟩
    · intros; exact Or.inl (by simp [cScanOnce])
    · intros; exact Or.inl (by simp [cArrLoop])
    · intros; exact Or.inl (by simp [cObjBody])
  | succ n ih =>
    obtain ⟨ihS, ihA, ihO⟩ := ih
    refine ⟨?_, ?_, ?_⟩
    · intro f
      induction f with
      | zero => intro lvl seen v t p rest _ _ he; simp [cEnc] at he
      | succ f ihF =>
        intro lvl seen v t p rest hok hft he hs hd
        cases v with
        | none =>
          simp only [cEnc, Except.ok.injEq] at he; subst he
          obtain ⟨hl, h2⟩ := scanOnce_lit dcfg n "null" 110 rest [117, 108, 108] (by decide) hs
            (by decide) (by decide) (by decide)
          rw [h2]; simp only [hl, and_self, ↓reduceIte]; exact Or.inr ⟨.null, rfl⟩
        | bool b =>
          cases b with
          | false =>
            simp only [cEnc, Bool.false_eq_true, ↓reduceIte, Except.ok.injEq] at he; subst he
            obtain ⟨hl, h2⟩ := scanOnce_lit dcfg n "false" 102 rest [97, 108, 115, 101] (by decide) hs
              (by decide) (by decide) (by decide)
            rw [h2]; simp only [hl, Nat.reduceEqDiff, false_and, and_self, ↓reduceIte]; exact Or.inr ⟨.bool false, rfl⟩
          | true =>
            simp only [cEnc, ↓reduceIte, Except.ok.injEq] at he; subst he
            obtain ⟨hl, h2⟩ := scanOnce_lit dcfg n "true" 116 rest [114, 117, 101] (by decide) hs
              (by decide) (by decide) (by decide)
            rw [h2]; simp only [hl, Nat.reduceEqDiff, false_and, and_self, ↓reduceIte]; exact Or.inr ⟨.bool true, rfl⟩
        | int m =>
          simp only [cEnc] at he
          obtain ⟨c, r, rfl, hc, hsg, hdg⟩ := intRepr_head he
          have hs' : s.drop p = c :: (r ++ rest) := by rw [hs]; rfl
          obtain ⟨hlt, _, hg⟩ := char_at hs'
          have hnot : c ≠ 34 ∧ c ≠ 123 ∧ c ≠ 91 ∧ c ≠ 110 ∧ c ≠ 116 ∧ c ≠ 102 ∧ c ≠ 78 ∧ c ≠ 73 := by
            by_cases h45 : c = 45
            · subst h45; decide
            · have := hdg h45; simp [isDigit] at this; omega
          have hm : ¬ (c = 45 ∧ litAt s p "-Infinity" = true) := by
            rintro ⟨rfl, hl⟩
            obtain ⟨d, r', rfl, hdig⟩ := hsg rfl
            have h9 := (lit_twin' s p "-Infinity" 9 (by decide) (by decide)).mpr hl
            rw [pySlice_nat, hs] at h9; simp [cs] at h9; simp [h9.1, isDigit] at hdig
          have hl : ¬ p ≥ s.length := by omega
          have hstep : cScanOnce dcfg s (n + 1) p = cMatchNumber dcfg s p := by
            simp only [cScanOnce, hl, ↓reduceIte, hg, hnot.1, hnot.2.1, hnot.2.2.1, hnot.2.2.2.1,
              hnot.2.2.2.2.1, hnot.2.2.2.2.2.1, hnot.2.2.2.2.2.2.1, hnot.2.2.2.2.2.2.2, false_and, hm]
          rw [hstep, matchNumber_repr dcfg hR s p he hs hd hlt]
          exact Or.inr ⟨_, rfl⟩
        | str x =>
          simp only [cEnc, cEncStr_std hL.cst, Except.ok.injEq] at he; subst he
          obtain ⟨r, hr⟩ := cStrEnc_head cfg x
          have hs' : s.drop p = 34 :: (r ++ rest) := by rw [hs, hr, List.cons_append]
          have hscan := scan_enc_c cfg s x rest p dcfg.strict hok hs
          rw [scanOnce_str dcfg n hs' hscan]; exact Or.inr ⟨_, rfl⟩
        | flt b r =>
          simp only [cEnc] at he
          rcases (cEncodeFloat_spec hft he).1 with h1 | h1 | h1 | h1
          · rw [h1] at hs ⊢
            obtain ⟨j, hj⟩ := hco (cs "NaN")
            exact Or.inr ⟨j, scanOnce_const dcfg n (c := 78) (tl := [97, 78]) (by decide) hs (Or.inl rfl) hj⟩
          · rw [h1] at hs ⊢
            obtain ⟨j, hj⟩ := hco (cs "Infinity")
            exact Or.inr ⟨j, scanOnce_const dcfg n (c := 73) (tl := [110, 102, 105, 110, 105, 116, 121]) (by decide) hs (Or.inr (Or.inl rfl)) hj⟩
          · rw [h1] at hs ⊢
            obtain ⟨j, hj⟩ := hco (cs "-Infinity")
            exact Or.inr ⟨j, scanOnce_const dcfg n (c := 45) (tl := [73, 110, 102, 105, 110, 105, 116, 121]) (by decide) hs (Or.inr (Or.inr rfl)) hj⟩
          · rw [h1] at hs ⊢
            obtain ⟨j, hj⟩ := hfl r
            exact Or.inr ⟨j, scanOnce_float dcfg n hft hj hs hd⟩
        | back k => simp only [cEnc] at he; cases he
        | other k tn =>
          simp only [cEnc] at he
          split at he
          · cases he
          · cases hdf : cfg.dflt k tn with
            | error e => rw [hdf] at he; cases he
            | ok v' =>
              rw [hdf] at he
              have hj := hL.dfl k tn v' hdf
              exact ihF lvl (k :: seen) v' t p rest (EVal.ok_of_okJ v' hj) (fltText_of_okJ v' hj) he hs hd
        | list xs =>
          by_cases hx : xs = []
          · subst hx
            simp only [cEnc, List.length_nil, ↓reduceIte, Except.ok.injEq] at he; subst he
            have hs' : s.drop p = 91 :: 93 :: rest := by rw [hs]; rfl
            rw [scanOnce_arr dcfg n hs']
            have hd1 : s.drop (p + 1) = 93 :: rest := by rw [← List.drop_drop, hs']; rfl
            have hw : wsEnd s (p + 1) = p + 1 := by
              simpa using wsEnd_text (a := []) (by simpa using hd1) rfl (by simp [wsLen, isWs])
            obtain ⟨h1, _, h3⟩ := char_at hd1
            rw [hw]
            have n1 : ¬ (p + 1 ≥ s.length ∨ s.getD (p + 1) 0 ≠ 93) := by rw [h3]; simp; omega
            simp only [n1, ↓reduceIte, hR.arr]; exact Or.inr ⟨_, rfl⟩
          · obtain ⟨lvl', pre, sep, post, body, hpre, hpost, hsep, hb, rfl⟩ := cEnc_list_view hL hx he
            obtain ⟨c, r, hbody, hc⟩ := cEncList_headF hL hok hft hx hb
            have hs' : s.drop p = 91 :: (pre ++ body ++ post ++ [93] ++ rest) := by
              rw [hs]; simp [List.append_assoc]
            rw [scanOnce_arr dcfg n hs']
            have hd1 : s.drop (p + 1) = pre ++ (body ++ post ++ 93 :: rest) := by
              rw [← List.drop_drop, hs']; simp [List.append_assoc]
            have hnot := hc.not
            have hw : wsEnd s (p + 1) = p + 1 + pre.length :=
              wsEnd_text hd1 hpre (by rw [hbody]; simp [wsLen, hnot.1])
            have hd2 := drop_after hd1
            have hd3 : s.drop (p + 1 + pre.length) = c :: (r ++ post ++ 93 :: rest) := by
              rw [hd2, hbody]; simp
            obtain ⟨_, _, h3⟩ := char_at hd3
            rw [hw]
            have n1 : (p + 1 + pre.length ≥ s.length ∨ s.getD (p + 1 + pre.length) 0 ≠ 93) := by
              rw [h3]; exact Or.inr hnot.2.1
            simp only [n1, ↓reduceIte]
            have := ihA f lvl' seen sep xs (p + 1 + pre.length) [] body post rest hsep hok hft hx hb
              (by rw [hd2]) hpost
            have e : p + ([91] ++ pre ++ body ++ post ++ [93]).length =
                p + 1 + pre.length + body.length + post.length + 1 := by
              simp only [List.length_append, List.length_cons, List.length_nil]; omega
            rw [e]; exact this
        | dict kvs =>
          by_cases hx : kvs = []
          · subst hx
            simp only [cEnc, List.length_nil, ↓reduceIte, Except.ok.injEq] at he; subst he
            have hs' : s.drop p = 123 :: 125 :: rest := by rw [hs]; rfl
            rw [scanOnce_obj dcfg n hs']
            have hd1 : s.drop (p + 1) = 125 :: rest := by rw [← List.drop_drop, hs']; rfl
            have hw : wsEnd s (p + 1) = p + 1 := by
              simpa using wsEnd_text (a := []) (by simpa using hd1) rfl (by simp [wsLen, isWs])
            obtain ⟨h1, _, h3⟩ := char_at hd1
            rw [hw]
            have n1 : ¬ (p + 1 ≥ s.length ∨ s.getD (p + 1) 0 ≠ 125) := by rw [h3]; simp; omega
            simp only [n1, ↓reduceIte, hR.fin]; exact Or.inr ⟨_, rfl⟩
          · obtain ⟨lvl', sep, body, first, post, hsep, hpost, hfirst, hsort, hb, rfl⟩ :=
              cEnc_dict_view hL hx he
            obtain ⟨hok2, hft2⟩ := sortedItems_okF hsort hok hft
            rcases items_viewF cfg hL.cst f lvl' seen sep _ true body first hok2 hft2 hb with
              ⟨rfl, rfl⟩ | ⟨ks, x, t, items', b', hks, hxok, hxft, hok', hft', hx1, hb', hbody⟩
            · obtain rfl := hfirst rfl
              have hs' : s.drop p = 123 :: 125 :: rest := by rw [hs]; rfl
              rw [scanOnce_obj dcfg n hs']
              have hd1 : s.drop (p + 1) = 125 :: rest := by rw [← List.drop_drop, hs']; rfl
              have hw : wsEnd s (p + 1) = p + 1 := by
                simpa using wsEnd_text (a := []) (by simpa using hd1) rfl (by simp [wsLen, isWs])
              obtain ⟨h1, _, h3⟩ := char_at hd1
              rw [hw]
              have n1 : ¬ (p + 1 ≥ s.length ∨ s.getD (p + 1) 0 ≠ 125) := by rw [h3]; simp; omega
              simp only [n1, ↓reduceIte, hR.fin]; exact Or.inr ⟨_, rfl⟩
            · simp only [↓reduceIte] at hbody
              obtain ⟨kr, hkr⟩ := cStrEnc_head cfg ks
              have hpre := firstPre_ws hL lvl'
              have hd0 : s.drop p = 123 :: (firstPre cfg lvl' ++ (cStrEnc cfg ks ++ cfg.keySep ++ t ++ b' ++ post ++ 125 :: rest)) := by
                rw [hs, hbody]; simp [List.append_assoc]
              rw [scanOnce_obj dcfg n hd0]
              have hd1 : s.drop (p + 1) = firstPre cfg lvl' ++ (cStrEnc cfg ks ++ cfg.keySep ++ t ++ b' ++ post ++ 125 :: rest) := by
                rw [← List.drop_drop, hd0]; rfl
              have hw : wsEnd s (p + 1) = p + 1 + (firstPre cfg lvl').length :=
                wsEnd_text hd1 hpre (by rw [hkr]; simp [wsLen, isWs])
              have hd2 := drop_after hd1
              have hd3 : s.drop (p + 1 + (firstPre cfg lvl').length) = 34 :: (kr ++ cfg.keySep ++ t ++ b' ++ post ++ 125 :: rest) := by
                rw [hd2, hkr]; simp [List.append_assoc]
              obtain ⟨hlt, _, h3⟩ := char_at hd3
              rw [hw]
              have n1 : (p + 1 + (firstPre cfg lvl').length ≥ s.length ∨
                  s.getD (p + 1 + (firstPre cfg lvl').length) 0 ≠ 125) := by rw [h3]; simp
              have n2 : ¬ (p + 1 + (firstPre cfg lvl').length ≥ s.length ∨
                  s.getD (p + 1 + (firstPre cfg lvl').length) 0 ≠ 34) := by rw [h3]; simp; omega
              have hfalse := items_fst cfg hL.cst f lvl' seen sep _ _ _ hb'
              subst hfalse
              simp only [n1, n2, ↓reduceIte]
              have := ihO f lvl' seen sep ks x items' (p + 1 + (firstPre cfg lvl').length) [] t b' false post rest
                hsep hks hxok hxft hok' hft' hx1 hb' (by rw [hd2]) hpost
              have e : p + ([123] ++ body ++ post ++ [125]).length =
                  p + 1 + (firstPre cfg lvl').length + (cStrEnc cfg ks).length + cfg.keySep.length + t.length +
                    b'.length + post.length + 1 := by
                rw [hbody]; simp only [List.length_append, List.length_cons, List.length_nil]; omega
              rw [e]; exact this
    · intro f lvl seen sep xs e acc body post rest hsep hok hft hne hb hs hpost
      cases xs with
      | nil => exact absurd rfl hne
      | cons x ys =>
        obtain ⟨t, b1, h1, h2, h3⟩ := cEncList_cons hb
        simp only [ne_eq, not_true_eq_false, ↓reduceIte, List.nil_append] at h3
        simp only [EVal.okList, Bool.and_eq_true] at hok
        simp only [EVal.fltTextList, Bool.and_eq_true] at hft
        subst h3
        simp only [cArrLoop]
        cases ys with
        | nil =>
          simp only [cEncList, Except.ok.injEq] at h2; subst h2
          have hs' : s.drop e = t ++ (post ++ 93 :: rest) := by simpa [List.append_assoc] using hs
          rcases ihS f lvl seen x t e (post ++ 93 :: rest) hok.1 hft.1 h1 hs' (Delim_of_ws hpost (Or.inl rfl)) with h | ⟨j, h⟩
          · left; rw [h]; rfl
          · right
            rw [h]; simp only
            rw [cArrAfter_close_eval (drop_after hs') hpost]
            simp only [Int.toNat_natCast, List.length_append, List.length_nil, hR.arr]
            exact ⟨_, rfl⟩
        | cons y ys' =>
          obtain ⟨b0, hb0, rfl⟩ := cEncList_one (b := b1) (by simpa using h2)
          obtain ⟨a, c, hsp, ha, hc⟩ := hsep
          obtain ⟨ch, r, hb0', hch⟩ := cEncList_headF hL hok.2 hft.2 (by simp) hb0
          have hR' : wsLen (b0 ++ post ++ 93 :: rest) = 0 ∧ ∀ r', (b0 ++ post ++ 93 :: rest) ≠ 93 :: r' := by
            rw [hb0']
            have hn := hch.not
            refine ⟨by simp [wsLen, hn.1], ?_⟩
            intro r' e'
            simp only [List.cons_append, List.cons.injEq] at e'
            exact hn.2.1 e'.1
          have hs1 : s.drop e = t ++ (sep ++ (b0 ++ post ++ 93 :: rest)) := by
            rw [hs]; simp [List.append_assoc]
          rcases ihS f lvl seen x t e _ hok.1 hft.1 h1 hs1 (Delim_of_sep ⟨a, c, hsp, ha, hc⟩) with h | ⟨j, h⟩
          · left; rw [h]; rfl
          · have hd := drop_after hs1
            have hd2 : s.drop (e + t.length) = a ++ 44 :: (c ++ (b0 ++ post ++ 93 :: rest)) := by
              rw [hd, hsp]; simp [List.append_assoc]
            rw [h]; simp only
            rw [cArrAfter_next_eval hd2 ha hc hR'.1 hR'.2]
            simp only [Int.toNat_natCast]
            have hd3 : s.drop (e + t.length + a.length + 1 + c.length) = b0 ++ post ++ 93 :: rest := by
              have h3 := drop_after hd2
              have h4 : s.drop (e + t.length + a.length + 1) = c ++ (b0 ++ post ++ 93 :: rest) := by
                rw [← List.drop_drop, h3]; simp
              exact drop_after h4
            have := ihA f lvl seen sep (y :: ys') _ (acc ++ [j]) b0 post rest ⟨a, c, hsp, ha, hc⟩
              hok.2 hft.2 (by simp) hb0 hd3 hpost
            have e1 : e + (t ++ (sep ++ b0)).length + post.length + 1 =
                e + t.length + a.length + 1 + c.length + b0.length + post.length + 1 := by
              rw [hsp]; simp only [List.length_append, List.length_cons]; omega
            rw [e1]; exact this
    · intro f lvl seen sep ks x items q acc t body fst post rest hsep hks hx hxf hitems hif h1 hb hs hpost
      simp only [cObjBody]
      have hs2 : s.drop q = cStrEnc cfg ks ++ (cfg.keySep ++ (t ++ (body ++ (post ++ 125 :: rest)))) := by
        simpa [List.append_assoc] using hs
      rw [scan_enc_c cfg s ks _ q dcfg.strict hks hs2]
      simp only
      have hd1 := drop_after hs2
      obtain ⟨a, c, hsp, ha, hc⟩ := hL.key
      generalize hRg : t ++ (body ++ (post ++ 125 :: rest)) = RR at hd1
      have hd2 : s.drop (q + (cStrEnc cfg ks).length) = a ++ 58 :: (c ++ RR) := by
        rw [hd1, hsp]; simp [List.append_assoc]
      have hw : wsEnd s (q + (cStrEnc cfg ks).length) = q + (cStrEnc cfg ks).length + a.length :=
        wsEnd_text hd2 ha (by simp [wsLen, isWs])
      have hd3 := drop_after hd2
      obtain ⟨hlt, _, h3⟩ := char_at hd3
      have hd4 : s.drop (q + (cStrEnc cfg ks).length + a.length + 1) = c ++ RR := by
        rw [← List.drop_drop, hd3]; simp
      obtain ⟨c0, r0, ht, hhead⟩ := cEnc_headF hL hx hxf h1
      have hRR : RR = c0 :: (r0 ++ (body ++ (post ++ 125 :: rest))) := by rw [← hRg, ht]; simp
      have hw2 : wsEnd s (q + (cStrEnc cfg ks).length + a.length + 1) =
          q + (cStrEnc cfg ks).length + a.length + 1 + c.length :=
        wsEnd_text hd4 hc (by rw [hRR]; simp [wsLen, hhead.not.1])
      have n1 : ¬ (q + (cStrEnc cfg ks).length + a.length ≥ s.length ∨
          s.getD (q + (cStrEnc cfg ks).length + a.length) 0 ≠ 58) := by rw [h3]; simp; omega
      rw [hw]; simp only [n1, ↓reduceIte]; rw [hw2]
      have hd5 := drop_after hd4
      rw [← hRg] at hd5
      have hkl : cfg.keySep.length = a.length + 1 + c.length := by
        rw [hsp]; simp only [List.length_append, List.length_cons]; omega
      rcases items_viewF cfg hL.cst f lvl seen sep items false body fst hitems hif hb with
        ⟨rfl, rfl⟩ | ⟨ks', x', t', items', b', hks', hx', hxf', hok', hif', hx1, hb', hbody⟩
      · simp only [List.nil_append] at hd5
        rcases ihS f lvl seen x t _ (post ++ 125 :: rest) hx hxf h1 hd5 (Delim_of_ws hpost (Or.inr rfl)) with h | ⟨j, h⟩
        · left; rw [h]; rfl
        · right
          rw [h]; simp only
          rw [cObjAfter_close_eval (drop_after hd5) hpost]
          simp only [Int.toNat_natCast, hR.fin]
          have e1 : q + (cStrEnc cfg ks).length + a.length + 1 + c.length + t.length + post.length + 1 =
              q + (cStrEnc cfg ks).length + cfg.keySep.length + t.length + ([] : PStr).length + post.length + 1 := by
            simp only [List.length_nil]; omega
          rw [e1]; exact ⟨_, rfl⟩
      · simp only [Bool.false_eq_true, ↓reduceIte] at hbody
        subst hbody
        obtain ⟨a2, c2, hsp2, ha2, hc2⟩ := hsep
        obtain ⟨kr, hkr⟩ := cStrEnc_head cfg ks'
        generalize hR2 : cStrEnc cfg ks' ++ cfg.keySep ++ t' ++ b' ++ post ++ 125 :: rest = R2
        have hR2' : R2 = 34 :: (kr ++ cfg.keySep ++ t' ++ b' ++ post ++ 125 :: rest) := by
          rw [← hR2, hkr]; simp
        have hd6 : s.drop (q + (cStrEnc cfg ks).length + a.length + 1 + c.length) = t ++ (sep ++ R2) := by
          rw [hd5, ← hR2]; simp [List.append_assoc]
        rcases ihS f lvl seen x t _ _ hx hxf h1 hd6 (Delim_of_sep ⟨a2, c2, hsp2, ha2, hc2⟩) with h | ⟨j, h⟩
        · left; rw [h]; rfl
        · have hd7 := drop_after hd6
          have hd8 : s.drop (q + (cStrEnc cfg ks).length + a.length + 1 + c.length + t.length) =
              a2 ++ 44 :: (c2 ++ R2) := by
            rw [hd7, hsp2]; simp [List.append_assoc]
          rw [h]; simp only
          rw [cObjAfter_next_eval hd8 ha2 hc2 (by rw [hR2']; simp [wsLen, isWs])
            (by rw [hR2']; intro r' e'; simp at e')]
          simp only [Int.toNat_natCast]
          have hd9 := drop_after hd8
          have hd10 : s.drop (q + (cStrEnc cfg ks).length + a.length + 1 + c.length + t.length + a2.length + 1) =
              c2 ++ R2 := by
            rw [← List.drop_drop, hd9]; simp
          have hd11 := drop_after hd10
          generalize hi : q + (cStrEnc cfg ks).length + a.length + 1 + c.length + t.length + a2.length + 1 + c2.length = idx at hd11 ⊢
          have hd12 : s.drop idx = 34 :: (kr ++ cfg.keySep ++ t' ++ b' ++ post ++ 125 :: rest) := by
            rw [hd11, hR2']
          obtain ⟨hlt2, _, h5⟩ := char_at hd12
          have n2 : ¬ (idx ≥ s.length ∨ s.getD idx 0 ≠ 34) := by rw [h5]; simp; omega
          simp only [n2, ↓reduceIte]
          have hd13 : s.drop idx = cStrEnc cfg ks' ++ cfg.keySep ++ t' ++ b' ++ post ++ 125 :: rest := by
            rw [hd11, ← hR2]
          have := ihO f lvl seen sep ks' x' items' idx (cAddPair dcfg acc (decS cfg.ensureAscii ks) j)
            t' b' fst post rest ⟨a2, c2, hsp2, ha2, hc2⟩ hks' hx' hxf' hok' hif' hx1 hb' hd13 hpost
          have e1 : q + (cStrEnc cfg ks).length + cfg.keySep.length + t.length +
              (sep ++ cStrEnc cfg ks' ++ cfg.keySep ++ t' ++ b').length + post.length + 1 =
              idx + (cStrEnc cfg ks').length + cfg.keySep.length + t'.length + b'.length + post.length + 1 := by
            rw [← hi, hsp2]; simp only [List.length_append, List.length_cons]; omega
          rw [e1]; exact this

theorem dumpsAcceptedFloat_proven : DumpsAcceptedFloat := by
  intro cfg dcfg v d hL hR hfl hco hok hft he
  rw [dumpsC_eq cfg hL.cst] at he
  have hD := (dec_encF cfg dcfg d hL hR hfl hco (docFuel d)).1 _ 0 [] v d 0 [] hok hft he (by simp) (Or.inl rfl)
  have hg := docFuel_good dcfg hR.real d 0
  obtain ⟨j, hscan⟩ : ∃ j, cScanOnce dcfg d (docFuel d) 0 = .ok (j, d.length) := by
    rcases hD with h | ⟨j, h⟩
    · exact absurd h hg.1
    · exact ⟨j, by simpa using h⟩
  obtain ⟨c, r, hdc, hc⟩ := cEnc_headF hL hok hft he
  have hw0 : wsEnd d 0 = 0 := by
    rw [hdc]; simp [wsEnd, wsLen, hc.not.1]
  obtain ⟨hC, hPy⟩ := loads_of_scan dcfg d j hscan hw0
  exact ⟨j, hPy, hC⟩

/-! ### Proof of `LoadsBytes` -/

private theorem utf8Seq_enc1 (c : Nat) (hc : c ≤ 0x10FFFF) (rest : List Nat) :
    utf8Seq (utf8Enc1 c ++ rest) = some (c, (utf8Enc1 c).length) := by
  unfold utf8Enc1
  by_cases h1 : c < 0x80
  · simp [h1, utf8Seq]
  · by_cases h2 : c < 0x800
    · simp only [h1, h2, ↓reduceIte, List.cons_append, List.nil_append, utf8Seq, isCont, List.length_cons,
        List.length_nil]
      have ha : 0xc2 ≤ 0xc0 + c / 64 ∧ 0xc0 + c / 64 ≤ 0xdf := by omega
      have hb : (0x80 ≤ 0x80 + c % 64 && 0x80 + c % 64 ≤ 0xbf) = true := by simp; omega
      have hn1 : ¬ 0xc0 + c / 64 < 0x80 := by omega
      simp [hn1, ha, hb]; omega
    · by_cases h3 : c < 0x10000
      · simp only [h1, h2, h3, ↓reduceIte, List.cons_append, List.nil_append, utf8Seq, isCont, List.length_cons,
          List.length_nil]
        have hn1 : ¬ 0xe0 + c / 4096 < 0x80 := by omega
        have hn2 : ¬ (0xc2 ≤ 0xe0 + c / 4096 ∧ 0xe0 + c / 4096 ≤ 0xdf) := by omega
        have ha : 0xe0 ≤ 0xe0 + c / 4096 ∧ 0xe0 + c / 4096 ≤ 0xef := by omega
        have hb : 0x80 ≤ 0x80 + c / 64 % 64 ∧ 0x80 + c / 64 % 64 ≤ 0xbf := by omega
        have hc' : 0x80 ≤ 0x80 + c % 64 ∧ 0x80 + c % 64 ≤ 0xbf := by omega
        have he0 : 0xe0 + c / 4096 = 0xe0 → 0xa0 ≤ 0x80 + c / 64 % 64 := by omega
        simp [hn1, hn2, ha, hb, hc', he0]; omega
      · simp only [h1, h2, h3, ↓reduceIte, List.cons_append, List.nil_append, utf8Seq, isCont, List.length_cons,
          List.length_nil]
        have hn1 : ¬ 0xf0 + c / 262144 < 0x80 := by omega
        have hn2 : ¬ (0xc2 ≤ 0xf0 + c / 262144 ∧ 0xf0 + c / 262144 ≤ 0xdf) := by omega
        have hn3 : ¬ (0xe0 ≤ 0xf0 + c / 262144 ∧ 0xf0 + c / 262144 ≤ 0xef) := by omega
        have ha : 0xf0 ≤ 0xf0 + c / 262144 ∧ 0xf0 + c / 262144 ≤ 0xf4 := by omega
        have hb : 0x80 ≤ 0x80 + c / 4096 % 64 ∧ 0x80 + c / 4096 % 64 ≤ 0xbf := by omega
        have hc' : 0x80 ≤ 0x80 + c / 64 % 64 ∧ 0x80 + c / 64 % 64 ≤ 0xbf := by omega
        have hd' : 0x80 ≤ 0x80 + c % 64 ∧ 0x80 + c % 64 ≤ 0xbf := by omega
        have hf0 : 0xf0 + c / 262144 = 0xf0 → 0x90 ≤ 0x80 + c / 4096 % 64 := by omega
        have hf4 : 0xf0 + c / 262144 = 0xf4 → 0x80 + c / 4096 % 64 ≤ 0x8f := by omega
        simp [hn1, hn2, hn3, ha, hb, hc', hd', hf0, hf4]; omega

private theorem utf8Enc1_ne_nil (c : Nat) : utf8Enc1 c ≠ [] := by
  unfold utf8Enc1
  split
  · simp
  · split
    · simp
    · split <;> simp

private theorem utf8Dec_encode : ∀ (s : PStr) (f : Nat), s.length < f → strOk s = true →
    utf8Dec f (s.flatMap utf8Enc1) = .ok s
  | [], f + 1, _, _ => rfl
  | c :: t, f + 1, hf, hok => by
    simp only [strOk, List.all_cons, cpOk, Bool.and_eq_true, decide_eq_true_eq] at hok
    simp only [List.flatMap_cons]
    have hne : utf8Enc1 c ++ t.flatMap utf8Enc1 ≠ [] := by
      simp [utf8Enc1_ne_nil]
    cases hb : utf8Enc1 c ++ t.flatMap utf8Enc1 with
    | nil => exact absurd hb hne
    | cons b bs =>
      have hseq := utf8Seq_enc1 c hok.1 (t.flatMap utf8Enc1)
      rw [hb] at hseq
      simp only [utf8Dec, hseq]
      have hdrop : (b :: bs).drop (utf8Enc1 c).length = t.flatMap utf8Enc1 := by
        rw [← hb, List.drop_left]
      rw [hdrop, utf8Dec_encode t f (by simp at hf; omega) hok.2]
      rfl

private theorem utf16Enc1_head_bmp (le : Bool) (c : Nat) (hc : c < 0x10000) :
    ∃ a b, utf16Enc1 le c = [a, b] ∧ u16 le a b = c := by
  unfold utf16Enc1
  simp only [hc, ↓reduceIte]
  cases le
  · exact ⟨c / 256, c % 256, rfl, by simp [u16]; omega⟩
  · exact ⟨c % 256, c / 256, rfl, by simp [u16]; omega⟩

private theorem utf16Dec_encode (le : Bool) : ∀ (s : PStr) (f : Nat),
    s.length < f → strOk s = true → noSurrPair s = true →
    utf16Dec le f (s.flatMap (utf16Enc1 le)) = .ok s
  | [], f + 1, _, _, _ => rfl
  | c :: t, f + 1, hf, hok, hns => by
    simp only [strOk, List.all_cons, cpOk, Bool.and_eq_true, decide_eq_true_eq] at hok
    simp only [List.flatMap_cons]
    by_cases hbmp : c < 0x10000
    · obtain ⟨a, b, hab, hval⟩ := utf16Enc1_head_bmp le c hbmp
      rw [hab]
      cases t with
      | nil =>
        cases f with
        | zero => simp at hf
        | succ f' => simp [utf16Dec, hval, Except.map]
      | cons c2 t' =>
        simp only [List.all_cons, cpOk, Bool.and_eq_true, decide_eq_true_eq] at hok
        simp only [noSurrPair, Bool.and_eq_true, Bool.not_eq_true', Bool.and_eq_false_iff,
          isHigh, isLow] at hns
        have hns2 : noSurrPair (c2 :: t') = true := hns.2
        simp only [List.flatMap_cons]
        have ih := utf16Dec_encode le (c2 :: t') f (by simp at hf; omega)
          (by simp [strOk, cpOk, hok.2.1, hok.2.2]) hns2
        simp only [List.flatMap_cons] at ih
        by_cases hbmp2 : c2 < 0x10000
        · obtain ⟨c', d', hcd, hval2⟩ := utf16Enc1_head_bmp le c2 hbmp2
          rw [hcd] at ih ⊢
          have hnot : ¬ (0xd800 ≤ c ∧ c ≤ 0xdbff ∧ 0xdc00 ≤ c2 ∧ c2 ≤ 0xdfff) := by
            rintro ⟨h1, h2, h3, h4⟩
            rcases hns.1 with h | h <;> simp_all
          simp only [List.cons_append, List.nil_append, utf16Dec, hval, hval2, hnot, ↓reduceIte]
          simp only [List.cons_append, List.nil_append] at ih
          rw [ih]; rfl
        · have hpair : ∃ x y z w, utf16Enc1 le c2 = [x, y, z, w] ∧
              u16 le x y = 0xd800 + (c2 - 0x10000) / 1024 := by
            unfold utf16Enc1
            simp only [hbmp2, ↓reduceIte]
            cases le
            · exact ⟨_, _, _, _, rfl, by simp [u16]; omega⟩
            · exact ⟨_, _, _, _, rfl, by simp [u16]; omega⟩
          obtain ⟨x, y, z, w, hxyzw, hval2⟩ := hpair
          rw [hxyzw] at ih ⊢
          have hnot : ¬ (0xd800 ≤ c ∧ c ≤ 0xdbff ∧ 0xdc00 ≤ u16 le x y ∧ u16 le x y ≤ 0xdfff) := by
            rw [hval2]; omega
          simp only [List.cons_append, List.nil_append, utf16Dec, hval, hnot, ↓reduceIte]
          simp only [List.cons_append, List.nil_append] at ih
          rw [ih]; rfl
    · have hpair : ∃ x y z w, utf16Enc1 le c = [x, y, z, w] ∧
          u16 le x y = 0xd800 + (c - 0x10000) / 1024 ∧
          u16 le z w = 0xdc00 + (c - 0x10000) % 1024 := by
        unfold utf16Enc1
        simp only [hbmp, ↓reduceIte]
        cases le
        · exact ⟨_, _, _, _, rfl, by simp [u16]; omega, by simp [u16]; omega⟩
        · exact ⟨_, _, _, _, rfl, by simp [u16]; omega, by simp [u16]; omega⟩
      obtain ⟨x, y, z, w, hxyzw, hv1, hv2⟩ := hpair
      rw [hxyzw]
      have hcond : 0xd800 ≤ u16 le x y ∧ u16 le x y ≤ 0xdbff ∧ 0xdc00 ≤ u16 le z w ∧ u16 le z w ≤ 0xdfff := by
        rw [hv1, hv2]; omega
      have hjoin : joinSurrogates (u16 le x y) (u16 le z w) = c := by
        rw [hv1, hv2]; unfold joinSurrogates; omega
      have hns' : noSurrPair t = true := by
        cases t with
        | nil => rfl
        | cons c2 t' => simp only [noSurrPair, Bool.and_eq_true] at hns; exact hns.2
      simp only [List.cons_append, List.nil_append, utf16Dec, hcond, and_self, ↓reduceIte, hjoin]
      rw [utf16Dec_encode le t f (by simp at hf; omega) hok.2 hns']
      rfl

private theorem utf32Dec_encode (le : Bool) : ∀ (s : PStr) (f : Nat),
    s.length < f → strOk s = true →
    utf32Dec le f (s.flatMap (utf32Enc1 le)) = .ok s
  | [], f + 1, _, _ => rfl
  | c :: t, f + 1, hf, hok => by
    simp only [strOk, List.all_cons, cpOk, Bool.and_eq_true, decide_eq_true_eq] at hok
    have hlt : ¬ c ≥ 0x110000 := by omega
    cases le
    · simp only [List.flatMap_cons, utf32Enc1, Bool.false_eq_true, ↓reduceIte, List.reverse_cons,
        List.reverse_nil, List.nil_append, List.cons_append, utf32Dec]
      have hv : 16777216 * (c / 16777216) + 65536 * (c / 65536 % 256) + 256 * (c / 256 % 256) + c % 256 = c := by omega
      rw [hv, if_neg hlt, utf32Dec_encode false t f (by simp at hf; omega) hok.2]; rfl
    · simp only [List.flatMap_cons, utf32Enc1, ↓reduceIte, List.cons_append, List.nil_append, utf32Dec]
      have hv : c % 256 + 256 * (c / 256 % 256) + 65536 * (c / 65536 % 256) + 16777216 * (c / 16777216) = c := by omega
      rw [hv, if_neg hlt, utf32Dec_encode true t f (by simp at hf; omega) hok.2]; rfl

private theorem enc_len_ge (e : TextEnc) (s : PStr) : s.length ≤ (e.encode s).length := by
  induction s with
  | nil => simp [TextEnc.encode]
  | cons c t ih =>
    cases e with
    | utf8 =>
      have : 1 ≤ (utf8Enc1 c).length := by
        unfold utf8Enc1
        split
        · simp
        · split
          · simp
          · split <;> simp
      simp only [TextEnc.encode, List.flatMap_cons, List.length_append, List.length_cons] at ih ⊢; omega
    | utf16 le =>
      have : 1 ≤ (utf16Enc1 le c).length := by unfold utf16Enc1; cases le <;> split <;> split <;> simp
      simp only [TextEnc.encode, List.flatMap_cons, List.length_append, List.length_cons] at ih ⊢; omega
    | utf32 le =>
      have : 1 ≤ (utf32Enc1 le c).length := by unfold utf32Enc1; cases le <;> simp
      simp only [TextEnc.encode, List.flatMap_cons, List.length_append, List.length_cons] at ih ⊢; omega

theorem loadsBytes_proven : LoadsBytes := by
  intro decode a e c0 c1 t hc0 hc0' hc1 hc1' hok hns
  have hd := detectEncoding_proven e c0 c1 t hc0 hc0' hc1 hc1'
  have hok_all : strOk (c0 :: c1 :: t) = true := by
    simp only [strOk, List.all_cons, cpOk, Bool.and_eq_true, decide_eq_true_eq] at hok ⊢
    exact ⟨by omega, by omega, hok⟩
  have hf : (c0 :: c1 :: t).length < (e.encode (c0 :: c1 :: t)).length + 1 :=
    Nat.lt_succ_of_le (enc_len_ge e (c0 :: c1 :: t))
  have hdec : decodeBytes e.name (e.encode (c0 :: c1 :: t)) = .ok (c0 :: c1 :: t) := by
    cases e with
    | utf8 =>
      simp only [TextEnc.name, decodeBytes, ↓reduceIte, TextEnc.encode] at hf ⊢
      exact utf8Dec_encode (c0 :: c1 :: t) _ hf hok_all
    | utf16 le =>
      have hns_all : noSurrPair (c0 :: c1 :: t) = true := by
        have h1 : isHigh c0 = false := by simp [isHigh]; omega
        have h2 : isHigh c1 = false := by simp [isHigh]; omega
        have ht : noSurrPair (c1 :: t) = true := by
          cases t with
          | nil => rfl
          | cons c2 t' => simp [noSurrPair, h2, hns le rfl]
        simp [noSurrPair, h1, ht]
      cases le <;> simp only [TextEnc.name, decodeBytes, ↓reduceIte, TextEnc.encode,
        show ¬ ("utf-16-be" = "utf-8") by decide, show ¬ ("utf-16-be" = "utf-8-sig") by decide,
        show ¬ ("utf-16-be" = "utf-16") by decide, show ¬ ("utf-16-be" = "utf-32") by decide,
        show ¬ ("utf-16-be" = "utf-16-le") by decide,
        show ¬ ("utf-16-le" = "utf-8") by decide, show ¬ ("utf-16-le" = "utf-8-sig") by decide,
        show ¬ ("utf-16-le" = "utf-16") by decide, show ¬ ("utf-16-le" = "utf-32") by decide] at hf ⊢
      · exact utf16Dec_encode false (c0 :: c1 :: t) _ hf hok_all hns_all
      · exact utf16Dec_encode true (c0 :: c1 :: t) _ hf hok_all hns_all
    | utf32 le =>
      cases le <;> simp only [TextEnc.name, decodeBytes, ↓reduceIte, TextEnc.encode,
        show ¬ ("utf-32-be" = "utf-8") by decide, show ¬ ("utf-32-be" = "utf-8-sig") by decide,
        show ¬ ("utf-32-be" = "utf-16") by decide, show ¬ ("utf-32-be" = "utf-32") by decide,
        show ¬ ("utf-32-be" = "utf-16-le") by decide, show ¬ ("utf-32-be" = "utf-16-be") by decide,
        show ¬ ("utf-32-be" = "utf-32-le") by decide,
        show ¬ ("utf-32-le" = "utf-8") by decide, show ¬ ("utf-32-le" = "utf-8-sig") by decide,
        show ¬ ("utf-32-le" = "utf-16") by decide, show ¬ ("utf-32-le" = "utf-32") by decide,
        show ¬ ("utf-32-le" = "utf-16-le") by decide, show ¬ ("utf-32-le" = "utf-16-be") by decide] at hf ⊢
      · exact utf32Dec_encode false (c0 :: c1 :: t) _ hf hok_all
      · exact utf32Dec_encode true (c0 :: c1 :: t) _ hf hok_all
  have hnbom : c0 ≠ 0xfeff := by omega
  simp [jsonLoads, hd, hdec, hnbom]

end PyLean.JsonMod
