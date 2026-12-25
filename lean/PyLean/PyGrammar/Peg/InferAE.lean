import PyLean.PyGrammar.Peg.HelperSorts

/-!
Decidable action type inference (`inferAE`, `inferMk`, `inferCall`, `aeSpanSafe`) over `PegSort`
and its soundness theorem `inferAE_sound` for `pygrammar-peg-parser-output-validates`.
-/

namespace PyLean.PyGrammar.Peg

open Lexer Check

set_option maxHeartbeats 4000000

mutual
  def aeBEq : AE → AE → Bool
    | .var i, .var j => i == j
    | .null, .null => true
    | .extra0, .extra0 => true
    | .extra1, .extra1 => true
    | .extra2, .extra2 => true
    | .extra3, .extra3 => true
    | .lastTok, .lastTok => true
    | .tokState, .tokState => true
    | .pyNone, .pyNone => true
    | .pyTrue, .pyTrue => true
    | .pyFalse, .pyFalse => true
    | .pyEllipsis, .pyEllipsis => true
    | .int a, .int b => a == b
    | .str a, .str b => a == b
    | .ctor a, .ctor b => a == b
    | .mk c1 a1, .mk c2 a2 => c1 == c2 && aeListBEq a1 a2
    | .call h1 a1, .call h2 a2 => h1 == h2 && aeListBEq a1 a2
    | .check a, .check b => aeBEq a b
    | .checkNull a, .checkNull b => aeBEq a b
    | .checkVersion a1 b1 c1, .checkVersion a2 b2 c2 => aeBEq a1 a2 && aeBEq b1 b2 && aeBEq c1 c2
    | .ite a1 b1 c1, .ite a2 b2 c2 => aeBEq a1 a2 && aeBEq b1 b2 && aeBEq c1 c2
    | .and_ a1 b1, .and_ a2 b2 => aeBEq a1 a2 && aeBEq b1 b2
    | .or_ a1 b1, .or_ a2 b2 => aeBEq a1 a2 && aeBEq b1 b2
    | .eq a1 b1, .eq a2 b2 => aeBEq a1 a2 && aeBEq b1 b2
    | .not_ a, .not_ b => aeBEq a b
    | .sub a1 b1, .sub a2 b2 => aeBEq a1 a2 && aeBEq b1 b2
    | .add a1 b1, .add a2 b2 => aeBEq a1 a2 && aeBEq b1 b2
    | .field a1 n1, .field a2 n2 => aeBEq a1 a2 && n1 == n2
    | .kind a, .kind b => aeBEq a b
    | .attr a1 n1, .attr a2 n2 => aeBEq a1 a2 && n1 == n2
    | _, _ => false

  def aeListBEq : List AE → List AE → Bool
    | [], [] => true
    | a :: as, b :: bs => aeBEq a b && aeListBEq as bs
    | _, _ => false
end

mutual
  private theorem aeBEq_eq : ∀ (a b : AE), aeBEq a b = true → a = b
    | .var i, b, h => by cases b <;> simp [aeBEq] at h; rw [h]
    | .null, b, h => by cases b <;> simp [aeBEq] at h; rfl
    | .extra0, b, h => by cases b <;> simp [aeBEq] at h; rfl
    | .extra1, b, h => by cases b <;> simp [aeBEq] at h; rfl
    | .extra2, b, h => by cases b <;> simp [aeBEq] at h; rfl
    | .extra3, b, h => by cases b <;> simp [aeBEq] at h; rfl
    | .lastTok, b, h => by cases b <;> simp [aeBEq] at h; rfl
    | .tokState, b, h => by cases b <;> simp [aeBEq] at h; rfl
    | .pyNone, b, h => by cases b <;> simp [aeBEq] at h; rfl
    | .pyTrue, b, h => by cases b <;> simp [aeBEq] at h; rfl
    | .pyFalse, b, h => by cases b <;> simp [aeBEq] at h; rfl
    | .pyEllipsis, b, h => by cases b <;> simp [aeBEq] at h; rfl
    | .int a, b, h => by cases b <;> simp [aeBEq] at h; rw [h]
    | .str a, b, h => by cases b <;> simp [aeBEq] at h; rw [h]
    | .ctor a, b, h => by cases b <;> simp [aeBEq] at h; rw [h]
    | .mk c1 a1, b, h => by
      cases b <;> simp [aeBEq] at h; rw [h.1, aeListBEq_eq a1 _ h.2]
    | .call h1 a1, b, h => by
      cases b <;> simp [aeBEq] at h; rw [h.1, aeListBEq_eq a1 _ h.2]
    | .check a, b, h => by cases b <;> simp [aeBEq] at h; rw [aeBEq_eq a _ h]
    | .checkNull a, b, h => by cases b <;> simp [aeBEq] at h; rw [aeBEq_eq a _ h]
    | .checkVersion a1 b1 c1, b, h => by
      cases b <;> simp [aeBEq] at h; rw [aeBEq_eq a1 _ h.1.1, aeBEq_eq b1 _ h.1.2, aeBEq_eq c1 _ h.2]
    | .ite a1 b1 c1, b, h => by
      cases b <;> simp [aeBEq] at h; rw [aeBEq_eq a1 _ h.1.1, aeBEq_eq b1 _ h.1.2, aeBEq_eq c1 _ h.2]
    | .and_ a1 b1, b, h => by
      cases b <;> simp [aeBEq] at h; rw [aeBEq_eq a1 _ h.1, aeBEq_eq b1 _ h.2]
    | .or_ a1 b1, b, h => by
      cases b <;> simp [aeBEq] at h; rw [aeBEq_eq a1 _ h.1, aeBEq_eq b1 _ h.2]
    | .eq a1 b1, b, h => by
      cases b <;> simp [aeBEq] at h; rw [aeBEq_eq a1 _ h.1, aeBEq_eq b1 _ h.2]
    | .not_ a, b, h => by cases b <;> simp [aeBEq] at h; rw [aeBEq_eq a _ h]
    | .sub a1 b1, b, h => by
      cases b <;> simp [aeBEq] at h; rw [aeBEq_eq a1 _ h.1, aeBEq_eq b1 _ h.2]
    | .add a1 b1, b, h => by
      cases b <;> simp [aeBEq] at h; rw [aeBEq_eq a1 _ h.1, aeBEq_eq b1 _ h.2]
    | .field a1 n1, b, h => by
      cases b <;> simp [aeBEq] at h; rw [aeBEq_eq a1 _ h.1, h.2]
    | .kind a, b, h => by cases b <;> simp [aeBEq] at h; rw [aeBEq_eq a _ h]
    | .attr a1 n1, b, h => by
      cases b <;> simp [aeBEq] at h; rw [aeBEq_eq a1 _ h.1, h.2]

  private theorem aeListBEq_eq : ∀ (xs ys : List AE), aeListBEq xs ys = true → xs = ys
    | [], ys, h => by cases ys <;> simp [aeListBEq] at h; rfl
    | a :: as, ys, h => by
      cases ys <;> simp [aeListBEq] at h; rw [aeBEq_eq a _ h.1, aeListBEq_eq as _ h.2]
end

mutual
  private theorem aeBEq_refl : ∀ (a : AE), aeBEq a a = true
    | .var _ => by simp [aeBEq]
    | .null => rfl
    | .extra0 => rfl
    | .extra1 => rfl
    | .extra2 => rfl
    | .extra3 => rfl
    | .lastTok => rfl
    | .tokState => rfl
    | .pyNone => rfl
    | .pyTrue => rfl
    | .pyFalse => rfl
    | .pyEllipsis => rfl
    | .int _ => by simp [aeBEq]
    | .str _ => by simp [aeBEq]
    | .ctor _ => by simp [aeBEq]
    | .mk _ as => by simp [aeBEq, aeListBEq_refl as]
    | .call _ as => by simp [aeBEq, aeListBEq_refl as]
    | .check a => aeBEq_refl a
    | .checkNull a => aeBEq_refl a
    | .checkVersion a b c => by simp [aeBEq, aeBEq_refl a, aeBEq_refl b, aeBEq_refl c]
    | .ite a b c => by simp [aeBEq, aeBEq_refl a, aeBEq_refl b, aeBEq_refl c]
    | .and_ a b => by simp [aeBEq, aeBEq_refl a, aeBEq_refl b]
    | .or_ a b => by simp [aeBEq, aeBEq_refl a, aeBEq_refl b]
    | .eq a b => by simp [aeBEq, aeBEq_refl a, aeBEq_refl b]
    | .not_ a => aeBEq_refl a
    | .sub a b => by simp [aeBEq, aeBEq_refl a, aeBEq_refl b]
    | .add a b => by simp [aeBEq, aeBEq_refl a, aeBEq_refl b]
    | .field a _ => by simp [aeBEq, aeBEq_refl a]
    | .kind a => aeBEq_refl a
    | .attr a _ => by simp [aeBEq, aeBEq_refl a]

  private theorem aeListBEq_refl : ∀ (xs : List AE), aeListBEq xs xs = true
    | [] => rfl
    | a :: as => by simp [aeListBEq, aeBEq_refl a, aeListBEq_refl as]
end

instance : BEq AE := ⟨aeBEq⟩
instance : LawfulBEq AE where
  eq_of_beq h := aeBEq_eq _ _ h
  rfl := aeBEq_refl _

private theorem id_pure {α : Type} (a : α) : (pure a : Id α) = a := rfl
private theorem id_bind {α β : Type} (a : Id α) (f : α → Id β) : (a >>= f : Id β) = f a := rfl

/-! ### Sort lattice operations (`unwrapOpt`, `elemOfSeq`, `joinTwo`) -/

def unwrapOpt : PegSort → PegSort
  | .opt s => s
  | s => s

def elemOfSeq (s : PegSort) : PegSort :=
  match unwrapOpt s with
  | .bot => .bot
  | .seq e | .neSeq e => e
  | _ => .any

def isNonEmptySeq : PegSort → Bool
  | .neSeq _ => true
  | _ => false

def atomicJoinCand : List PegSort :=
  [.captureName, .nameStore, .nameLoad, .attrExpr, .nameOrAttr,
   .realNum, .imagNum, .numConst, .signedReal, .signedNum, .matchValExpr, .mapKeyExpr,
   .exprLoad, .exprStore, .exprDel, .funcDef, .classDef, .stmt,
   .patFalse, .patTrue, .ndPairReq, .ndPairOpt, .kvPairNN, .kvPair, .any]

def asOpt? : PegSort → Option PegSort
  | .opt s => some s
  | _ => none

def asSeq? : PegSort → Option (Bool × PegSort)
  | .seq s => some (false, s)
  | .neSeq s => some (true, s)
  | _ => none

def joinTwoAtomic (a b : PegSort) : PegSort :=
  (atomicJoinCand.find? fun c => subSort a c && subSort b c).getD .any

def joinTwoFuel : Nat → PegSort → PegSort → PegSort
  | 0, _, _ => .any
  | n + 1, a, b =>
    if a == .bot then b
    else if b == .bot then a
    else if subSort a b then b
    else if subSort b a then a
    else match asOpt? a, asOpt? b with
    | some sa, some sb => .opt (joinTwoFuel n sa sb)
    | some sa, none => .opt (joinTwoFuel n sa b)
    | none, some sb => .opt (joinTwoFuel n a sb)
    | none, none =>
      match asSeq? a, asSeq? b with
      | some (true, sa), some (true, sb) => .neSeq (joinTwoFuel n sa sb)
      | some (_, sa), some (_, sb) => .seq (joinTwoFuel n sa sb)
      | _, _ => joinTwoAtomic a b

def joinTwo (a b : PegSort) : PegSort := joinTwoFuel 8 a b

theorem valSat_unwrapOpt {s : PegSort} {v : Ast} (hv : ValSat s v) (hnn : v ≠ .null) :
    ValSat (unwrapOpt s) v := by
  cases s with
  | opt s' =>
    rcases hv with rfl | hv'
    · exact absurd rfl hnn
    · exact hv'
  | _ => exact hv

theorem valSat_elemOfSeq {s : PegSort} {xs : List Ast} (hv : ValSat s (.seq xs)) :
    ∀ y ∈ xs, ValSat (elemOfSeq s) y := by
  unfold elemOfSeq
  cases s with
  | opt s' =>
    rcases hv with hbad | hv'
    · cases hbad
    · cases s' with
      | bot => exact False.elim hv'
      | seq e => obtain ⟨xs', heq, hxs⟩ := hv'; cases heq; exact hxs
      | neSeq e => obtain ⟨xs', heq, _, hxs⟩ := hv'; cases heq; exact hxs
      | _ => intro _ _; trivial
  | bot => exact False.elim hv
  | seq e => obtain ⟨xs', heq, hxs⟩ := hv; cases heq; exact hxs
  | neSeq e => obtain ⟨xs', heq, _, hxs⟩ := hv; cases heq; exact hxs
  | _ => intro _ _; trivial

theorem valSat_elemOfSeq_seqOf {s : PegSort} {v : Ast} (hv : ValSat s v) :
    ∀ y ∈ seqOf v, ValSat (elemOfSeq s) y := by
  cases v with
  | seq xs => exact valSat_elemOfSeq hv
  | _ => intro _ h; cases h

theorem valSat_isNonEmptySeq {s : PegSort} {v : Ast} (hne : isNonEmptySeq s = true) (hv : ValSat s v) :
    ∃ xs, v = .seq xs ∧ xs ≠ [] ∧ ∀ y ∈ xs, ValSat (elemOfSeq s) y := by
  cases s with
  | neSeq e => exact hv
  | _ => cases hne

private theorem joinTwoAtomic_sound (a b : PegSort) :
    (∀ x, ValSat a x → ValSat (joinTwoAtomic a b) x) ∧
    (∀ x, ValSat b x → ValSat (joinTwoAtomic a b) x) := by
  unfold joinTwoAtomic
  cases hf : atomicJoinCand.find? (fun c => subSort a c && subSort b c) with
  | none => exact ⟨fun _ _ => trivial, fun _ _ => trivial⟩
  | some c =>
    have hfc := List.find?_some hf
    simp only [Bool.and_eq_true] at hfc
    exact ⟨fun _ hx => subSort_sound hfc.1 hx, fun _ hx => subSort_sound hfc.2 hx⟩

private theorem joinTwoFuel_sound :
    ∀ (n : Nat) (a b : PegSort),
      (∀ x, ValSat a x → ValSat (joinTwoFuel n a b) x) ∧
      (∀ x, ValSat b x → ValSat (joinTwoFuel n a b) x) := by
  intro n
  induction n with
  | zero => intro _ _; exact ⟨fun _ _ => trivial, fun _ _ => trivial⟩
  | succ n ih =>
    intro a b
    unfold joinTwoFuel
    by_cases ha : (a == .bot) = true
    · simp only [ha, ↓reduceIte]
      have ha' : a = .bot := by simpa using ha
      subst ha'; exact ⟨fun _ hx => False.elim hx, fun _ hx => hx⟩
    · simp only [ha, Bool.false_eq_true, ↓reduceIte]
      by_cases hb : (b == .bot) = true
      · simp only [hb, ↓reduceIte]
        have hb' : b = .bot := by simpa using hb
        subst hb'; exact ⟨fun _ hx => hx, fun _ hx => False.elim hx⟩
      · simp only [hb, Bool.false_eq_true, ↓reduceIte]
        by_cases h1 : subSort a b = true
        · simp only [h1, ↓reduceIte]
          exact ⟨fun _ hx => subSort_sound h1 hx, fun _ hx => hx⟩
        · simp only [h1, Bool.false_eq_true, ↓reduceIte]
          by_cases h2 : subSort b a = true
          · simp only [h2, ↓reduceIte]
            exact ⟨fun _ hx => hx, fun _ hx => subSort_sound h2 hx⟩
          · simp only [h2, Bool.false_eq_true, ↓reduceIte]
            cases hoa : asOpt? a with
            | some sa =>
              cases a with
              | opt sa' =>
                simp only [asOpt?, Option.some.injEq] at hoa; subst hoa
                cases hob : asOpt? b with
                | some sb =>
                  cases b with
                  | opt sb' =>
                    simp only [asOpt?, Option.some.injEq] at hob; subst hob
                    dsimp only [asOpt?]
                    have hrec := ih sa' sb'
                    refine ⟨fun x hx => ?_, fun x hx => ?_⟩
                    · rcases hx with rfl | hx'; exact Or.inl rfl; exact Or.inr (hrec.1 _ hx')
                    · rcases hx with rfl | hx'; exact Or.inl rfl; exact Or.inr (hrec.2 _ hx')
                  | _ => cases hob
                | none =>
                  simp only [asOpt?, hob]
                  have hrec := ih sa' b
                  refine ⟨fun x hx => ?_, fun x hx => ?_⟩
                  · rcases hx with rfl | hx'; exact Or.inl rfl; exact Or.inr (hrec.1 _ hx')
                  · exact Or.inr (hrec.2 _ hx)
              | _ => cases hoa
            | none =>
              cases hob : asOpt? b with
              | some sb =>
                cases b with
                | opt sb' =>
                  simp only [asOpt?, Option.some.injEq] at hob; subst hob
                  simp only [hoa, asOpt?]
                  have hrec := ih a sb'
                  refine ⟨fun x hx => ?_, fun x hx => ?_⟩
                  · exact Or.inr (hrec.1 _ hx)
                  · rcases hx with rfl | hx'; exact Or.inl rfl; exact Or.inr (hrec.2 _ hx')
                | _ => cases hob
              | none =>
                simp only [hoa, hob]
                cases hsa : asSeq? a with
                | none => simp only [hsa]; exact joinTwoAtomic_sound a b
                | some pa =>
                  cases hsb : asSeq? b with
                  | none => simp only [hsa, hsb]; exact joinTwoAtomic_sound a b
                  | some pb =>
                    obtain ⟨na, sa⟩ := pa; obtain ⟨nb, sb⟩ := pb
                    have hrec := ih sa sb
                    cases a <;> cases hsa
                    all_goals cases b <;> cases hsb
                    · exact ⟨fun x ⟨xs, hx, hxs⟩ => ⟨xs, hx, fun y hy => hrec.1 y (hxs y hy)⟩,
                        fun x ⟨xs, hx, hxs⟩ => ⟨xs, hx, fun y hy => hrec.2 y (hxs y hy)⟩⟩
                    · exact ⟨fun x ⟨xs, hx, hxs⟩ => ⟨xs, hx, fun y hy => hrec.1 y (hxs y hy)⟩,
                        fun x ⟨xs, hx, _, hxs⟩ => ⟨xs, hx, fun y hy => hrec.2 y (hxs y hy)⟩⟩
                    · exact ⟨fun x ⟨xs, hx, _, hxs⟩ => ⟨xs, hx, fun y hy => hrec.1 y (hxs y hy)⟩,
                        fun x ⟨xs, hx, hxs⟩ => ⟨xs, hx, fun y hy => hrec.2 y (hxs y hy)⟩⟩
                    · exact ⟨fun x ⟨xs, hx, hne, hxs⟩ => ⟨xs, hx, hne, fun y hy => hrec.1 y (hxs y hy)⟩,
                        fun x ⟨xs, hx, hne, hxs⟩ => ⟨xs, hx, hne, fun y hy => hrec.2 y (hxs y hy)⟩⟩

theorem joinTwo_sound_left {a b : PegSort} {x : Ast} (hx : ValSat a x) : ValSat (joinTwo a b) x :=
  (joinTwoFuel_sound 8 a b).1 x hx

theorem joinTwo_sound_right {a b : PegSort} {x : Ast} (hx : ValSat b x) : ValSat (joinTwo a b) x :=
  (joinTwoFuel_sound 8 a b).2 x hx

/-! ### Decidable `inferAE`, `inferMk`, `inferCall`, `aeSpanSafe` -/

def isExtraTail : List AE → Bool
  | [.extra0, .extra1, .extra2, .extra3] => true
  | _ => false

def hasExArgs (args : List AE) (n : Nat) (extraOk : Bool) : Bool :=
  extraOk && args.length == n + 4 && isExtraTail (args.drop n)

def stripCheck : AE → AE
  | .check e => e
  | .checkNull e => e
  | e => e

def isNullAE : AE → Bool
  | .null => true
  | _ => false

def isInt0AE : AE → Bool
  | .int 0 => true
  | _ => false

def isSingletonConstAE : AE → Bool
  | .pyNone | .pyTrue | .pyFalse => true
  | _ => false

def varOfAE : AE → Option Nat
  | .var i => some i
  | _ => none

def inferMk (sorts : List PegSort) (ords : List Bool) (extraOk isDebugFmt : Bool)
    (c : Ctor) (args : List AE) (ss : List PegSort) : PegSort :=
  let s (i : Nat) := ss.getD i .any
  let a (i : Nat) := args.getD i .null
  let hasEx := hasExArgs args c.fields.length extraOk
  match c with
  | .Pass | .Break | .Continue => if hasEx then .stmt else .any
  | .Expr => if hasEx && subSort (s 0) .exprLoad then .stmt else .any
  | .Return => if hasEx && subSort (s 0) (.opt .exprLoad) then .stmt else .any
  | .Delete => if hasEx && subSort (s 0) (.neSeq .exprDel) then .stmt else .any
  | .Assign => if hasEx && subSort (s 0) (.neSeq .exprStore) && subSort (s 1) .exprLoad then .stmt else .any
  | .AugAssign => if hasEx && subSort (s 0) .exprStore && subSort (s 2) .exprLoad then .stmt else .any
  | .AnnAssign =>
    let simpleOk := isInt0AE (a 3) || subSort (s 0) .nameStore
    if hasEx && simpleOk && subSort (s 0) .exprStore && subSort (s 1) .exprLoad && subSort (s 2) (.opt .exprLoad)
    then .stmt else .any
  | .TypeAlias =>
    if hasEx && subSort (s 0) .nameStore && subSort (s 1) (.opt (.seq .typeParam)) && subSort (s 2) .exprLoad
    then .stmt else .any
  | .For | .AsyncFor =>
    if hasEx && subSort (s 0) .exprStore && subSort (s 1) .exprLoad && subSort (s 2) (.neSeq .stmt) &&
       subSort (s 3) (.opt (.seq .stmt)) then .stmt else .any
  | .While | .If =>
    if hasEx && subSort (s 0) .exprLoad && subSort (s 1) (.neSeq .stmt) && subSort (s 2) (.opt (.seq .stmt))
    then .stmt else .any
  | .With | .AsyncWith =>
    if hasEx && subSort (s 0) (.neSeq .withItem) && subSort (s 1) (.neSeq .stmt) then .stmt else .any
  | .Match =>
    if hasEx && subSort (s 0) .exprLoad && subSort (s 1) (.neSeq .case_) then .stmt else .any
  | .Raise =>
    let excOk := (isNullAE (a 0) && isNullAE (a 1)) || (subSort (s 0) .exprLoad && subSort (s 1) (.opt .exprLoad))
    if hasEx && excOk then .stmt else .any
  | .Try | .TryStar =>
    let bodyOk := subSort (s 0) (.neSeq .stmt)
    let hNe := subSort (s 1) (.neSeq .handler)
    let fbNe := isNullAE (a 1) && isNullAE (a 2) && subSort (s 3) (.neSeq .stmt)
    if hasEx && bodyOk && ((hNe && subSort (s 2) (.opt (.seq .stmt)) && subSort (s 3) (.opt (.seq .stmt))) || fbNe)
    then .stmt else .any
  | .Assert =>
    if hasEx && subSort (s 0) .exprLoad && subSort (s 1) (.opt .exprLoad) then .stmt else .any
  | .Import =>
    if hasEx && subSort (s 0) (.neSeq .alias_) then .stmt else .any
  | .ImportFrom =>
    let lvlOk := match a 2 with | .call .seq_count_dots [_] => true | _ => false
    if hasEx && lvlOk && subSort (s 1) (.neSeq .alias_) then .stmt else .any
  | .Global | .Nonlocal =>
    if hasEx && subSort (s 0) (.neSeq .ident) then .stmt else .any
  | .FunctionDef | .AsyncFunctionDef =>
    if hasEx && subSort (s 0) .ident && subSort (s 1) .args && subSort (s 2) (.neSeq .stmt) &&
       subSort (s 3) (.opt (.seq .exprLoad)) && subSort (s 4) (.opt .exprLoad) &&
       subSort (s 6) (.opt (.seq .typeParam)) then .funcDef else .any
  | .ClassDef =>
    if hasEx && subSort (s 0) .ident && subSort (s 1) (.opt (.seq .exprLoad)) &&
       subSort (s 2) (.opt (.seq .keyword)) && subSort (s 3) (.neSeq .stmt) &&
       subSort (s 4) (.opt (.seq .exprLoad)) && subSort (s 5) (.opt (.seq .typeParam)) then .classDef else .any
  | .arg_ =>
    if hasEx && subSort (s 0) .ident && subSort (s 1) (.opt .exprLoad) then .arg else .any
  | .keyword_ =>
    if hasEx && subSort (s 1) .exprLoad then .keyword else .any
  | .alias_ =>
    if hasEx && subSort (s 0) .ident && subSort (s 1) (.opt .ident) then .alias_ else .any
  | .comprehension_ =>
    if args.length == 4 && subSort (s 0) .exprStore && subSort (s 1) .exprLoad && subSort (s 2) (.opt (.seq .exprLoad))
    then .comp else .any
  | .withitem_ =>
    if args.length == 2 && subSort (s 0) .exprLoad && subSort (s 1) (.opt .exprStore) then .withItem else .any
  | .match_case_ =>
    if args.length == 3 && subSort (s 0) .patFalse && subSort (s 1) (.opt .exprLoad) && subSort (s 2) (.neSeq .stmt)
    then .case_ else .any
  | .ExceptHandler =>
    if hasEx && subSort (s 0) (.opt .exprLoad) && subSort (s 1) (.opt .ident) && subSort (s 2) (.neSeq .stmt)
    then .handler else .any
  | .TypeVar =>
    if hasEx && subSort (s 0) .ident && subSort (s 1) (.opt .exprLoad) && subSort (s 2) (.opt .exprLoad)
    then .typeParam else .any
  | .ParamSpec | .TypeVarTuple =>
    if hasEx && subSort (s 0) .ident && subSort (s 1) (.opt .exprLoad) then .typeParam else .any
  | .BoolOp =>
    let ok2 := match stripCheck (a 1) with
      | .call .seq_insert_in_front [.var i, .var j] =>
        subSort (sorts.getD i (.opt .bot)) .exprLoad && subSort (sorts.getD j (.opt .bot)) (.neSeq .exprLoad)
      | _ => false
    if hasEx && ok2 then .exprLoad else .any
  | .BinOp =>
    if hasEx && (a 1 == .ctor .Add || a 1 == .ctor .Sub) && subSort (s 0) .signedReal && subSort (s 2) .imagNum
    then .matchValExpr
    else if hasEx && subSort (s 0) .exprLoad && subSort (s 2) .exprLoad then .exprLoad else .any
  | .UnaryOp =>
    if hasEx && (a 0 == .ctor .UAdd || a 0 == .ctor .USub) then
      if subSort (s 1) .realNum then .signedReal
      else if subSort (s 1) .numConst then .signedNum
      else if subSort (s 1) .exprLoad then .exprLoad else .any
    else if hasEx && subSort (s 1) .exprLoad then .exprLoad else .any
  | .Lambda =>
    if hasEx && subSort (s 0) .args && subSort (s 1) .exprLoad then .exprLoad else .any
  | .IfExp =>
    if hasEx && subSort (s 0) .exprLoad && subSort (s 1) .exprLoad && subSort (s 2) .exprLoad then .exprLoad else .any
  | .Dict =>
    let ok := match stripCheck (a 0), stripCheck (a 1) with
      | .call .get_keys [.var i], .call .get_values [.var j] =>
        i == j && subSort (sorts.getD i (.opt .bot)) (.opt (.seq .kvPair))
      | _, _ => false
    if hasEx && ok then .exprLoad else .any
  | .Set =>
    if hasEx && subSort (s 0) (.opt (.seq .exprLoad)) then .exprLoad else .any
  | .ListComp | .SetComp | .GeneratorExp =>
    if hasEx && subSort (s 0) .exprLoad && subSort (s 1) (.neSeq .comp) then .exprLoad else .any
  | .DictComp =>
    if hasEx && subSort (s 0) .exprLoad && subSort (s 1) (.opt .exprLoad) && subSort (s 2) (.neSeq .comp)
    then .exprLoad else .any
  | .Yield => if hasEx && subSort (s 0) (.opt .exprLoad) then .exprLoad else .any
  | .YieldFrom | .Await => if hasEx && subSort (s 0) .exprLoad then .exprLoad else .any
  | .Compare =>
    let ok := match stripCheck (a 1), stripCheck (a 2) with
      | .call .get_cmpops [.var i], .call .get_exprs [.var j] =>
        i == j && subSort (sorts.getD i (.opt .bot)) (.neSeq .cmpopPair)
      | _, _ => false
    if hasEx && subSort (s 0) .exprLoad && ok then .exprLoad else .any
  | .Call =>
    if a 0 == .call .dummy_name [] then
      if hasEx && subSort (s 1) (.opt (.seq .exprLoad)) && subSort (s 2) (.opt (.seq .keyword))
      then .callArgs else .any
    else
      if hasEx && subSort (s 0) .exprLoad && subSort (s 1) (.opt (.seq .exprLoad)) && subSort (s 2) (.opt (.seq .keyword))
      then .exprLoad else .any
  | .Constant =>
    if !hasEx then .any
    else if isSingletonConstAE (a 0) then .mapKeyExpr
    else .exprLoad
  | .Attribute =>
    if !hasEx || !subSort (s 1) .ident then .any
    else if a 2 == .ctor .Load then
      if subSort (s 0) .nameOrAttr then .attrExpr
      else if subSort (s 0) .exprLoad then .exprLoad else .any
    else if a 2 == .ctor .Store && subSort (s 0) .exprLoad then .exprStore
    else if a 2 == .ctor .Del && subSort (s 0) .exprLoad then .exprDel
    else .any
  | .Subscript =>
    if !hasEx || !subSort (s 0) .exprLoad || !subSort (s 1) .exprLoad then .any
    else if a 2 == .ctor .Load then .exprLoad
    else if a 2 == .ctor .Store then .exprStore
    else if a 2 == .ctor .Del then .exprDel
    else .any
  | .Starred =>
    if !hasEx then .any
    else if a 1 == .ctor .Load && subSort (s 0) .exprLoad then .exprLoad
    else if a 1 == .ctor .Store && subSort (s 0) .exprStore then .exprStore
    else if a 1 == .ctor .Del && subSort (s 0) .exprDel then .exprDel
    else .any
  | .List | .Tuple =>
    if !hasEx then .any
    else if a 1 == .ctor .Load && subSort (s 0) (.opt (.seq .exprLoad)) then .exprLoad
    else if a 1 == .ctor .Store && subSort (s 0) (.opt (.seq .exprStore)) then .exprStore
    else if a 1 == .ctor .Del && subSort (s 0) (.opt (.seq .exprDel)) then .exprDel
    else .any
  | .Slice =>
    if hasEx && subSort (s 0) (.opt .exprLoad) && subSort (s 1) (.opt .exprLoad) && subSort (s 2) (.opt .exprLoad)
    then .exprLoad else .any
  | .NamedExpr =>
    if hasEx && subSort (s 0) .nameStore && subSort (s 1) .exprLoad then .exprLoad else .any
  | .MatchValue => if hasEx && subSort (s 0) .matchValExpr then .patFalse else .any
  | .MatchSingleton => if hasEx && isSingletonConstAE (a 0) then .patFalse else .any
  | .MatchSequence => if hasEx && subSort (s 0) (.opt (.seq .patTrue)) then .patFalse else .any
  | .MatchStar =>
    if hasEx && (isNullAE (a 0) || s 0 == .captureName_id) then .patTrue else .any
  | .MatchAs =>
    let ok1 := isNullAE (a 0) && (isNullAE (a 1) || s 1 == .captureName_id)
    let ok2 := subSort (s 0) .patFalse && s 1 == .captureName_id
    if hasEx && (ok1 || ok2) then .patFalse else .any
  | .MatchMapping =>
    let restOk := isNullAE (a 2) || s 2 == .captureName_id
    if !hasEx || !restOk then .any
    else if isNullAE (a 0) && isNullAE (a 1) then .patFalse
    else match stripCheck (a 0), stripCheck (a 1) with
      | .call .get_pattern_keys [.var i], .call .get_patterns [.var j] =>
        if i == j && subSort (sorts.getD i (.opt .bot)) (.opt (.seq .kpPairMap)) then .patFalse else .any
      | _, _ => .any
  | .MatchClass =>
    if !hasEx || !subSort (s 0) .nameOrAttr || !subSort (s 1) (.opt (.seq .patFalse)) then .any
    else if isNullAE (a 2) && isNullAE (a 3) then .patFalse
    else match stripCheck (a 2), stripCheck (a 3) with
      | .call .map_names_to_ids [inner], .call .get_patterns [.var j] =>
        match stripCheck inner with
        | .call .get_pattern_keys [.var i] =>
          if i == j && subSort (sorts.getD i (.opt .bot)) (.opt (.seq .kpPairKw)) then .patFalse else .any
        | _ => .any
      | _, _ => .any
  | _ => .any

def inferCall (sorts : List PegSort) (ords : List Bool) (extraOk isDebugFmt : Bool)
    (h : Helper) (args : List AE) (ss : List PegSort) : PegSort :=
  let s (i : Nat) := ss.getD i .any
  let a (i : Nat) := args.getD i .null
  match h with
  | .RAISE_SYNTAX_ERROR | .RAISE_INDENTATION_ERROR | .RAISE_SYNTAX_ERROR_ON_NEXT_TOKEN
  | .RAISE_SYNTAX_ERROR_KNOWN_LOCATION | .RAISE_SYNTAX_ERROR_KNOWN_RANGE
  | .RAISE_SYNTAX_ERROR_STARTING_FROM | .RAISE_ERROR_KNOWN_LOCATION => .bot
  | .make_module => if subSort (s 0) (.opt (.seq .stmt)) then .mod else .any
  | .register_stmts => s 0
  | .singleton_seq => .neSeq (s 0)
  | .seq_insert_in_front => .neSeq (joinTwo (s 0) (elemOfSeq (s 1)))
  | .seq_flatten =>
    match s 0 with
    | .bot => .bot
    | .neSeq .bot => .neSeq .bot
    | .neSeq (.neSeq e) => .neSeq e
    | s0 => .seq (elemOfSeq (elemOfSeq s0))
  | .join_sequences =>
    let e := joinTwo (elemOfSeq (s 0)) (elemOfSeq (s 1))
    if isNonEmptySeq (s 0) || isNonEmptySeq (s 1) then .neSeq e else .seq e
  | .map_names_to_ids =>
    if subSort (s 0) (.neSeq .nameLoad) then .neSeq .ident
    else if subSort (s 0) (.opt (.seq .nameLoad)) then .seq .ident
    else .any
  | .join_names_with_dot =>
    match args with
    | [.var i, .var j] =>
      if decide (i < j) && subSort (sorts.getD i (.opt .bot)) .nameLoad &&
         subSort (sorts.getD j (.opt .bot)) .nameLoad then .nameLoad else .any
    | _ => .any
  | .alias_for_star => if hasExArgs args 0 extraOk then .alias_ else .any
  | .cmpop_expr_pair => if subSort (s 1) .exprLoad then .cmpopPair else .any
  | .key_value_pair =>
    if subSort (s 0) .exprLoad && subSort (s 1) .exprLoad then .kvPairNN
    else if subSort (s 0) (.opt .exprLoad) && subSort (s 1) .exprLoad then .kvPair
    else .any
  | .key_pattern_pair =>
    if subSort (s 0) .nameLoad && subSort (s 1) .patFalse then .kpPairKw
    else if subSort (s 0) .mapKeyExpr && subSort (s 1) .patFalse then .kpPairMap
    else .any
  | .set_expr_context =>
    if a 1 == .ctor .Store then
      if subSort (s 0) .captureName then .captureName
      else if subSort (s 0) .nameLoad then .nameStore
      else if subSort (s 0) .exprStore then .exprStore
      else .any
    else if a 1 == .ctor .Del then
      if subSort (s 0) .nameLoad || subSort (s 0) .exprDel then .exprDel else .any
    else .any
  | .add_type_comment_to_arg => if subSort (s 0) .arg then .arg else .any
  | .name_default_pair =>
    if subSort (s 0) .arg && subSort (s 1) .exprLoad then .ndPairReq
    else if subSort (s 0) .arg && subSort (s 1) (.opt .exprLoad) then .ndPairOpt
    else .any
  | .slash_with_default =>
    if subSort (s 0) (.opt (.seq .arg)) && subSort (s 1) (.opt (.seq .ndPairReq)) then .slashWith else .any
  | .star_etc =>
    if subSort (s 0) (.opt .arg) && subSort (s 1) (.opt (.seq .ndPairOpt)) && subSort (s 2) (.opt .arg)
    then .starEtc else .any
  | .empty_arguments => .args
  | .make_arguments =>
    let disj := isNullAE (a 0) || isNullAE (a 1)
    if disj && subSort (s 0) (.opt (.seq .arg)) && subSort (s 1) (.opt .slashWith) &&
       subSort (s 2) (.opt (.seq .arg)) && subSort (s 3) (.opt (.seq .ndPairReq)) &&
       subSort (s 4) (.opt .starEtc) then .args else .any
  | .function_def_decorators =>
    if subSort (s 0) (.seq .exprLoad) && subSort (s 1) .funcDef then .stmt else .any
  | .class_def_decorators =>
    if subSort (s 0) (.seq .exprLoad) && subSort (s 1) .classDef then .stmt else .any
  | .keyword_or_starred =>
    if a 1 == .int 0 && subSort (s 0) .exprLoad then .kwOrStarred
    else if a 1 == .int 1 && subSort (s 0) .keyword then .kwOrStarred
    else .any
  | .collect_call_seqs =>
    if hasExArgs args 2 extraOk && subSort (s 0) (.opt (.seq .exprLoad)) && subSort (s 1) (.opt (.seq .kwOrStarred))
    then .callArgs else .any
  | .seq_extract_starred_exprs =>
    if subSort (s 0) (.opt (.seq .kwOrStarred)) then .opt (.seq .exprLoad) else .any
  | .seq_delete_starred_exprs =>
    if subSort (s 0) (.opt (.seq .kwOrStarred)) then .opt (.seq .keyword) else .any
  | .checked_from_import =>
    if hasExArgs args 4 extraOk && subSort (s 2) (.neSeq .alias_) then .stmt else .any
  | .ensure_real => if subSort (s 0) .numConst then .realNum else .any
  | .ensure_imaginary => if subSort (s 0) .numConst then .imagNum else .any
  | .constant_from_string | .constant_from_token | .decoded_constant_from_token =>
    if subSort (s 0) .nwTok then .matchValExpr else .any
  | .check_fstring_conversion =>
    match args with
    | [_, .var j] => if subSort (sorts.getD j (.opt .bot)) .nameLoad then .resTokMeta else .any
    | _ => .any
  | .setup_full_format_spec =>
    match args with
    | [_, .var m, .extra0, .extra1, .extra2, .extra3] =>
      if extraOk && ords.getD m false && subSort (sorts.getD m (.opt .bot)) (.seq .exprLoad)
      then .resTokMeta else .any
    | _ => .any
  | .formatted_value | .interpolation =>
    match args with
    | [.var 1, .var 2, .var 3, .var 4, .var 5, .extra0, .extra1, .extra2, .extra3] =>
      if extraOk && isDebugFmt &&
         subSort (sorts.getD 1 (.opt .bot)) .exprLoad &&
         subSort (sorts.getD 3 (.opt .bot)) (.opt .resTokMeta) &&
         subSort (sorts.getD 4 (.opt .bot)) (.opt .resTokMeta)
      then .exprLoad else .any
    | _ => .any
  | .joined_str | .template_str =>
    match args with
    | [.var i, .var m, .var j] =>
      if decide (i < j) && ords.getD m false &&
         subSort (sorts.getD i (.opt .bot)) .nwTok &&
         subSort (sorts.getD m (.opt .bot)) (.opt (.seq .exprLoad)) &&
         subSort (sorts.getD j (.opt .bot)) .nwTok
      then .matchValExpr else .any
    | _ => .any
  | .concatenate_strings =>
    match args with
    | [.var m, .extra0, .extra1, .extra2, .extra3] =>
      if extraOk && ords.getD m false && subSort (sorts.getD m (.opt .bot)) (.neSeq .matchValExpr)
      then .matchValExpr else .any
    | _ => .any
  | .concatenate_tstrings =>
    match args with
    | [.var m, .extra0, .extra1, .extra2, .extra3] =>
      if extraOk && ords.getD m false && subSort (sorts.getD m (.opt .bot)) (.opt (.seq .exprLoad))
      then .matchValExpr else .any
    | _ => .any
  | .asdl_seq_GET =>
    if a 1 == .int 0 && isNonEmptySeq (s 0) then elemOfSeq (s 0) else .any
  | _ => .any

mutual
  def inferAE (sorts : List PegSort) (ords : List Bool) (extraOk isDebugFmt : Bool) : AE → PegSort
    | .null => .opt .bot
    | .var i => sorts.getD i (.opt .bot)
    | .check e | .checkNull e | .checkVersion _ _ e => inferAE sorts ords extraOk isDebugFmt e
    | .field e fn =>
      let s := inferAE sorts ords extraOk isDebugFmt e
      if s == .bot then .bot
      else if fn == "id" then
        if subSort s .captureName then .captureName_id
        else if subSort s .nameLoad || subSort s .nameStore then .ident
        else .any
      else if fn == "args" then
        if subSort s .callArgs then .seq .exprLoad else .any
      else if fn == "keywords" then
        if subSort s .callArgs then .seq .keyword else .any
      else .any
    | .attr e an =>
      let s := inferAE sorts ords extraOk isDebugFmt e
      if an == "key" then
        if subSort s .kvPairNN then .exprLoad
        else if subSort s .kvPair then .opt .exprLoad
        else .any
      else if an == "value" then
        if subSort s .kvPair then .exprLoad else .any
      else .any
    | .ite c t e =>
      match c, t, e with
      | .eq (.call .asdl_seq_LEN [.var i]) (.int 1),
        .call .asdl_seq_GET [.var i', .int 0],
        .mk .MatchOr [.var i'', .extra0, .extra1, .extra2, .extra3] =>
        if i == i' && i == i'' && extraOk && subSort (sorts.getD i (.opt .bot)) (.neSeq .patFalse) then
          .patFalse
        else .any
      | .var i, t, e =>
        let sorts' := sorts.set i (unwrapOpt (sorts.getD i (.opt .bot)))
        joinTwo (inferAE sorts' ords extraOk isDebugFmt t) (inferAE sorts ords extraOk isDebugFmt e)
      | _, t, e =>
        joinTwo (inferAE sorts ords extraOk isDebugFmt t) (inferAE sorts ords extraOk isDebugFmt e)
    | .mk c args => inferMk sorts ords extraOk isDebugFmt c args (inferList sorts ords extraOk isDebugFmt args)
    | .call h args => inferCall sorts ords extraOk isDebugFmt h args (inferList sorts ords extraOk isDebugFmt args)
    | _ => .any

  def inferList (sorts : List PegSort) (ords : List Bool) (extraOk isDebugFmt : Bool) : List AE → List PegSort
    | [] => []
    | a :: as => inferAE sorts ords extraOk isDebugFmt a :: inferList sorts ords extraOk isDebugFmt as

end

/-- True when `evalA env ex ae` is guaranteed to produce a value satisfying `LocSpanInv`. -/
def aeSpanSafe (sorts : List PegSort) (ords : List Bool) (extraOk isDebugFmt : Bool) : AE → Bool
  | .var _ | .null | .extra0 | .extra1 | .extra2 | .extra3 | .tokState
  | .pyNone | .pyTrue | .pyFalse | .pyEllipsis | .int _ | .str _
  | .eq _ _ | .and_ _ _ | .or_ _ _ | .not_ _ | .add _ _ | .sub _ _ => true
  | .ctor c => c != .Name && c != .Constant && c != .JoinedStr && c != .TemplateStr && c != .PResultTokenWithMetadata
  | .check e | .checkNull e | .checkVersion _ _ e => aeSpanSafe sorts ords extraOk isDebugFmt e
  | .ite c t e =>
    match c, t, e with
    | .eq (.call .asdl_seq_LEN [.var i]) (.int 1),
      .call .asdl_seq_GET [.var i', .int 0],
      .mk .MatchOr [.var i'', .extra0, .extra1, .extra2, .extra3] =>
      i == i' && i == i'' && extraOk && subSort (sorts.getD i (.opt .bot)) (.neSeq .patFalse)
    | .var i, t, e =>
      let sorts' := sorts.set i (unwrapOpt (sorts.getD i (.opt .bot)))
      aeSpanSafe sorts' ords extraOk isDebugFmt t && aeSpanSafe sorts ords extraOk isDebugFmt e
    | _, t, e =>
      aeSpanSafe sorts ords extraOk isDebugFmt t && aeSpanSafe sorts ords extraOk isDebugFmt e
  | .mk c args =>
    match c with
    | .Name | .JoinedStr | .TemplateStr | .PResultTokenWithMetadata => false
    | .Constant => hasExArgs args 2 extraOk
    | _ => true
  | .call h args =>
    match h with
    | .seq_first_item | .seq_last_item | .get_last_comprehension_item | .asdl_seq_GET
    | .PyBytes_AS_STRING => false
    | .register_stmts | .ensure_real | .ensure_imaginary | .set_expr_context
    | .add_type_comment_to_arg =>
      match args with | a0 :: _ => aeSpanSafe sorts ords extraOk isDebugFmt a0 | _ => false
    | .function_def_decorators | .class_def_decorators =>
      match args with | [_, a1] => aeSpanSafe sorts ords extraOk isDebugFmt a1 | _ => false
    | .join_names_with_dot =>
      match args with
      | [.var i, .var j] =>
        decide (i < j) && subSort (sorts.getD i (.opt .bot)) .nameLoad &&
        subSort (sorts.getD j (.opt .bot)) .nameLoad
      | _ => false
    | .constant_from_token | .decoded_constant_from_token | .constant_from_string =>
      match args with
      | [a0] => subSort (inferAE sorts ords extraOk isDebugFmt a0) .nwTok &&
                aeSpanSafe sorts ords extraOk isDebugFmt a0
      | _ => false
    | .check_fstring_conversion =>
      match args with
      | [_, .var j] => subSort (sorts.getD j (.opt .bot)) .nameLoad
      | _ => false
    | .setup_full_format_spec =>
      match args with
      | [_, .var m, .extra0, .extra1, .extra2, .extra3] =>
        extraOk && ords.getD m false && subSort (sorts.getD m (.opt .bot)) (.seq .exprLoad)
      | _ => false
    | .formatted_value | .interpolation =>
      match args with
      | [.var 1, .var 2, .var 3, .var 4, .var 5, .extra0, .extra1, .extra2, .extra3] =>
        extraOk && isDebugFmt &&
        subSort (sorts.getD 1 (.opt .bot)) .exprLoad &&
        subSort (sorts.getD 3 (.opt .bot)) (.opt .resTokMeta) &&
        subSort (sorts.getD 4 (.opt .bot)) (.opt .resTokMeta)
      | _ => false
    | .joined_str | .template_str =>
      match args with
      | [.var i, .var m, .var j] =>
        decide (i < j) && ords.getD m false &&
        subSort (sorts.getD i (.opt .bot)) .nwTok &&
        subSort (sorts.getD m (.opt .bot)) (.opt (.seq .exprLoad)) &&
        subSort (sorts.getD j (.opt .bot)) .nwTok
      | _ => false
    | .concatenate_strings =>
      match args with
      | [.var m, .extra0, .extra1, .extra2, .extra3] =>
        extraOk && ords.getD m false && subSort (sorts.getD m (.opt .bot)) (.neSeq .matchValExpr)
      | _ => false
    | .concatenate_tstrings =>
      match args with
      | [.var m, .extra0, .extra1, .extra2, .extra3] =>
        extraOk && ords.getD m false && subSort (sorts.getD m (.opt .bot)) (.opt (.seq .exprLoad))
      | _ => false
    | _ => true
  | .lastTok | .kind _ | .field _ _ | .attr _ _ => false

/-! ### Helper lemmas for `evalA` / `evalList` decomposition -/

private theorem err_none_of_invStep {p q : PS} (hi : TokStreamInv p) (hs : InvStep p q)
    (hq : q.tok.err = none) : p.tok.err = none := by
  cases hp : p.tok.err with
  | none => rfl
  | some e =>
    have h1 : q.tok.err.isSome = true := hs.errMono hi (by simp [hp])
    rw [hq] at h1; cases h1

theorem evalList_len {env : Array Ast} {ex : Extra} :
    ∀ (args : List AE) (p : PS), (evalA.evalList env ex args p).1.length = args.length
  | [], _ => rfl
  | a :: as, p => by
    unfold evalA.evalList
    simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure]
    generalize evalA env ex a p = r1
    obtain ⟨v, p1⟩ := r1; dsimp only
    have ih := @evalList_len env ex as p1
    generalize evalA.evalList env ex as p1 = r2 at ih ⊢
    obtain ⟨vs, p2⟩ := r2; dsimp only at ih ⊢
    simp [ih]

theorem evalList_append {env : Array Ast} {ex : Extra} :
    ∀ (as bs : List AE) (p : PS),
      evalA.evalList env ex (as ++ bs) p =
        let r1 := evalA.evalList env ex as p
        let r2 := evalA.evalList env ex bs r1.2
        (r1.1 ++ r2.1, r2.2)
  | [], bs, p => by
    simp only [List.nil_append, evalA.evalList, pure, StateT.pure]
    cases evalA.evalList env ex bs p; rfl
  | a :: as, bs, p => by
    simp only [evalA.evalList, bind, StateT.bind, pure, StateT.pure, id_bind, id_pure, List.cons_append]
    generalize evalA env ex a p = r
    obtain ⟨v, p1⟩ := r; dsimp only
    rw [evalList_append as bs p1]
    generalize evalA.evalList env ex as p1 = r1
    obtain ⟨vs1, p2⟩ := r1; dsimp only
    generalize evalA.evalList env ex bs p2 = r2
    obtain ⟨vs2, p3⟩ := r2; rfl

theorem evalList_extraTail {env : Array Ast} {ex : Extra} {ts : List AE} (ht : isExtraTail ts = true) (p : PS) :
    evalA.evalList env ex ts p = (locArgs ⟨ex.startLine, ex.startCol, ex.endLine, ex.endCol⟩, p) := by
  cases ts with
  | nil => cases ht
  | cons a0 r0 =>
    cases a0 <;> try cases ht
    cases r0 with
    | nil => cases ht
    | cons a1 r1 =>
      cases a1 <;> try cases ht
      cases r1 with
      | nil => cases ht
      | cons a2 r2 =>
        cases a2 <;> try cases ht
        cases r2 with
        | nil => cases ht
        | cons a3 r3 =>
          cases a3 <;> try cases ht
          cases r3 with
          | nil => rfl
          | cons _ _ => cases ht

theorem evalList_drop_extra {env : Array Ast} {ex : Extra} {args : List AE} {n : Nat} {extraOk : Bool}
    {p q : PS} {vs : List Ast}
    (hex : hasExArgs args n extraOk = true)
    (heval : evalA.evalList env ex args p = (vs, q)) :
    extraOk = true ∧ vs.length = n + 4 ∧
    vs.drop n = locArgs ⟨ex.startLine, ex.startCol, ex.endLine, ex.endCol⟩ := by
  simp only [hasExArgs, Bool.and_eq_true, beq_iff_eq] at hex
  obtain ⟨⟨hok, hlen⟩, htail⟩ := hex
  have hvlen : vs.length = n + 4 := by
    have := @evalList_len env ex args p; rw [heval] at this; dsimp only at this; omega
  have hsplit : args = args.take n ++ args.drop n := (List.take_append_drop n args).symm
  rw [hsplit, evalList_append] at heval
  dsimp only at heval
  rw [evalList_extraTail htail] at heval
  dsimp only at heval
  injection heval with hvs _
  have htakelen : (evalA.evalList env ex (args.take n) p).1.length = n := by
    rw [evalList_len, List.length_take]; omega
  refine ⟨hok, hvlen, ?_⟩
  rw [← hvs, List.drop_append, htakelen, List.drop_of_length_le (by omega), Nat.sub_self,
    List.drop_zero, List.nil_append]

private theorem normSeq_of_optSeq {s : PegSort} {v : Ast} (hv : ValSat (.opt (.seq s)) v) :
    ∃ xs, (match v with | .null => (.seq [] : Ast) | x => x) = .seq xs ∧ ∀ y ∈ xs, ValSat s y := by
  rcases hv with rfl | ⟨xs, rfl, hxs⟩
  · exact ⟨[], rfl, (fun _ h => by cases h)⟩
  · exact ⟨xs, rfl, hxs⟩

private theorem evalA_pure_null {env : Array Ast} {ex : Extra} {a : AE} {p q : PS} {v : Ast}
    (hn : isNullAE a = true) (h : evalA env ex a p = (v, q)) : v = .null ∧ q = p := by
  cases a <;> try cases hn
  injection h with h1 h2; exact ⟨h1.symm, h2.symm⟩

private theorem evalA_pure_int0 {env : Array Ast} {ex : Extra} {a : AE} {p q : PS} {v : Ast}
    (hn : isInt0AE a = true) (h : evalA env ex a p = (v, q)) : v = .int 0 ∧ q = p := by
  cases a with
  | int k =>
    cases k with
    | ofNat m =>
      cases m with
      | zero => injection h with h1 h2; exact ⟨h1.symm, h2.symm⟩
      | succ _ => cases hn
    | negSucc _ => cases hn
  | _ => cases hn

private theorem evalA_pure_ctor {env : Array Ast} {ex : Extra} {c : Ctor} {p q : PS} {v : Ast}
    (h : evalA env ex (.ctor c) p = (v, q)) : v = .node c [] none ∧ q = p := by
  injection h with h1 h2; exact ⟨h1.symm, h2.symm⟩

private theorem evalA_pure_singleton {env : Array Ast} {ex : Extra} {a : AE} {p q : PS} {v : Ast}
    (hs : isSingletonConstAE a = true) (h : evalA env ex a p = (v, q)) :
    (v = .const .none ∨ v = .const .true_ ∨ v = .const .false_) ∧ q = p := by
  cases a <;> try cases hs
  · injection h with h1 h2; exact ⟨Or.inl h1.symm, h2.symm⟩
  · injection h with h1 h2; exact ⟨Or.inr (Or.inl h1.symm), h2.symm⟩
  · injection h with h1 h2; exact ⟨Or.inr (Or.inr h1.symm), h2.symm⟩

private theorem evalA_stripCheck_val {env : Array Ast} {ex : Extra} {a : AE} {p q : PS} {v : Ast}
    (heval : evalA env ex a p = (v, q)) :
    (evalA env ex (stripCheck a) p).1 = v := by
  cases a with
  | check e =>
    dsimp only [stripCheck]
    unfold evalA at heval
    simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at heval
    generalize hc : evalA env ex e p = r at heval ⊢
    obtain ⟨v1, q1⟩ := r; dsimp only at heval ⊢
    cases v1 with
    | null =>
      simp only [modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet,
        StateT.bind, StateT.pure, id_bind, id_pure] at heval
      exact (Prod.mk.inj heval).1
    | _ => exact (Prod.mk.inj heval).1
  | checkNull e =>
    dsimp only [stripCheck]
    unfold evalA at heval
    simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at heval
    generalize hc : evalA env ex e p = r at heval ⊢
    obtain ⟨v1, q1⟩ := r; dsimp only at heval ⊢
    cases v1 with
    | null =>
      simp only [get, getThe, MonadStateOf.get, StateT.get,
        modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet,
        StateT.bind, StateT.pure, id_bind, id_pure] at heval
      split at heval <;> exact (Prod.mk.inj heval).1
    | _ => exact (Prod.mk.inj heval).1
  | _ => dsimp only [stripCheck]; rw [heval]

private theorem evalA_stripCheck_call1 {env : Array Ast} {ex : Extra} {a : AE} {h : Helper} {i : Nat}
    {p q : PS} {v : Ast}
    (hs : stripCheck a = .call h [.var i])
    (heval : evalA env ex a p = (v, q)) :
    (callHelper h [env.getD i .null] p).1 = v := by
  have hv := evalA_stripCheck_val heval
  rw [hs] at hv
  unfold evalA evalA.evalList at hv
  simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at hv
  exact hv

private theorem evalA_stripCheck_call2 {env : Array Ast} {ex : Extra} {a : AE} {h : Helper} {i j : Nat}
    {p q : PS} {v : Ast}
    (hs : stripCheck a = .call h [.var i, .var j])
    (heval : evalA env ex a p = (v, q)) :
    (callHelper h [env.getD i .null, env.getD j .null] p).1 = v := by
  have hv := evalA_stripCheck_val heval
  rw [hs] at hv
  unfold evalA evalA.evalList at hv
  simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at hv
  exact hv

private theorem evalA_stripCheck_map_getPatternKeys {env : Array Ast} {ex : Extra} {a inner : AE} {i : Nat}
    {p q : PS} {v : Ast}
    (hs1 : stripCheck a = .call .map_names_to_ids [inner])
    (hs2 : stripCheck inner = .call .get_pattern_keys [.var i])
    (heval : evalA env ex a p = (v, q)) :
    v = .seq (((seqOf (env.getD i .null)).map (recField · 0)).map (fieldOf · "id")) := by
  have hv := evalA_stripCheck_val heval
  rw [hs1] at hv
  unfold evalA evalA.evalList at hv
  simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at hv
  generalize hr1 : evalA env ex inner p = r1 at hv
  obtain ⟨vi, pi⟩ := r1; dsimp only at hv
  have hvi := evalA_stripCheck_call1 hs2 hr1
  simp only [callHelper, seqOf, List.getD, pure, StateT.pure] at hvi hv
  rw [← hv, ← hvi]; rfl

private theorem pm_ite_apply {α : Type} (c : Prop) [Decidable c] (f g : PM α) (p : PS) :
    (if c then f else g) p = if c then f p else g p := by
  split <;> rfl

private theorem stateT_ite_apply {α : Type} (c : Prop) [Decidable c] (f g : StateT PS Id α) (p : PS) :
    (if c then f else g) p = if c then f p else g p := by
  split <;> rfl

private theorem resizedLoop_none_sets_err {isRaw tstr : Bool} {b : Ast} :
    ∀ (xs acc : List Ast) {p q : PS},
      resizedLoop isRaw tstr b xs acc p = (none, q) → q.tok.err.isSome = true
  | [], _, _, _, h => by
    unfold resizedLoop at h; simp only [pure, StateT.pure] at h; cases h
  | item :: rest, acc, p, q, h => by
    unfold resizedLoop at h
    simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at h
    cases item with
    | node c fs l =>
      cases c with
      | JoinedStr =>
        cases fs with
        | nil => exact resizedLoop_none_sets_err rest _ h
        | cons vs _ =>
          dsimp only at h
          cases hseq : seqOf vs with
          | cons f1 r1 =>
            rw [hseq] at h
            cases r1 with
            | cons f2 r2 =>
              cases r2 with
              | nil => exact resizedLoop_none_sets_err rest _ h
              | cons _ _ =>
                simp only [setErr, modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet,
                  StateT.bind, StateT.pure, id_bind, id_pure] at h
                injection h with _ hq; subst hq; rfl
            | nil =>
              simp only [setErr, modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet,
                StateT.bind, StateT.pure, id_bind, id_pure] at h
              injection h with _ hq; subst hq; rfl
          | nil =>
            rw [hseq] at h
            simp only [setErr, modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet,
              StateT.bind, StateT.pure, id_bind, id_pure] at h
            injection h with _ hq; subst hq; rfl
      | Constant =>
        simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at h
        generalize hdp : decodeFstringPart isRaw (.node .Constant fs l) b p = res at h
        obtain ⟨it, p1⟩ := res; dsimp only at h
        cases it with
        | null =>
          injection h with _ hq; subst hq
          by_cases he : p1.tok.err = none
          · obtain ⟨_, heq⟩ := decodeFstringPart_spec hdp he; cases heq
          · cases hpe : p1.tok.err with
            | none => exact absurd hpe he
            | some _ => rfl
        | _ =>
          dsimp only at h
          rw [pm_ite_apply] at h
          split at h <;> exact resizedLoop_none_sets_err rest _ h
      | _ => exact resizedLoop_none_sets_err rest _ h
    | _ => exact resizedLoop_none_sets_err rest _ h

/-- Per-element decomposition of `evalA.evalList` with `TokGrows`, `TokStreamInv`, `GoodTokens`, `err = none`. -/
private theorem evalList_elem {env : Array Ast} {ex : Extra} :
    ∀ (args : List AE) {p q : PS} {vs : List Ast},
      (heval : evalA.evalList env ex args p = (vs, q)) →
      TokStreamInv p → GoodTokens q → q.tok.err = none →
      vs.length = args.length ∧
      ∀ (k : Nat) (hk : k < args.length),
        ∃ pk qk, evalA env ex args[k] pk = (vs[k]'(by have := @evalList_len env ex args p; rw [heval] at this; dsimp only at this; omega), qk) ∧
          TokGrows p pk ∧ TokGrows qk q ∧ TokStreamInv pk ∧ GoodTokens qk ∧ qk.tok.err = none := by
  intro args
  induction args with
  | nil =>
    intro p q vs h _ _ _
    injection h with hv _; subst hv
    exact ⟨rfl, (fun _ hk => by cases hk)⟩
  | cons a rest ih =>
    intro p q vs h hinv hgood hnoerr
    unfold evalA.evalList at h
    simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at h
    generalize ha : evalA env ex a p = r1 at h
    obtain ⟨v0, p1⟩ := r1; dsimp only at h
    generalize hr : evalA.evalList env ex rest p1 = r2 at h
    obtain ⟨vs', q'⟩ := r2; dsimp only at h
    injection h with hvs hq; subst hvs hq
    have hs1 := frame_evalA env ex a p; rw [ha] at hs1
    have hs2 := frame_evalList env ex rest p1; rw [hr] at hs2
    have hi1 := invFrame_evalA env ex a p; rw [ha] at hi1
    have hi2 := invFrame_evalList env ex rest p1; rw [hr] at hi2
    have hinv1 : TokStreamInv p1 := hi1.inv hinv
    have hnoerr1 : p1.tok.err = none := err_none_of_invStep hinv1 hi2 hnoerr
    have hgood1 : GoodTokens p1 := hgood.of_tokGrows hs2.grows.toks
    obtain ⟨hlen, helems⟩ := ih hr hinv1 hgood hnoerr
    refine ⟨by simp [hlen], fun k hk => ?_⟩
    cases k with
    | zero =>
      exact ⟨p, p1, ha, TokGrows.refl p, hs2.grows.toks, hinv, hgood1, hnoerr1⟩
    | succ k' =>
      obtain ⟨pk, qk, hev, hg1, hg2, hik, hgk, hnk⟩ := helems k' (by simp at hk; omega)
      exact ⟨pk, qk, hev, hs1.grows.toks.trans hg1, hg2, hik, hgk, hnk⟩

private theorem evalList_getD_elem {env : Array Ast} {ex : Extra} {args : List AE}
    {p q : PS} {vs : List Ast}
    (heval : evalA.evalList env ex args p = (vs, q))
    (hinv : TokStreamInv p) (hgood : GoodTokens q) (hnoerr : q.tok.err = none)
    (k : Nat) (hk : k < args.length) :
    ∃ pk qk, evalA env ex (args.getD k .null) pk = (vs.getD k .null, qk) ∧
      TokGrows p pk ∧ TokGrows qk q ∧ TokStreamInv pk ∧ GoodTokens qk ∧ qk.tok.err = none := by
  obtain ⟨hlen, helems⟩ := evalList_elem args heval hinv hgood hnoerr
  obtain ⟨pk, qk, hev, h1, h2, h3, h4, h5⟩ := helems k hk
  refine ⟨pk, qk, ?_, h1, h2, h3, h4, h5⟩
  have hvk : k < vs.length := by omega
  simpa [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hk, List.getElem?_eq_getElem hvk] using hev

private theorem inferList_len (sorts : List PegSort) (ords : List Bool) (exOk dbg : Bool) :
    ∀ (args : List AE), (inferList sorts ords exOk dbg args).length = args.length
  | [] => rfl
  | _ :: rest => by simp [inferList, inferList_len sorts ords exOk dbg rest]

private theorem inferList_getD (sorts : List PegSort) (ords : List Bool) (exOk dbg : Bool)
    (args : List AE) {k : Nat} (hk : k < args.length) :
    (inferList sorts ords exOk dbg args).getD k .any =
      inferAE sorts ords exOk dbg (args.getD k .null) := by
  induction args generalizing k with
  | nil => cases hk
  | cons a rest ih =>
    cases k with
    | zero => rfl
    | succ k' => exact ih (by simp at hk; omega)

private theorem mkAst_of_drop_locArgs {c : Ctor} {vs : List Ast} {l : Loc}
    (hd : vs.drop c.fields.length = locArgs l) :
    mkAst c vs = .node c (normFields c.fields vs) (some l) := by
  unfold mkAst; dsimp only; rw [hd]; rfl

private theorem list_drop_eq_cons_tail {α : Type} {xs tl : List α} {n : Nat}
    (hlen : xs.length = n + tl.length) (hd : xs.drop n = tl) :
    xs = xs.take n ++ tl := by
  rw [← hd, List.take_append_drop]

private theorem list_of_len1 {α : Type} [Inhabited α] {xs : List α} (h : xs.length = 1) (d : α) :
    xs = [xs.getD 0 d] := by
  cases xs with
  | nil => cases h
  | cons x0 r => cases r with | nil => rfl | cons _ _ => cases h

private theorem list_of_len2 {α : Type} [Inhabited α] {xs : List α} (h : xs.length = 2) (d : α) :
    xs = [xs.getD 0 d, xs.getD 1 d] := by
  cases xs with
  | nil => cases h
  | cons x0 r1 => cases r1 with
    | nil => cases h
    | cons x1 r2 => cases r2 with | nil => rfl | cons _ _ => cases h

private theorem list_of_len3 {α : Type} [Inhabited α] {xs : List α} (h : xs.length = 3) (d : α) :
    xs = [xs.getD 0 d, xs.getD 1 d, xs.getD 2 d] := by
  cases xs with
  | nil => cases h
  | cons x0 r1 => cases r1 with
    | nil => cases h
    | cons x1 r2 => cases r2 with
      | nil => cases h
      | cons x2 r3 => cases r3 with | nil => rfl | cons _ _ => cases h

private theorem list_of_len4 {α : Type} [Inhabited α] {xs : List α} (h : xs.length = 4) (d : α) :
    xs = [xs.getD 0 d, xs.getD 1 d, xs.getD 2 d, xs.getD 3 d] := by
  cases xs with
  | nil => cases h
  | cons x0 r1 => cases r1 with
    | nil => cases h
    | cons x1 r2 => cases r2 with
      | nil => cases h
      | cons x2 r3 => cases r3 with
        | nil => cases h
        | cons x3 r4 => cases r4 with | nil => rfl | cons _ _ => cases h

private theorem list_of_len5 {α : Type} [Inhabited α] {xs : List α} (h : xs.length = 5) (d : α) :
    xs = [xs.getD 0 d, xs.getD 1 d, xs.getD 2 d, xs.getD 3 d, xs.getD 4 d] := by
  cases xs with
  | nil => cases h
  | cons x0 r1 => cases r1 with
    | nil => cases h
    | cons x1 r2 => cases r2 with
      | nil => cases h
      | cons x2 r3 => cases r3 with
        | nil => cases h
        | cons x3 r4 => cases r4 with
          | nil => cases h
          | cons x4 r5 => cases r5 with | nil => rfl | cons _ _ => cases h

private theorem list_of_len6 {α : Type} [Inhabited α] {xs : List α} (h : xs.length = 6) (d : α) :
    xs = [xs.getD 0 d, xs.getD 1 d, xs.getD 2 d, xs.getD 3 d, xs.getD 4 d, xs.getD 5 d] := by
  cases xs with
  | nil => cases h
  | cons x0 r1 => cases r1 with
    | nil => cases h
    | cons x1 r2 => cases r2 with
      | nil => cases h
      | cons x2 r3 => cases r3 with
        | nil => cases h
        | cons x3 r4 => cases r4 with
          | nil => cases h
          | cons x4 r5 => cases r5 with
            | nil => cases h
            | cons x5 r6 => cases r6 with | nil => rfl | cons _ _ => cases h

private theorem list_of_len7 {α : Type} [Inhabited α] {xs : List α} (h : xs.length = 7) (d : α) :
    xs = [xs.getD 0 d, xs.getD 1 d, xs.getD 2 d, xs.getD 3 d, xs.getD 4 d, xs.getD 5 d, xs.getD 6 d] := by
  cases xs with
  | nil => cases h
  | cons x0 r1 => cases r1 with
    | nil => cases h
    | cons x1 r2 => cases r2 with
      | nil => cases h
      | cons x2 r3 => cases r3 with
        | nil => cases h
        | cons x3 r4 => cases r4 with
          | nil => cases h
          | cons x4 r5 => cases r5 with
            | nil => cases h
            | cons x5 r6 => cases r6 with
              | nil => cases h
              | cons x6 r7 => cases r7 with | nil => rfl | cons _ _ => cases h

private theorem list_getD_take {α : Type} {xs : List α} {n k : Nat} {d : α} (hk : k < n) :
    (xs.take n).getD k d = xs.getD k d := by
  simp only [List.getD_eq_getElem?_getD, List.getElem?_take, hk, ↓reduceIte]

private theorem mk_loc_unpack {env : Array Ast} {ex : Extra} {c : Ctor} {args : List AE}
    {extraOk : Bool} {p q : PS} {vs : List Ast}
    (hex : hasExArgs args c.fields.length extraOk = true)
    (heval : evalA.evalList env ex args p = (vs, q)) :
    extraOk = true ∧ args.length = c.fields.length + 4 ∧ vs.length = c.fields.length + 4 ∧
    mkAst c vs = .node c (normFields c.fields (vs.take c.fields.length ++ locArgs ⟨ex.startLine, ex.startCol, ex.endLine, ex.endCol⟩))
      (some ⟨ex.startLine, ex.startCol, ex.endLine, ex.endCol⟩) := by
  obtain ⟨hok, hvlen, hdrop⟩ := evalList_drop_extra hex heval
  have hal : args.length = c.fields.length + 4 := by
    simp only [hasExArgs, Bool.and_eq_true, beq_iff_eq] at hex; exact hex.1.2
  have hmk := mkAst_of_drop_locArgs hdrop
  have hvs_eq : vs = vs.take c.fields.length ++ locArgs ⟨ex.startLine, ex.startCol, ex.endLine, ex.endCol⟩ :=
    list_drop_eq_cons_tail (by simp [locArgs, hvlen]) hdrop
  refine ⟨hok, hal, hvlen, ?_⟩
  rw [hmk]; conv => lhs; rw [hvs_eq]

private theorem normSeq_valid {s : PegSort} {v : Ast} (hv : ValSat (.opt (.seq s)) v) :
    ∃ xs, (match v with | .null => (.seq [] : Ast) | x => x) = .seq xs ∧ ∀ y ∈ xs, ValSat s y :=
  normSeq_of_optSeq hv

private theorem normFields_nil (vs : List Ast) : normFields [] vs = [] := rfl

private theorem normFields_cons_one (name : String) (b : FieldBase)
    (fs : List (String × FieldBase × FieldQuant)) (a : Ast) (vs : List Ast) :
    normFields ((name, b, .one) :: fs) (a :: vs) = a :: normFields fs vs := by
  cases a <;> rfl

private theorem normFields_cons_opt (name : String) (b : FieldBase)
    (fs : List (String × FieldBase × FieldQuant)) (a : Ast) (vs : List Ast) :
    normFields ((name, b, .opt) :: fs) (a :: vs) = a :: normFields fs vs := by
  cases a <;> rfl

private theorem normFields_cons_seq (name : String) (b : FieldBase)
    (fs : List (String × FieldBase × FieldQuant)) (a : Ast) (vs : List Ast) :
    normFields ((name, b, .seq) :: fs) (a :: vs) =
      (match a with | .null => (.seq [] : Ast) | x => x) :: normFields fs vs := by
  cases a <;> rfl

private theorem normFields_cons_optSeq (name : String) (b : FieldBase)
    (fs : List (String × FieldBase × FieldQuant)) (a : Ast) (vs : List Ast) :
    normFields ((name, b, .optSeq) :: fs) (a :: vs) =
      (match a with | .null => (.seq [] : Ast) | x => x) :: normFields fs vs := by
  cases a <;> rfl

private theorem opt_to_imp {s : PegSort} {v : Ast} (hv : ValSat (.opt s) v) :
    v ≠ .null → ValSat s v := by
  intro hnn; rcases hv with rfl | h'; exact absurd rfl hnn; exact h'

/-- Soundness of `inferMk` assuming the evaluated argument list `vs` satisfies `inferList`. -/
private theorem inferMk_sound {p q : PS} {lo hi : Nat} {env : Array Ast} {ex : Extra}
    {sorts : List PegSort} {ords : List Bool} {extraOk isDebugFmt : Bool}
    {c : Ctor} {args : List AE} {vs : List Ast}
    (heval : evalA.evalList env ex args p = (vs, q))
    (hinv : TokStreamInv p) (hgood : GoodTokens q) (hnoerr : q.tok.err = none)
    (henv : EnvSpans p lo hi env sorts ords)
    (hex : ExtraOk p lo hi ex extraOk)
    (hargs : ∀ (k : Nat), k < args.length →
      ValSat (inferAE sorts ords extraOk isDebugFmt (args.getD k .null)) (vs.getD k .null)) :
    ValSat (inferMk sorts ords extraOk isDebugFmt c args (inferList sorts ords extraOk isDebugFmt args))
      (mkAst c vs) ∧
    (aeSpanSafe sorts ords extraOk isDebugFmt (.mk c args) = true → LocSpanInv q lo hi (mkAst c vs)) := by
  have hg_pq : TokGrows p q := (frame_evalList env ex args p).grows.toks |> fun h => by rwa [heval] at h
  have hspan_other : c ≠ .Name → c ≠ .Constant → c ≠ .JoinedStr → c ≠ .TemplateStr → c ≠ .PResultTokenWithMetadata →
      LocSpanInv q lo hi (mkAst c vs) := fun h1 h2 h3 h4 h5 =>
    LocSpanInv.of_node_other h1 h2 h3 h4 h5
  have argSat : ∀ k (hk : k < args.length) {t : PegSort},
      subSort ((inferList sorts ords extraOk isDebugFmt args).getD k .any) t = true →
      ValSat t (vs.getD k .null) := by
    intro k hk t hsub
    rw [inferList_getD sorts ords extraOk isDebugFmt args hk] at hsub
    exact subSort_sound hsub (hargs k hk)
  have argEval : ∀ k (hk : k < args.length),
      ∃ pk qk, evalA env ex (args.getD k .null) pk = (vs.getD k .null, qk) ∧
        TokGrows p pk ∧ TokGrows qk q ∧ TokStreamInv pk ∧ GoodTokens qk ∧ qk.tok.err = none :=
    fun k hk => evalList_getD_elem heval hinv hgood hnoerr k hk
  let mkUnpack (h : hasExArgs args c.fields.length extraOk = true) :=
    mk_loc_unpack (c := c) h heval
  cases c with
  | Pass | Break | Continue =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond
      obtain ⟨hok, _, _, hmk⟩ := mkUnpack hcond
      rw [hmk]; dsimp only [Ctor.fields]; simp only [List.take_zero, List.nil_append, normFields_nil]
      exact .trivialStmt (by simp) (hex hok).1
    · trivial
  | Expr | Return | Delete | Global | Nonlocal =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond
      simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1
      have htake := list_of_len1 (xs := vs.take 1) (by rw [List.length_take]; dsimp only [Ctor.fields] at hvl; omega) .null
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      rw [hmk, htake, list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      first
        | exact .exprStmt (hex hok).1 (argSat 0 (by omega) hcond.2)
        | exact .retStmt (hex hok).1 (opt_to_imp (argSat 0 (by omega) hcond.2))
        | (obtain ⟨xs, hseq, hne, hxs⟩ := argSat 0 (by omega) hcond.2
           rw [hseq]; exact .delStmt (hex hok).1 hne hxs)
        | (obtain ⟨xs, hseq, hne, _⟩ := argSat 0 (by omega) hcond.2
           rw [hseq]; exact .globalNonlocalStmt (by simp) (hex hok).1 hne)
    · trivial
  | Assign =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len3 (xs := vs.take 3) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      obtain ⟨ts, hts_eq, hne, hts⟩ := argSat 0 (by omega) hcond.1.2
      rw [hts_eq]; exact .assignStmt (hex hok).1 hne hts (argSat 1 (by omega) hcond.2)
    · trivial
  | AugAssign =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len3 (xs := vs.take 3) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      exact .augAssignStmt (hex hok).1 (argSat 0 (by omega) hcond.1.2) (argSat 2 (by omega) hcond.2)
    · trivial
  | AnnAssign =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true, Bool.or_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len4 (xs := vs.take 4) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega),
        list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      have hsimp : vs.getD 3 .null = .int 0 ∨ ValidName .Store (vs.getD 0 .null) := by
        rcases hcond.1.1.1.2 with hi0 | hns
        · obtain ⟨pk, qk, hev, _⟩ := argEval 3 (by omega)
          exact Or.inl (evalA_pure_int0 hi0 hev).1
        · exact Or.inr (argSat 0 (by omega) hns)
      exact .annAssignStmt (hex hok).1 hsimp (argSat 0 (by omega) hcond.1.1.2)
        (argSat 1 (by omega) hcond.1.2) (opt_to_imp (argSat 2 (by omega) hcond.2))
    · trivial
  | TypeAlias =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len3 (xs := vs.take 3) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      obtain ⟨tps, htps_eq, htps⟩ := normSeq_valid (argSat 1 (by omega) hcond.1.2)
      rw [htps_eq]
      exact .typeAliasStmt (hex hok).1 (argSat 0 (by omega) hcond.1.1.2) htps (argSat 2 (by omega) hcond.2)
    · trivial
  | For | AsyncFor =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len5 (xs := vs.take 5) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega),
        list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      obtain ⟨bd, hbd_eq, hne, hbd⟩ := argSat 2 (by omega) hcond.1.2
      obtain ⟨oe, hoe_eq, hoe⟩ := normSeq_valid (argSat 3 (by omega) hcond.2)
      rw [hbd_eq, hoe_eq]
      exact .forStmt (by simp) (hex hok).1 (argSat 0 (by omega) hcond.1.1.1.2)
        (argSat 1 (by omega) hcond.1.1.2) hne hbd hoe
    · trivial
  | While | If =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len3 (xs := vs.take 3) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      obtain ⟨bd, hbd_eq, hne, hbd⟩ := argSat 1 (by omega) hcond.1.2
      obtain ⟨oe, hoe_eq, hoe⟩ := normSeq_valid (argSat 2 (by omega) hcond.2)
      rw [hbd_eq, hoe_eq]
      exact .whileIfStmt (by simp) (hex hok).1 (argSat 0 (by omega) hcond.1.1.2) hne hbd hoe
    · trivial
  | With | AsyncWith =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len3 (xs := vs.take 3) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      obtain ⟨its, hits_eq, hne_i, hits⟩ := argSat 0 (by omega) hcond.1.2
      obtain ⟨bd, hbd_eq, hne_b, hbd⟩ := argSat 1 (by omega) hcond.2
      rw [hits_eq, hbd_eq]
      exact .withStmt (by simp) (hex hok).1 hne_i hits hne_b hbd
    · trivial
  | Match =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len2 (xs := vs.take 2) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      obtain ⟨cs, hcs_eq, hne, hcs⟩ := argSat 1 (by omega) hcond.2
      rw [hcs_eq]
      exact .matchStmt (hex hok).1 (argSat 0 (by omega) hcond.1.2) hne hcs
    · trivial
  | Raise =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true, Bool.or_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len2 (xs := vs.take 2) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      rcases hcond.2 with ⟨hn0, hn1⟩ | ⟨he0, hc1⟩
      · obtain ⟨_, _, hev0, _⟩ := argEval 0 (by omega)
        obtain ⟨_, _, hev1, _⟩ := argEval 1 (by omega)
        rw [(evalA_pure_null hn0 hev0).1, (evalA_pure_null hn1 hev1).1]
        exact .raiseStmt (hex hok).1 (fun _ => rfl) (fun h => absurd rfl h) (fun h => absurd rfl h)
      · have hv0 := argSat 0 (by omega) he0
        exact .raiseStmt (hex hok).1 (fun h => absurd h hv0.nonNull)
          (fun _ => hv0) (opt_to_imp (argSat 1 (by omega) hc1))
    · trivial
  | Try | TryStar =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true, Bool.or_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len4 (xs := vs.take 4) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega),
        list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      obtain ⟨bd, hbd_eq, hne_b, hbd⟩ := argSat 0 (by omega) hcond.1.2
      rw [hbd_eq]
      rcases hcond.2 with ⟨⟨hh, ho⟩, hf⟩ | ⟨⟨hn1, hn2⟩, hf⟩
      · obtain ⟨hs, hhs_eq, hne_h, hhs⟩ := argSat 1 (by omega) hh
        obtain ⟨oe, hoe_eq, hoe⟩ := normSeq_valid (argSat 2 (by omega) ho)
        obtain ⟨fb, hfb_eq, hfb⟩ := normSeq_valid (argSat 3 (by omega) hf)
        rw [hhs_eq, hoe_eq, hfb_eq]
        exact .tryStmt (by simp) (hex hok).1 hne_b hbd hhs hoe hfb (Or.inl hne_h)
      · obtain ⟨_, _, hev1, _⟩ := argEval 1 (by omega)
        obtain ⟨_, _, hev2, _⟩ := argEval 2 (by omega)
        obtain ⟨fb, hfb_eq, hne_f, hfb⟩ := argSat 3 (by omega) hf
        rw [(evalA_pure_null hn1 hev1).1, (evalA_pure_null hn2 hev2).1, hfb_eq]
        exact .tryStmt (by simp) (hex hok).1 hne_b hbd ((fun _ h => by cases h))
          ((fun _ h => by cases h)) hfb (Or.inr ⟨hne_f, rfl⟩)
    · trivial
  | Assert =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len2 (xs := vs.take 2) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      exact .assertStmt (hex hok).1 (argSat 0 (by omega) hcond.1.2)
        (opt_to_imp (argSat 1 (by omega) hcond.2))
    · trivial
  | Import =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len2 (xs := vs.take 2) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      obtain ⟨ns, hns_eq, hne, hns⟩ := argSat 0 (by omega) hcond.2
      rw [hns_eq]
      exact .importStmt (hex hok).1 hne hns
    · trivial
  | ImportFrom =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len4 (xs := vs.take 4) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega),
        list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      obtain ⟨ns, hns_eq, hne, hns⟩ := argSat 1 (by omega) hcond.2
      have hlvl : ∃ d, vs.getD 2 .null = .int (countDots d) := by
        have hl := hcond.1.2
        obtain ⟨pk, qk, hev2, _⟩ := argEval 2 (by omega)
        cases ha2 : args.getD 2 .null with
        | call h2 as2 =>
          cases h2 <;> try (rw [ha2] at hl; cases hl)
          cases as2 with
          | cons a20 r2 =>
            cases r2 with
            | nil =>
              rw [ha2] at hev2
              unfold evalA evalA.evalList at hev2
              simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at hev2
              generalize evalA env ex a20 pk = r0 at hev2
              obtain ⟨v0, p0⟩ := r0; dsimp only [callHelper, List.getD] at hev2
              injection hev2 with hvv _; exact ⟨v0, hvv.symm⟩
            | cons _ _ => rw [ha2] at hl; cases hl
          | nil => rw [ha2] at hl; cases hl
        | _ => rw [ha2] at hl; cases hl
      obtain ⟨d, hd_eq⟩ := hlvl
      rw [hns_eq, hd_eq]
      exact .importFromStmt (hex hok).1 (countDots_nonneg d) hne hns
    · trivial
  | FunctionDef | AsyncFunctionDef =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1.1.1.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len7 (xs := vs.take 7) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega),
        list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega),
        list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      obtain ⟨bd, hbd_eq, hne, hbd⟩ := argSat 2 (by omega) hcond.1.1.1.2
      obtain ⟨decs, hdecs_eq, hdecs⟩ := normSeq_valid (argSat 3 (by omega) hcond.1.1.2)
      obtain ⟨tps, htps_eq, htps⟩ := normSeq_valid (argSat 6 (by omega) hcond.2)
      rw [hbd_eq, hdecs_eq, htps_eq]
      exact ⟨.funcDef (by simp) (hex hok).1 (argSat 0 (by omega) hcond.1.1.1.1.1.2)
        (argSat 1 (by omega) hcond.1.1.1.1.2) hne hbd hdecs
        (opt_to_imp (argSat 4 (by omega) hcond.1.2)) htps,
        _, _, _, _, _, _, _, _, _, by simp, rfl⟩
    · trivial
  | ClassDef =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1.1.1.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len6 (xs := vs.take 6) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega),
        list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega),
        list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      obtain ⟨bas, hbas_eq, hbas⟩ := normSeq_valid (argSat 1 (by omega) hcond.1.1.1.1.2)
      obtain ⟨kws, hkws_eq, hkws⟩ := normSeq_valid (argSat 2 (by omega) hcond.1.1.1.2)
      obtain ⟨bd, hbd_eq, hne, hbd⟩ := argSat 3 (by omega) hcond.1.1.2
      obtain ⟨decs, hdecs_eq, hdecs⟩ := normSeq_valid (argSat 4 (by omega) hcond.1.2)
      obtain ⟨tps, htps_eq, htps⟩ := normSeq_valid (argSat 5 (by omega) hcond.2)
      rw [hbas_eq, hkws_eq, hbd_eq, hdecs_eq, htps_eq]; dsimp only
      exact ⟨.classDef (hex hok).1 (argSat 0 (by omega) hcond.1.1.1.1.1.2)
        hbas hkws hne hbd hdecs htps, _, _, _, _, _, _, _, rfl⟩
    · trivial
  | arg_ =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len3 (xs := vs.take 3) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      exact .argNode (hex hok).1 (opt_to_imp (argSat 1 (by omega) hcond.2))
    · trivial
  | keyword_ =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len2 (xs := vs.take 2) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      exact .keywordNode (argSat 1 (by omega) hcond.2)
    · trivial
  | alias_ | ParamSpec | TypeVarTuple =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len2 (xs := vs.take 2) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      first
        | exact .aliasNode (argSat 0 (by omega) hcond.1.2) (argSat 1 (by omega) hcond.2)
        | exact .paramSpecTupleNode (by first | exact Or.inl rfl | exact Or.inr rfl) (hex hok).1 (argSat 0 (by omega) hcond.1.2)
            (opt_to_imp (argSat 1 (by omega) hcond.2))
    · trivial
  | ExceptHandler | TypeVar =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len3 (xs := vs.take 3) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      first
        | (obtain ⟨bd, hbd_eq, hne, hbd⟩ := argSat 2 (by omega) hcond.2
           rw [hbd_eq]; dsimp only
           exact .handlerNode (hex hok).1 (opt_to_imp (argSat 0 (by omega) hcond.1.1.2))
             (argSat 1 (by omega) hcond.1.2) hne hbd)
        | exact .typeVarNode (hex hok).1 (argSat 0 (by omega) hcond.1.1.2)
            (opt_to_imp (argSat 1 (by omega) hcond.1.2)) (opt_to_imp (argSat 2 (by omega) hcond.2))
    · trivial
  | comprehension_ | withitem_ | match_case_ =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true, beq_iff_eq] at hcond
      have hvlen : vs.length = args.length := by have := evalList_len (env := env) (ex := ex) args p; rw [heval] at this; exact this
      first
        | (have hvl : vs.length = 4 := by omega
           have hvs := list_of_len4 hvl .null
           rw [hvs]; unfold mkAst; dsimp only [Ctor.fields]; simp only [fld, List.drop, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
           obtain ⟨ifs, hifs_eq, hifs⟩ := normSeq_valid (argSat 2 (by omega) hcond.2)
           rw [hifs_eq]
           exact .compNode (argSat 0 (by omega) hcond.1.1.2) (argSat 1 (by omega) hcond.1.2) hifs)
        | (have hvl : vs.length = 2 := by omega
           have hvs := list_of_len2 hvl .null
           rw [hvs]; unfold mkAst; dsimp only [Ctor.fields]; simp only [fld, List.drop, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
           exact .withItemNode (argSat 0 (by omega) hcond.1.2) (opt_to_imp (argSat 1 (by omega) hcond.2)))
        | (have hvl : vs.length = 3 := by omega
           have hvs := list_of_len3 hvl .null
           rw [hvs]; unfold mkAst; dsimp only [Ctor.fields]; simp only [fld, List.drop, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
           obtain ⟨bd, hbd_eq, hne, hbd⟩ := argSat 2 (by omega) hcond.2
           rw [hbd_eq]
           exact .caseNode (argSat 0 (by omega) hcond.1.1.2)
             (opt_to_imp (argSat 1 (by omega) hcond.1.2)) hne hbd)
    · trivial
  | BoolOp =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len2 (xs := vs.take 2) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      have h2 := hcond.2
      cases hsc : stripCheck (args.getD 1 .null) with
      | call h1 as1 =>
        cases h1 <;> try (rw [hsc] at h2; cases h2)
        cases as1 with
        | cons a0 r1 =>
          cases a0 <;> try (rw [hsc] at h2; cases h2)
          cases r1 with
          | cons a1 r2 =>
            cases a1 <;> try (rw [hsc] at h2; cases h2)
            cases r2 with
            | nil =>
              rename_i i j
              rw [hsc] at h2; simp only [Bool.and_eq_true] at h2
              obtain ⟨pk, qk, hev1, _⟩ := argEval 1 (by omega)
              have hc := evalA_stripCheck_call2 hsc hev1
              simp only [callHelper, List.getD, pure, StateT.pure] at hc
              simp only [← List.getD_eq_getElem?_getD] at hc
              have hv_i := subSort_sound h2.1 (henv.var_valSat i)
              obtain ⟨ys, hys_eq, hne_y, hys⟩ := subSort_sound h2.2 (henv.var_valSat j)
              rw [← hc, hys_eq]; dsimp only [seqOf]
              exact .boolOp (hex hok).1 (by cases ys with | nil => exact absurd rfl hne_y | cons _ _ => simp)
                (fun y hy => by rcases List.mem_cons.mp hy with rfl | hy'; exact hv_i; exact hys y hy')
            | cons _ _ => rw [hsc] at h2; cases h2
          | nil => rw [hsc] at h2; cases h2
        | nil => rw [hsc] at h2; cases h2
      | _ => rw [hsc] at h2; cases h2
    · trivial
  | BinOp =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len3 (xs := vs.take 3) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      have h0 := argSat 0 (by omega) hcond.1.2
      have h2 := argSat 2 (by omega) hcond.2
      obtain ⟨_, _, hev1, _⟩ := argEval 1 (by omega)
      rcases hcond.1.1.2 with ha1 | ha1
      · rw [ha1] at hev1; rw [(evalA_pure_ctor hev1).1]
        exact ⟨.binOp (hex hok).1 (validSignedReal_expr h0) (validImagNum_expr h2),
          Or.inr (Or.inl ⟨_, .Add, _, _, rfl, Or.inl rfl, h0, h2⟩)⟩
      · rw [ha1] at hev1; rw [(evalA_pure_ctor hev1).1]
        exact ⟨.binOp (hex hok).1 (validSignedReal_expr h0) (validImagNum_expr h2),
          Or.inr (Or.inl ⟨_, .Sub, _, _, rfl, Or.inr rfl, h0, h2⟩)⟩
    · split
      · rename_i hcond; simp only [Bool.and_eq_true] at hcond
        obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1
        dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
        have htake := list_of_len3 (xs := vs.take 3) (by rw [List.length_take]; omega) .null
        rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
        simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
        exact .binOp (hex hok).1 (argSat 0 (by omega) hcond.1.2) (argSat 2 (by omega) hcond.2)
      · trivial
  | UnaryOp =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len2 (xs := vs.take 2) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      obtain ⟨_, _, hev0, _⟩ := argEval 0 (by omega)
      have hop : ∃ op, vs.getD 0 .null = .node op [] none ∧ (op = .UAdd ∨ op = .USub) := by
        rcases hcond.2 with ha0 | ha0
        · rw [ha0] at hev0; exact ⟨.UAdd, (evalA_pure_ctor hev0).1, Or.inl rfl⟩
        · rw [ha0] at hev0; exact ⟨.USub, (evalA_pure_ctor hev0).1, Or.inr rfl⟩
      obtain ⟨op, hop_eq, hop_c⟩ := hop
      split
      · rename_i hr; rw [hop_eq]; exact Or.inr ⟨op, _, _, rfl, (hex hok).1, hop_c, argSat 1 (by omega) hr⟩
      · split
        · rename_i hn; rw [hop_eq]; exact Or.inr ⟨op, _, _, rfl, (hex hok).1, hop_c, argSat 1 (by omega) hn⟩
        · split
          · rename_i he; exact .unaryOp (hex hok).1 (argSat 1 (by omega) he)
          · trivial
    · split
      · rename_i hcond; simp only [Bool.and_eq_true] at hcond
        obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1
        dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
        have htake := list_of_len2 (xs := vs.take 2) (by rw [List.length_take]; omega) .null
        rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega)]
        simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
        exact .unaryOp (hex hok).1 (argSat 1 (by omega) hcond.2)
      · trivial
  | Lambda | ListComp | SetComp | GeneratorExp | NamedExpr =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len2 (xs := vs.take 2) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      first
        | exact .lambdaExpr (hex hok).1 (argSat 0 (by omega) hcond.1.2) (argSat 1 (by omega) hcond.2)
        | (obtain ⟨gs, hgs_eq, hne, hgs⟩ := argSat 1 (by omega) hcond.2
           rw [hgs_eq]
           exact .compExpr (by simp) (hex hok).1 (argSat 0 (by omega) hcond.1.2) hne hgs)
        | exact .namedExpr (hex hok).1 (argSat 0 (by omega) hcond.1.2) (argSat 1 (by omega) hcond.2)
    · trivial
  | IfExp | DictComp | Slice =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len3 (xs := vs.take 3) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      first
        | exact .ifExp (hex hok).1 (argSat 0 (by omega) hcond.1.1.2)
            (argSat 1 (by omega) hcond.1.2) (argSat 2 (by omega) hcond.2)
        | (obtain ⟨gs, hgs_eq, hne, hgs⟩ := argSat 2 (by omega) hcond.2
           rw [hgs_eq]
           exact .dictCompExpr (hex hok).1 (argSat 0 (by omega) hcond.1.1.2)
             (opt_to_imp (argSat 1 (by omega) hcond.1.2)) hne hgs)
        | exact .sliceExpr (hex hok).1 (opt_to_imp (argSat 0 (by omega) hcond.1.1.2))
            (opt_to_imp (argSat 1 (by omega) hcond.1.2)) (opt_to_imp (argSat 2 (by omega) hcond.2))
    · trivial
  | Set | Yield | YieldFrom | Await =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len1 (xs := vs.take 1) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      first
        | (obtain ⟨es, hes_eq, hes⟩ := normSeq_valid (argSat 0 (by omega) hcond.2)
           rw [hes_eq]; exact .setExpr (hex hok).1 hes)
        | exact .yieldExpr (hex hok).1 (opt_to_imp (argSat 0 (by omega) hcond.2))
        | exact .yieldFromAwait (by simp) (hex hok).1 (argSat 0 (by omega) hcond.2)
    · trivial
  | Dict =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len2 (xs := vs.take 2) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      have h2 := hcond.2
      cases hs0 : stripCheck (args.getD 0 .null) <;> try (rw [hs0] at h2; cases h2)
      rename_i h0 as0; cases h0 <;> try (rw [hs0] at h2; cases h2)
      cases as0 with | nil => rw [hs0] at h2; cases h2 | cons a0 r0 =>
      cases a0 <;> try (rw [hs0] at h2; cases h2)
      cases r0 with | cons _ _ => rw [hs0] at h2; cases h2 | nil =>
      cases hs1 : stripCheck (args.getD 1 .null) <;> try (rw [hs0, hs1] at h2; cases h2)
      rename_i i h1 as1; cases h1 <;> try (rw [hs0, hs1] at h2; cases h2)
      cases as1 with | nil => rw [hs0, hs1] at h2; cases h2 | cons a1 r1 =>
      cases a1 <;> try (rw [hs0, hs1] at h2; cases h2)
      cases r1 with | cons _ _ => rw [hs0, hs1] at h2; cases h2 | nil =>
      rename_i j
      rw [hs0, hs1] at h2; simp only [Bool.and_eq_true, beq_iff_eq] at h2
      obtain ⟨rfl, hsub⟩ := h2
      obtain ⟨_, _, hev0, _⟩ := argEval 0 (by omega)
      obtain ⟨_, _, hev1, _⟩ := argEval 1 (by omega)
      have hc0 := evalA_stripCheck_call1 hs0 hev0
      have hc1 := evalA_stripCheck_call1 hs1 hev1
      simp only [callHelper, List.getD, pure, StateT.pure] at hc0 hc1
      simp only [← List.getD_eq_getElem?_getD] at hc0 hc1
      rw [← hc0, ← hc1]; dsimp only
      have hkv := subSort_sound hsub (henv.var_valSat i)
      refine .dictExpr (hex hok).1 (by simp) (fun k hk hnn => ?_) (fun v hv => ?_)
      · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hk
        rcases hkv with hnull | ⟨xs, hxs_eq, hxs⟩
        · rw [hnull] at hy; cases hy
        · rw [hxs_eq] at hy
          obtain ⟨ky, vy, rfl, hky, _⟩ := hxs y hy
          rcases hky with rfl | hky'; exact absurd rfl hnn; exact hky'
      · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hv
        rcases hkv with hnull | ⟨xs, hxs_eq, hxs⟩
        · rw [hnull] at hy; cases hy
        · rw [hxs_eq] at hy
          obtain ⟨ky, vy, rfl, _, hvy⟩ := hxs y hy; exact hvy
    · trivial
  | Compare =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len3 (xs := vs.take 3) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      have h2 := hcond.2
      cases hs1 : stripCheck (args.getD 1 .null) <;> try (rw [hs1] at h2; cases h2)
      rename_i h1 as1; cases h1 <;> try (rw [hs1] at h2; cases h2)
      cases as1 with | nil => rw [hs1] at h2; cases h2 | cons a1 r1 =>
      cases a1 <;> try (rw [hs1] at h2; cases h2)
      cases r1 with | cons _ _ => rw [hs1] at h2; cases h2 | nil =>
      cases hs2 : stripCheck (args.getD 2 .null) <;> try (rw [hs1, hs2] at h2; cases h2)
      rename_i i h2' as2; cases h2' <;> try (rw [hs1, hs2] at h2; cases h2)
      cases as2 with | nil => rw [hs1, hs2] at h2; cases h2 | cons a2 r2 =>
      cases a2 <;> try (rw [hs1, hs2] at h2; cases h2)
      cases r2 with | cons _ _ => rw [hs1, hs2] at h2; cases h2 | nil =>
      rename_i j
      rw [hs1, hs2] at h2; simp only [Bool.and_eq_true, beq_iff_eq] at h2
      obtain ⟨rfl, hsub⟩ := h2
      obtain ⟨_, _, hev1, _⟩ := argEval 1 (by omega)
      obtain ⟨_, _, hev2, _⟩ := argEval 2 (by omega)
      have hc1 := evalA_stripCheck_call1 hs1 hev1
      have hc2 := evalA_stripCheck_call1 hs2 hev2
      simp only [callHelper, List.getD, pure, StateT.pure] at hc1 hc2
      simp only [← List.getD_eq_getElem?_getD] at hc1 hc2
      obtain ⟨xs, hxs_eq, hne, hxs⟩ := subSort_sound hsub (henv.var_valSat i)
      rw [← hc1, ← hc2, hxs_eq]; dsimp only [seqOf]
      refine .compareExpr (hex hok).1 (argSat 0 (by omega) hcond.1.2)
        (by simp [hne]) (by simp) (fun e he => ?_)
      obtain ⟨y, hy, rfl⟩ := List.mem_map.mp he
      obtain ⟨_, ey, rfl, hey⟩ := hxs y hy; exact hey
    · trivial
  | Call =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hdm
      split
      · rename_i hcond; simp only [Bool.and_eq_true] at hcond
        obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1
        dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
        have htake := list_of_len3 (xs := vs.take 3) (by rw [List.length_take]; omega) .null
        rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
        simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
        simp only [beq_iff_eq] at hdm
        obtain ⟨_, _, hev0, _⟩ := argEval 0 (by omega)
        rw [hdm] at hev0
        unfold evalA evalA.evalList callHelper at hev0
        simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at hev0
        injection hev0 with hv0 _; rw [← hv0]
        obtain ⟨as', has_eq, has'⟩ := normSeq_valid (argSat 1 (by omega) hcond.1.2)
        obtain ⟨ks', hks_eq, hks'⟩ := normSeq_valid (argSat 2 (by omega) hcond.2)
        rw [has_eq, hks_eq]
        exact ⟨as', ks', _, rfl, has', hks'⟩
      · trivial
    · split
      · rename_i hcond; simp only [Bool.and_eq_true] at hcond
        obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1.1.1
        dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
        have htake := list_of_len3 (xs := vs.take 3) (by rw [List.length_take]; omega) .null
        rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
        simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
        obtain ⟨as', has_eq, has'⟩ := normSeq_valid (argSat 1 (by omega) hcond.1.2)
        obtain ⟨ks', hks_eq, hks'⟩ := normSeq_valid (argSat 2 (by omega) hcond.2)
        rw [has_eq, hks_eq]
        exact .callExpr (hex hok).1 (argSat 0 (by omega) hcond.1.1.2) has' hks'
      · trivial
  | Constant =>
    refine ⟨?_, fun hsp => ?_⟩
    · unfold inferMk; dsimp only
      split
      · trivial
      · rename_i hnex
        have hex' : hasExArgs args (Ctor.Constant.fields.length) extraOk = true := by
          cases h : hasExArgs args (Ctor.Constant.fields.length) extraOk <;> simp [h] at hnex ⊢
        obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hex'
        dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
        have htake := list_of_len2 (xs := vs.take 2) (by rw [List.length_take]; omega) .null
        rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega)]
        simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
        split
        · rename_i hsing
          obtain ⟨_, _, hev0, _⟩ := argEval 0 (by omega)
          rcases (evalA_pure_singleton hsing hev0).1 with hv0 | hv0 | hv0 <;>
            (rw [hv0]; exact ⟨.constantExpr (hex hok).1, Or.inr ⟨_, _, _, rfl, by simp⟩⟩)
        · exact .constantExpr (hex hok).1
    · simp only [aeSpanSafe] at hsp
      obtain ⟨hok, _, _, hmk⟩ := mkUnpack hsp
      rw [hmk]
      exact LocSpanInv.of_constant ((hex hok).mono_grows hg_pq)
  | Attribute =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · trivial
    · rename_i hok_all
      simp only [Bool.or_eq_true, Bool.not_eq_true', not_or, Bool.not_eq_false] at hok_all
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hok_all.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len3 (xs := vs.take 3) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      have hid := argSat 1 (by omega) hok_all.2
      split
      · rename_i hctx; simp only [beq_iff_eq] at hctx
        obtain ⟨_, _, hev2, _⟩ := argEval 2 (by omega); rw [hctx] at hev2
        rw [(evalA_pure_ctor hev2).1]
        split
        · rename_i hnoa
          obtain ⟨hv0, hroot⟩ := argSat 0 (by omega) hnoa
          exact ⟨.attributeExpr (hex hok).1 hv0, hroot, _, _, rfl⟩
        · split
          · rename_i he0; exact .attributeExpr (hex hok).1 (argSat 0 (by omega) he0)
          · trivial
      · split
        · rename_i hc; simp only [Bool.and_eq_true, beq_iff_eq] at hc
          obtain ⟨_, _, hev2, _⟩ := argEval 2 (by omega); rw [hc.1] at hev2
          rw [(evalA_pure_ctor hev2).1]
          exact .attributeExpr (hex hok).1 (argSat 0 (by omega) hc.2)
        · split
          · rename_i hc; simp only [Bool.and_eq_true, beq_iff_eq] at hc
            obtain ⟨_, _, hev2, _⟩ := argEval 2 (by omega); rw [hc.1] at hev2
            rw [(evalA_pure_ctor hev2).1]
            exact .attributeExpr (hex hok).1 (argSat 0 (by omega) hc.2)
          · trivial
  | Subscript =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · trivial
    · rename_i hok_all
      simp only [Bool.or_eq_true, Bool.not_eq_true', not_or, Bool.not_eq_false] at hok_all
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hok_all.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len3 (xs := vs.take 3) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      have h0 := argSat 0 (by omega) hok_all.1.2
      have h1 := argSat 1 (by omega) hok_all.2
      split
      · rename_i hc; simp only [beq_iff_eq] at hc
        obtain ⟨_, _, hev2, _⟩ := argEval 2 (by omega); rw [hc] at hev2; rw [(evalA_pure_ctor hev2).1]
        exact .subscriptExpr (hex hok).1 h0 h1
      · split
        · rename_i hc; simp only [beq_iff_eq] at hc
          obtain ⟨_, _, hev2, _⟩ := argEval 2 (by omega); rw [hc] at hev2; rw [(evalA_pure_ctor hev2).1]
          exact .subscriptExpr (hex hok).1 h0 h1
        · split
          · rename_i hc; simp only [beq_iff_eq] at hc
            obtain ⟨_, _, hev2, _⟩ := argEval 2 (by omega); rw [hc] at hev2; rw [(evalA_pure_ctor hev2).1]
            exact .subscriptExpr (hex hok).1 h0 h1
          · trivial
  | Starred =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · trivial
    · rename_i hnex
      have hex' : hasExArgs args (Ctor.Starred.fields.length) extraOk = true := by
        cases h : hasExArgs args (Ctor.Starred.fields.length) extraOk <;> simp [h] at hnex ⊢
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hex'
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len2 (xs := vs.take 2) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      split
      · rename_i hc; simp only [Bool.and_eq_true, beq_iff_eq] at hc
        obtain ⟨_, _, hev1, _⟩ := argEval 1 (by omega); rw [hc.1] at hev1; rw [(evalA_pure_ctor hev1).1]
        exact .starredExpr (hex hok).1 (argSat 0 (by omega) hc.2)
      · split
        · rename_i hc; simp only [Bool.and_eq_true, beq_iff_eq] at hc
          obtain ⟨_, _, hev1, _⟩ := argEval 1 (by omega); rw [hc.1] at hev1; rw [(evalA_pure_ctor hev1).1]
          exact .starredExpr (hex hok).1 (argSat 0 (by omega) hc.2)
        · split
          · rename_i hc; simp only [Bool.and_eq_true, beq_iff_eq] at hc
            obtain ⟨_, _, hev1, _⟩ := argEval 1 (by omega); rw [hc.1] at hev1; rw [(evalA_pure_ctor hev1).1]
            exact .starredExpr (hex hok).1 (argSat 0 (by omega) hc.2)
          · trivial
  | List | Tuple =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · trivial
    · rename_i hnex
      dsimp only [Ctor.fields] at hnex
      have hex' : hasExArgs args 2 extraOk = true := by
        cases h : hasExArgs args 2 extraOk <;> simp [h] at hnex ⊢
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hex'
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len2 (xs := vs.take 2) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      split
      · rename_i hc; simp only [Bool.and_eq_true, beq_iff_eq] at hc
        obtain ⟨_, _, hev1, _⟩ := argEval 1 (by omega); rw [hc.1] at hev1; rw [(evalA_pure_ctor hev1).1]
        obtain ⟨es, hes_eq, hes⟩ := normSeq_valid (argSat 0 (by omega) hc.2)
        rw [hes_eq]; exact .listTupleExpr (by simp) (hex hok).1 hes
      · split
        · rename_i hc; simp only [Bool.and_eq_true, beq_iff_eq] at hc
          obtain ⟨_, _, hev1, _⟩ := argEval 1 (by omega); rw [hc.1] at hev1; rw [(evalA_pure_ctor hev1).1]
          obtain ⟨es, hes_eq, hes⟩ := normSeq_valid (argSat 0 (by omega) hc.2)
          rw [hes_eq]; exact .listTupleExpr (by simp) (hex hok).1 hes
        · split
          · rename_i hc; simp only [Bool.and_eq_true, beq_iff_eq] at hc
            obtain ⟨_, _, hev1, _⟩ := argEval 1 (by omega); rw [hc.1] at hev1; rw [(evalA_pure_ctor hev1).1]
            obtain ⟨es, hes_eq, hes⟩ := normSeq_valid (argSat 0 (by omega) hc.2)
            rw [hes_eq]; exact .listTupleExpr (by simp) (hex hok).1 hes
          · trivial
  | MatchValue =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len1 (xs := vs.take 1) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      obtain ⟨hv, hsh⟩ := argSat 0 (by omega) hcond.2
      exact .matchValuePat (hex hok).1 hv hsh
    · trivial
  | MatchSingleton =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len1 (xs := vs.take 1) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      obtain ⟨_, _, hev0, _⟩ := argEval 0 (by omega)
      rcases (evalA_pure_singleton hcond.2 hev0).1 with h0 | h0 | h0 <;>
        (rw [h0]; exact .matchSingletonPat (hex hok).1 (by simp))
    · trivial
  | MatchSequence =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len1 (xs := vs.take 1) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      obtain ⟨ps, hps_eq, hps⟩ := normSeq_valid (argSat 0 (by omega) hcond.2)
      rw [hps_eq]; exact .matchSequencePat (hex hok).1 hps
    · trivial
  | MatchStar =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len1 (xs := vs.take 1) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      rcases hcond.2 with hn0 | hc0
      · obtain ⟨_, _, hev0, _⟩ := argEval 0 (by omega)
        exact .matchStarPat (hex hok).1 (Or.inl (evalA_pure_null hn0 hev0).1)
      · have hs0 := hargs 0 (by omega)
        rw [inferList_getD sorts ords extraOk isDebugFmt args (by omega)] at hc0
        rw [hc0] at hs0
        exact .matchStarPat (hex hok).1 (Or.inr hs0)
    · trivial
  | MatchAs =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · rename_i hcond; simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at hcond
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hcond.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len2 (xs := vs.take 2) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      rcases hcond.2 with ⟨hn0, hn1 | hc1⟩ | ⟨hp0, hc1⟩
      · obtain ⟨_, _, hev0, _⟩ := argEval 0 (by omega)
        obtain ⟨_, _, hev1, _⟩ := argEval 1 (by omega)
        rw [(evalA_pure_null hn0 hev0).1, (evalA_pure_null hn1 hev1).1]
        exact .matchAsPat (hex hok).1 (fun h => absurd rfl h) (fun h => absurd rfl h) (fun h => absurd rfl h)
      · obtain ⟨_, _, hev0, _⟩ := argEval 0 (by omega)
        have hs1 := hargs 1 (by omega)
        rw [inferList_getD sorts ords extraOk isDebugFmt args (by omega)] at hc1
        rw [hc1] at hs1
        rw [(evalA_pure_null hn0 hev0).1]
        exact .matchAsPat (hex hok).1 (fun h => absurd rfl h) (fun h => absurd rfl h) (fun _ => hs1)
      · have hv0 := argSat 0 (by omega) hp0
        have hs1 := hargs 1 (by omega)
        rw [inferList_getD sorts ords extraOk isDebugFmt args (by omega)] at hc1
        rw [hc1] at hs1
        exact .matchAsPat (hex hok).1 (fun _ => hv0) (fun _ => hs1) (fun _ => hs1)
    · trivial
  | MatchMapping =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · trivial
    · rename_i hok_all
      simp only [Bool.or_eq_true, Bool.not_eq_true', not_or, Bool.not_eq_false, beq_iff_eq] at hok_all
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hok_all.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len3 (xs := vs.take 3) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      have hrest : vs.getD 2 .null = .null ∨ ValidCaptureId (vs.getD 2 .null) := by
        rcases hok_all.2 with hn2 | hc2
        · obtain ⟨_, _, hev2, _⟩ := argEval 2 (by omega); exact Or.inl (evalA_pure_null hn2 hev2).1
        · have hs2 := hargs 2 (by omega)
          rw [inferList_getD sorts ords extraOk isDebugFmt args (by omega)] at hc2
          rw [hc2] at hs2; exact Or.inr hs2
      split
      · rename_i hnn; simp only [Bool.and_eq_true] at hnn
        obtain ⟨_, _, hev0, _⟩ := argEval 0 (by omega)
        obtain ⟨_, _, hev1, _⟩ := argEval 1 (by omega)
        rw [(evalA_pure_null hnn.1 hev0).1, (evalA_pure_null hnn.2 hev1).1]
        exact .matchMappingPat (hex hok).1 rfl hrest ((fun _ h => by cases h)) ((fun _ h => by cases h)) ((fun _ h => by cases h))
      · split <;> try trivial
        rename_i i j hs0 hs1
        split <;> try trivial
        rename_i hij; simp only [Bool.and_eq_true, beq_iff_eq] at hij
        obtain ⟨rfl, hsub⟩ := hij
        obtain ⟨_, _, hev0, _⟩ := argEval 0 (by omega)
        obtain ⟨_, _, hev1, _⟩ := argEval 1 (by omega)
        have hc0 := evalA_stripCheck_call1 hs0 hev0
        have hc1 := evalA_stripCheck_call1 hs1 hev1
        simp only [callHelper, List.getD, pure, StateT.pure] at hc0 hc1
        simp only [← List.getD_eq_getElem?_getD] at hc0 hc1
        rw [← hc0, ← hc1]; dsimp only
        have hkp := subSort_sound hsub (henv.var_valSat i)
        refine .matchMappingPat (hex hok).1 (by simp) hrest
          (fun k hk => ?_) (fun k hk => ?_) (fun p' hp' => ?_)
        · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hk
          rcases hkp with hnull | ⟨xs, hxs_eq, hxs⟩
          · rw [hnull] at hy; cases hy
          · rw [hxs_eq] at hy; obtain ⟨ky, py, rfl, hky, _, _⟩ := hxs y hy; exact hky
        · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hk
          rcases hkp with hnull | ⟨xs, hxs_eq, hxs⟩
          · rw [hnull] at hy; cases hy
          · rw [hxs_eq] at hy; obtain ⟨ky, py, rfl, _, hsh, _⟩ := hxs y hy; exact hsh
        · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hp'
          rcases hkp with hnull | ⟨xs, hxs_eq, hxs⟩
          · rw [hnull] at hy; cases hy
          · rw [hxs_eq] at hy; obtain ⟨ky, py, rfl, _, _, hpy⟩ := hxs y hy; exact hpy
  | MatchClass =>
    refine ⟨?_, fun _ => hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferMk; dsimp only
    split
    · trivial
    · rename_i hok_all
      simp only [Bool.or_eq_true, Bool.not_eq_true', not_or, Bool.not_eq_false] at hok_all
      obtain ⟨hok, hal, hvl, hmk⟩ := mkUnpack hok_all.1.1
      dsimp only [Ctor.fields] at hmk hal hvl; simp only [List.length_cons, List.length_nil] at hmk hal hvl
      have htake := list_of_len4 (xs := vs.take 4) (by rw [List.length_take]; omega) .null
      rw [hmk, htake, list_getD_take (by omega), list_getD_take (by omega),
        list_getD_take (by omega), list_getD_take (by omega)]
      simp only [fld, List.cons_append, List.nil_append, normFields_nil, normFields_cons_one, normFields_cons_opt, normFields_cons_seq, normFields_cons_optSeq]
      obtain ⟨hcls, hroot⟩ := argSat 0 (by omega) hok_all.1.2
      obtain ⟨ps, hps_eq, hps⟩ := normSeq_valid (argSat 1 (by omega) hok_all.2)
      rw [hps_eq]
      split
      · rename_i hnn; simp only [Bool.and_eq_true] at hnn
        obtain ⟨_, _, hev2, _⟩ := argEval 2 (by omega)
        obtain ⟨_, _, hev3, _⟩ := argEval 3 (by omega)
        rw [(evalA_pure_null hnn.1 hev2).1, (evalA_pure_null hnn.2 hev3).1]
        exact .matchClassPat (hex hok).1 rfl hcls hroot ((fun _ h => by cases h)) hps ((fun _ h => by cases h))
      · split <;> try trivial
        rename_i inner j hs2 hs3
        split <;> try trivial
        rename_i i hs_in
        split <;> try trivial
        rename_i hij; simp only [Bool.and_eq_true, beq_iff_eq] at hij
        obtain ⟨rfl, hsub⟩ := hij
        obtain ⟨_, _, hev2, _⟩ := argEval 2 (by omega)
        obtain ⟨_, _, hev3, _⟩ := argEval 3 (by omega)
        have hc2 := evalA_stripCheck_map_getPatternKeys hs2 hs_in hev2
        have hc3 := evalA_stripCheck_call1 hs3 hev3
        simp only [callHelper, List.getD, pure, StateT.pure] at hc3
        simp only [← List.getD_eq_getElem?_getD] at hc3
        rw [hc2, ← hc3]; dsimp only
        have hkp := subSort_sound hsub (henv.var_valSat i)
        refine .matchClassPat (hex hok).1 (by simp) hcls hroot (fun n hn => ?_) hps (fun p' hp' => ?_)
        · obtain ⟨k, hk, rfl⟩ := List.mem_map.mp hn
          obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hk
          rcases hkp with hnull | ⟨xs, hxs_eq, hxs⟩
          · rw [hnull] at hy; cases hy
          · rw [hxs_eq] at hy
            obtain ⟨ky, py, rfl, ⟨id, l, rfl, _, hid⟩, _⟩ := hxs y hy
            exact hid
        · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hp'
          rcases hkp with hnull | ⟨xs, hxs_eq, hxs⟩
          · rw [hnull] at hy; cases hy
          · rw [hxs_eq] at hy
            obtain ⟨ky, py, rfl, _, hpy⟩ := hxs y hy; exact hpy
  | Module | Interactive | Expression | FunctionType | FormattedValue | Interpolation | JoinedStr | TemplateStr | Name | Load | Store | Del | And | Or | Add | Sub | Mult | MatMult | Div | Mod | Pow | LShift | RShift | BitOr | BitXor | BitAnd | FloorDiv | Invert | Not | UAdd | USub | Eq | NotEq | Lt | LtE | Gt | GtE | Is | IsNot | In | NotIn | arguments_ | MatchOr | TypeIgnore | PCmpopExprPair | PKeyValuePair | PKeyPatternPair | PNameDefaultPair | PSlashWithDefault | PStarEtc | PAugOperator | PKeywordOrStarred | PResultTokenWithMetadata | PDummy =>
    refine ⟨by simp [inferMk, ValSat], fun h => ?_⟩
    first
      | exact hspan_other (by decide) (by decide) (by decide) (by decide) (by decide)
      | simp [aeSpanSafe] at h

private theorem bind_pure_err {α β : Type} {m : PM α} {x : β} {p q : PS} {v : β}
    (h : StateT.bind m (fun _ => StateT.pure x) p = (v, q))
    (herr : (m p).2.tok.err.isSome = true) (hnoerr : q.tok.err = none) : False := by
  simp only [StateT.bind, StateT.pure, id_bind, id_pure] at h
  cases hr : m p with
  | mk a s =>
    rw [hr] at h herr; dsimp only at h herr
    injection h with _ hq; subst hq; rw [hnoerr] at herr; cases herr



private theorem mkAt_joinedStr (xs : List Ast) (l : Loc) :
    mkAt .JoinedStr [.seq xs] l = .node .JoinedStr [.seq xs] (some l) := by
  have hc : Ctor.fields .JoinedStr = [fld "values" .expr_ .seq] := rfl
  unfold mkAt mkAst; rw [hc]
  dsimp only [fld, locArgs, List.length, List.cons_append, List.nil_append, List.drop]
  rw [normFields_cons_seq]; rfl

private theorem mkAt_templateStr (xs : List Ast) (l : Loc) :
    mkAt .TemplateStr [.seq xs] l = .node .TemplateStr [.seq xs] (some l) := by
  have hc : Ctor.fields .TemplateStr = [fld "values" .expr_ .seq] := rfl
  unfold mkAt mkAst; rw [hc]
  dsimp only [fld, locArgs, List.length, List.cons_append, List.nil_append, List.drop]
  rw [normFields_cons_seq]; rfl

private theorem ite_apply {α β : Type} (c : Prop) [Decidable c] (f g : α → β) (x : α) :
    (if c then f else g) x = if c then f x else g x := by
  split <;> rfl

private theorem checkBarry_locSpanInv {a0 : Ast} {p q : PS} {v : Ast} {lo hi : Nat}
    (h : checkBarry a0 p = (v, q)) : LocSpanInv q lo hi v := by
  unfold checkBarry at h
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    pure, StateT.pure, id_bind, id_pure, ite_apply] at h
  cases a0 <;> (
    dsimp only at h
    split at h
    · generalize raiseError0 "SyntaxError" "with Barry as BDFL, use '<>' instead of '!='" p = r at h
      obtain ⟨_, _⟩ := r
      injection h with hv _; subst hv; exact LocSpanInv.of_int ..
    · split at h <;> (injection h with hv _; subst hv; exact LocSpanInv.of_int ..))

private theorem raiseErrorForMissingComma_locSpanInv {a0 a1 : Ast} {p q : PS} {v : Ast} {lo hi : Nat}
    (h : raiseErrorForMissingComma a0 a1 p = (v, q)) : LocSpanInv q lo hi v := by
  unfold raiseErrorForMissingComma at h
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    pure, StateT.pure, id_bind, id_pure] at h
  split at h
  · injection h with hv _; subst hv; exact LocSpanInv.null ..
  · simp only [StateT.bind, StateT.get, StateT.pure, id_bind, id_pure] at h
    split at h
    · injection h with hv _; subst hv; exact LocSpanInv.null ..
    · split at h
      · generalize raiseErrorKnownLocation "SyntaxError" (locOf a0).endLineno (locOf a0).colOffset
          (locOf a0).endLineno (locOf a0).endColOffset "invalid syntax. Perhaps you forgot a comma?" p = r at h
        obtain ⟨_, _⟩ := r
        injection h with hv _; subst hv; exact LocSpanInv.null ..
      · generalize raiseErrorKnownLocation "SyntaxError" (locOf a0).lineno (locOf a0).colOffset
          (locOf a1).endLineno (locOf a1).endColOffset "invalid syntax. Perhaps you forgot a comma?" p = r at h
        obtain ⟨_, _⟩ := r
        injection h with hv _; subst hv; exact LocSpanInv.null ..

private theorem argumentsParsingError_locSpanInv {a0 : Ast} {p q : PS} {v : Ast} {lo hi : Nat}
    (h : argumentsParsingError a0 p = (v, q)) : LocSpanInv q lo hi v := by
  unfold argumentsParsingError at h
  simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at h
  generalize raiseError0 "SyntaxError" _ p = r at h
  obtain ⟨_, _⟩ := r; dsimp only at h
  injection h with hv _; subst hv; exact LocSpanInv.null ..

private theorem nonparenGenexp_locSpanInv {a0 a1 : Ast} {p q : PS} {v : Ast} {lo hi : Nat}
    (h : nonparenGenexp a0 a1 p = (v, q)) : LocSpanInv q lo hi v := by
  unfold nonparenGenexp at h
  simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at h
  split at h
  · injection h with hv _; subst hv; exact LocSpanInv.null ..
  · generalize raiseRange "SyntaxError" ((seqOf (fieldOf a0 "args")).getLastD .null)
      (lastComprehensionItem ((seqOf a1).getLastD .null)) "Generator expression must be parenthesized" p = r at h
    obtain ⟨_, _⟩ := r
    injection h with hv _; subst hv; exact LocSpanInv.null ..

private theorem addTypeComment_locSpanInv {p : PS} {lo hi : Nat} {a tc : Ast}
    (h : LocSpanInv p lo hi a) : LocSpanInv p lo hi (addTypeComment a tc) := by
  unfold addTypeComment
  cases tc with
  | null => exact h
  | _ =>
    cases a with
    | node c fs l =>
      cases fs with
      | cons x r1 =>
        cases r1 with
        | cons y r2 =>
          cases r2 with
          | cons z r3 =>
            cases r3 with
            | nil =>
              dsimp only
              refine ⟨(fun _ h' => by cases h'),
                (fun fs' l' heq => by injection heq with hc _ hl; subst hc hl; cases l <;> simpa [locOf] using h.2.1 [x, y, z] _ rfl),
                (fun fs' l' heq => by injection heq with hc _ hl; subst hc hl; cases l <;> simpa [locOf] using h.2.2.1 [x, y, z] _ rfl),
                (fun vs rest l' heq => by injection heq with hc hfs hl; injection hfs with hx _; subst hc hx hl; exact h.2.2.2.1 x [y, z] l rfl),
                (fun vs rest l' heq => by injection heq with hc hfs hl; injection hfs with hx _; subst hc hx hl; exact h.2.2.2.2.1 x [y, z] l rfl),
                (fun e m heq => by unfold rec_ at heq; injection heq with _ hfs; injection hfs with _ hfs2; cases hfs2)⟩
            | cons _ _ => exact h
          | nil => exact h
        | nil => exact h
      | nil => exact h
    | _ => exact h

private theorem checkedFromImport_locSpanInv {dots mod names lazy : Ast} {l c el ec : Int}
    {p q : PS} {v : Ast} {lo hi : Nat}
    (h : checkedFromImport dots mod names lazy l c el ec p = (v, q)) :
    LocSpanInv q lo hi v := by
  unfold checkedFromImport at h
  simp only [bind, pure] at h
  split at h
  · split at h
    · simp only [StateT.bind, StateT.pure, id_bind, id_pure] at h
      cases hr : raiseRange "SyntaxError" lazy lazy "lazy from __future__ import is not allowed" p with
      | mk _ _ => rw [hr] at h; dsimp only at h; injection h with hv _; subst hv; exact LocSpanInv.null ..
    · split at h
      · simp only [StateT.bind, StateT.pure, modify, modifyGet, MonadStateOf.modifyGet,
          StateT.modifyGet, id_bind, id_pure] at h
        injection h with hv _; subst hv
        exact LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)
      · simp only [StateT.pure, id_pure] at h
        injection h with hv _; subst hv
        exact LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)
  · split at h
    · simp only [StateT.bind, StateT.pure, id_bind, id_pure] at h
      generalize hw : warnRelativeImportOfLazy dots mod p = rw1 at h
      obtain ⟨rc, q1⟩ := rw1; dsimp only at h
      split at h
      · injection h with hv _; subst hv; exact LocSpanInv.null ..
      · injection h with hv _; subst hv
        exact LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)
    · simp only [StateT.pure, id_pure] at h
      injection h with hv _; subst hv
      exact LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)

private theorem setupFullFormatSpec_ne_null {colon : Ast} {xs : List Ast} {l c el ec : Int}
    {p q : PS} {v : Ast}
    (h : setupFullFormatSpec colon (.seq xs) l c el ec p = (v, q))
    (hnoerr : q.tok.err = none) : v ≠ .null := by
  unfold setupFullFormatSpec at h
  simp only [bind, pure, seqOf] at h
  cases hk : xs.filter (fun e => !isEmptyStrConst e) with
  | nil =>
    simp only [hk, ↓reduceIte, StateT.bind, StateT.pure, id_bind, id_pure] at h
    injection h with hv _; rw [← hv]; intro hc; cases hc
  | cons first rest =>
    cases rest with
    | nil =>
      cases hcf : isConstant first with
      | true =>
        simp only [hk, hcf, ↓reduceIte, StateT.bind, StateT.pure, id_bind, id_pure] at h
        injection h with hv _; rw [← hv]; intro hc; cases hc
      | false =>
        simp only [hk, hcf, Bool.false_eq_true, ↓reduceIte, StateT.bind, id_bind] at h
        generalize hcs : concatenateStrings (.seq [first]) l c el ec p = r1 at h
        obtain ⟨res, q1⟩ := r1; dsimp only at h
        cases res with
        | null =>
          simp only [StateT.pure, id_pure] at h; injection h with _ hq; subst hq
          unfold concatenateStrings at hcs; simp only [bind, pure, seqOf] at hcs
          cases hmix : ((([first].any fun e => isConstant e && !isBytesConst e) || [first].any fun e => !isConstant e) && [first].any isBytesConst)
          · simp only [hmix, Bool.false_eq_true, ↓reduceIte] at hcs
            have hnf : (![first].any fun e => !isConstant e) = false := by simp [hcf]
            simp only [hnf, Bool.false_eq_true, ↓reduceIte, StateT.pure, id_pure] at hcs
            cases hcs
          · simp only [hmix, ↓reduceIte] at hcs
            exact False.elim (bind_pure_err hcs (raiseError0_sets_err _ _ p) hnoerr)
        | _ =>
          simp only [StateT.pure, id_pure] at h
          injection h with hv _; rw [← hv]; intro hc; cases hc
    | cons second rest2 =>
      simp only [hk, Bool.false_eq_true, ↓reduceIte, StateT.bind, id_bind] at h
      generalize hcs : concatenateStrings (.seq (first :: second :: rest2)) l c el ec p = r1 at h
      obtain ⟨res, q1⟩ := r1; dsimp only at h
      cases res with
      | null =>
        simp only [StateT.pure, id_pure] at h; injection h with _ hq; subst hq
        unfold concatenateStrings at hcs; simp only [bind, pure, seqOf] at hcs
        cases hmix : ((((first :: second :: rest2).any fun e => isConstant e && !isBytesConst e) || (first :: second :: rest2).any fun e => !isConstant e) && (first :: second :: rest2).any isBytesConst)
        · simp only [hmix, Bool.false_eq_true, ↓reduceIte] at hcs
          cases hnf : (!(first :: second :: rest2).any fun e => !isConstant e)
          · simp only [hnf, Bool.false_eq_true, ↓reduceIte, StateT.pure, id_pure] at hcs; cases hcs
          · simp only [hnf, ↓reduceIte] at hcs
            cases hb : (first :: second :: rest2).any isBytesConst <;>
              (simp only [hb, ↓reduceIte, Bool.false_eq_true, StateT.pure, id_pure] at hcs; cases hcs)
        · simp only [hmix, ↓reduceIte] at hcs
          exact False.elim (bind_pure_err hcs (raiseError0_sets_err _ _ p) hnoerr)
      | _ =>
        simp only [StateT.pure, id_pure] at h
        injection h with hv _; rw [← hv]; intro hc; cases hc

private theorem EnvSpans.set_unwrapOpt {p : PS} {lo hi : Nat} {env : Array Ast}
    {sorts : List PegSort} {ords : List Bool} {i : Nat}
    (henv : EnvSpans p lo hi env sorts ords) (hnn : env.getD i .null ≠ .null) :
    EnvSpans p lo hi env (sorts.set i (unwrapOpt (sorts.getD i (.opt .bot)))) ords := by
  obtain ⟨spans, hsz, hslen, hb, ho, hv, hloc, hord⟩ := henv
  refine ⟨spans, hsz, by simp [hslen], hb, ho, fun k hk => ?_, hloc, hord⟩
  by_cases hki : k = i
  · subst hki
    have hlt : k < sorts.length := by omega
    rw [List.getD_eq_getElem?_getD, List.getElem?_set_self hlt]
    have hnn' : env[k] ≠ .null := by simpa [Array.getD, hk] using hnn
    exact valSat_unwrapOpt (hv k hk) hnn'
  · rw [List.getD_eq_getElem?_getD, List.getElem?_set_ne (Ne.symm hki), ← List.getD_eq_getElem?_getD]
    exact hv k hk

private theorem raiseDecodeError_preserves_err_local {q1 : PS}
    (herr : q1.tok.err.isSome = true) : (raiseDecodeError q1).2.tok.err.isSome = true := by
  unfold raiseDecodeError raiseDecodeBody
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    modify, modifyGet, MonadStateOf.modifyGet,
    pure, StateT.pure, id_bind, id_pure]
  cases he1 : q1.tok.err with
  | none => rw [he1] at herr; cases herr
  | some e =>
    dsimp only
    cases decodeErrType e.cls with
    | none => exact herr
    | some _ => exact raiseError0_sets_err _ _ _

/-- Soundness of `inferCall` assuming the evaluated argument list `vs` satisfies `inferList`. -/
private theorem inferCall_sound {p q q1 : PS} {lo hi : Nat} {env : Array Ast} {ex : Extra}
    {sorts : List PegSort} {ords : List Bool} {extraOk isDebugFmt : Bool}
    {h : Helper} {args : List AE} {vs : List Ast} {v : Ast}
    (heval_list : evalA.evalList env ex args p = (vs, q1))
    (hcall : callHelper h vs q1 = (v, q))
    (hinv : TokStreamInv p) (hgood : GoodTokens q) (hnoerr : q.tok.err = none)
    (henv : EnvSpans p lo hi env sorts ords)
    (hex : ExtraOk p lo hi ex extraOk)
    (hdbg : isDebugFmt = true → DebugFmtItems p lo hi ex env)
    (hargs : ∀ (k : Nat), k < args.length →
      ValSat (inferAE sorts ords extraOk isDebugFmt (args.getD k .null)) (vs.getD k .null) ∧
      (aeSpanSafe sorts ords extraOk isDebugFmt (args.getD k .null) = true → LocSpanInv q1 lo hi (vs.getD k .null))) :
    ValSat (inferCall sorts ords extraOk isDebugFmt h args (inferList sorts ords extraOk isDebugFmt args)) v ∧
    (aeSpanSafe sorts ords extraOk isDebugFmt (.call h args) = true → LocSpanInv q lo hi v) := by
  have hst_list := frame_evalList env ex args p; rw [heval_list] at hst_list
  have hst_call := frame_callHelper h vs q1; rw [hcall] at hst_call
  have hinv_list := invFrame_evalList env ex args p; rw [heval_list] at hinv_list
  have hinv_call := invFrame_callHelper h vs q1; rw [hcall] at hinv_call
  have hinv1 : TokStreamInv q1 := hinv_list.inv hinv
  have hnoerr1 : q1.tok.err = none := err_none_of_invStep hinv1 hinv_call hnoerr
  have hgood1 : GoodTokens q1 := hgood.of_tokGrows hst_call.grows.toks
  have hg_pq : TokGrows p q := hst_list.grows.toks.trans hst_call.grows.toks
  have argSat : ∀ k (hk : k < args.length) {t : PegSort},
      subSort ((inferList sorts ords extraOk isDebugFmt args).getD k .any) t = true →
      ValSat t (vs.getD k .null) := by
    intro k hk t hsub
    rw [inferList_getD sorts ords extraOk isDebugFmt args hk] at hsub
    exact subSort_sound hsub (hargs k hk).1
  have argSat_any : ∀ k,
      ValSat ((inferList sorts ords extraOk isDebugFmt args).getD k .any) (vs.getD k .null) := by
    intro k
    by_cases hk : k < args.length
    · rw [inferList_getD sorts ords extraOk isDebugFmt args hk]; exact (hargs k hk).1
    · have hlen := inferList_len sorts ords extraOk isDebugFmt args
      rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none (by omega)]; trivial
  have argEval : ∀ k (hk : k < args.length),
      ∃ pk qk, evalA env ex (args.getD k .null) pk = (vs.getD k .null, qk) ∧
        TokGrows p pk ∧ TokGrows qk q1 ∧ TokStreamInv pk ∧ GoodTokens qk ∧ qk.tok.err = none :=
    fun k hk => evalList_getD_elem heval_list hinv hgood1 hnoerr1 k hk
  cases h
  -- Error-raising helpers (7): all set `q.tok.err.isSome = true`, contradicting `hnoerr`!
  case RAISE_SYNTAX_ERROR =>
    unfold callHelper at hcall; simp only [bind, pure] at hcall
    exact False.elim (bind_pure_err hcall (raiseError_sets_err hinv1 (cls := "SyntaxError") (m := false) (msg := msgOf vs)) hnoerr)
  case RAISE_INDENTATION_ERROR =>
    unfold callHelper at hcall; simp only [bind, pure] at hcall
    exact False.elim (bind_pure_err hcall (raiseError_sets_err hinv1 (cls := "IndentationError") (m := false) (msg := msgOf vs)) hnoerr)
  case RAISE_SYNTAX_ERROR_ON_NEXT_TOKEN =>
    unfold callHelper at hcall; simp only [bind, pure] at hcall
    exact False.elim (bind_pure_err hcall (raiseError_sets_err hinv1 (cls := "SyntaxError") (m := true) (msg := msgOf vs)) hnoerr)
  case RAISE_SYNTAX_ERROR_KNOWN_LOCATION =>
    unfold callHelper at hcall; simp only [bind, pure] at hcall
    exact False.elim (bind_pure_err hcall (raiseRange_sets_err "SyntaxError" (vs.getD 0 .null) (vs.getD 0 .null) (msgOf (vs.drop 1)) q1) hnoerr)
  case RAISE_SYNTAX_ERROR_KNOWN_RANGE =>
    unfold callHelper at hcall; simp only [bind, pure] at hcall
    exact False.elim (bind_pure_err hcall (raiseRange_sets_err "SyntaxError" (vs.getD 0 .null) (vs.getD 1 .null) (msgOf (vs.drop 2)) q1) hnoerr)
  case RAISE_SYNTAX_ERROR_STARTING_FROM =>
    unfold callHelper at hcall; simp only [bind, pure] at hcall
    exact False.elim (bind_pure_err hcall (raiseErrorKnownLocation_sets_err "SyntaxError" (msgOf (vs.drop 1))
      (locOf (vs.getD 0 .null)).lineno (locOf (vs.getD 0 .null)).colOffset (-5) (-5) q1) hnoerr)
  case RAISE_ERROR_KNOWN_LOCATION =>
    unfold callHelper at hcall; simp only [bind, pure] at hcall
    exact False.elim (bind_pure_err hcall (raiseErrorKnownLocation_sets_err "SyntaxError" (msgOf (vs.drop 5)) _ _ _ _ q1) hnoerr)
  -- Typed helpers
  case make_module =>
    unfold callHelper at hcall
    simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
      pure, StateT.pure, id_bind, id_pure] at hcall
    injection hcall with hv _; subst hv
    refine ⟨?_, fun _ => LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferCall; dsimp only
    split
    · rename_i hsub
      obtain ⟨bd, hbd_eq, hbd⟩ := normSeq_valid (subSort_sound hsub (argSat_any 0))
      have hc : Ctor.fields .Module = [fld "body" .stmt_ .seq, fld "type_ignores" .type_ignore_ .seq] := rfl
      unfold mkAst; rw [hc]; dsimp only [fld, List.length, List.drop]
      rw [normFields_cons_seq, normFields_cons_seq]
      exact ⟨bd, _, by rw [hbd_eq]; rfl, hbd⟩
    · trivial
  case register_stmts =>
    unfold callHelper registerStmts at hcall
    simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
      modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet,
      pure, StateT.pure, id_bind, id_pure, pm_ite_apply, stateT_ite_apply] at hcall
    have hv_eq : v = vs.getD 0 .null := by
      split at hcall
      · exact (Prod.mk.inj hcall).1.symm
      · generalize (seqOf (vs.getD 0 .null)).getLast? = gl at hcall
        cases gl with
        | none => exact (Prod.mk.inj hcall).1.symm
        | some last =>
          simp only [pm_ite_apply, stateT_ite_apply] at hcall
          split at hcall <;> exact (Prod.mk.inj hcall).1.symm
    subst hv_eq
    refine ⟨argSat_any 0, fun hsp => ?_⟩
    cases args with
    | nil => simp [aeSpanSafe] at hsp
    | cons a0 _ =>
      simp only [aeSpanSafe] at hsp
      exact ((hargs 0 (by simp)).2 hsp).mono_grows hst_call.grows.toks
  case singleton_seq =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    exact ⟨⟨[vs.getD 0 .null], rfl, by simp, fun y hy => by simp at hy; subst hy; exact argSat_any 0⟩,
      fun _ => LocSpanInv.of_seq ..⟩
  case seq_insert_in_front =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨⟨_, rfl, by simp, fun y hy => ?_⟩, fun _ => LocSpanInv.of_seq ..⟩
    rcases List.mem_cons.mp hy with rfl | hy'
    · exact joinTwo_sound_left (argSat_any 0)
    · exact joinTwo_sound_right (valSat_elemOfSeq_seqOf (argSat_any 1) y hy')
  case seq_flatten =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨?_, fun _ => LocSpanInv.of_seq ..⟩
    unfold inferCall; dsimp only
    have h0 := argSat_any 0
    cases hs0 : (inferList sorts ords extraOk isDebugFmt args).getD 0 .any with
    | bot => rw [hs0] at h0; exact False.elim h0
    | neSeq inner =>
      rw [hs0] at h0
      obtain ⟨xs, hxs_eq, hne, hxs⟩ := h0
      cases inner with
      | bot =>
        cases xs with | nil => exact absurd rfl hne | cons x _ => exact False.elim (hxs x (by simp))
      | neSeq e =>
        rw [hxs_eq]; dsimp only [seqOf]
        refine ⟨xs.flatMap seqOf, rfl, ?_, fun y hy => ?_⟩
        · cases xs with
          | nil => exact absurd rfl hne
          | cons x rest =>
            obtain ⟨ys, hys_eq, hne_y, _⟩ := hxs x (by simp)
            simp only [List.flatMap_cons, hys_eq, seqOf]
            intro hemp; exact hne_y (List.append_eq_nil_iff.mp hemp).1
        · obtain ⟨x, hx, hyx⟩ := List.mem_flatMap.mp hy
          obtain ⟨ys, hys_eq, _, hys⟩ := hxs x hx
          rw [hys_eq] at hyx; exact hys y hyx
      | _ =>
        rw [hxs_eq]; dsimp only [seqOf]
        refine ⟨xs.flatMap seqOf, rfl, fun y hy => ?_⟩
        obtain ⟨x, hx, hyx⟩ := List.mem_flatMap.mp hy
        exact valSat_elemOfSeq_seqOf (hxs x hx) y hyx
    | _ =>
      rw [hs0] at h0
      refine ⟨(seqOf (vs.getD 0 .null)).flatMap seqOf, rfl, fun y hy => ?_⟩
      obtain ⟨x, hx, hyx⟩ := List.mem_flatMap.mp hy
      exact valSat_elemOfSeq_seqOf (valSat_elemOfSeq_seqOf h0 x hx) y hyx
  case join_sequences =>
    unfold callHelper joinSeq at hcall; injection hcall with hv _; subst hv
    refine ⟨?_, fun _ => LocSpanInv.of_seq ..⟩
    unfold inferCall; dsimp only
    have hmem : ∀ y ∈ seqOf (vs.getD 0 .null) ++ seqOf (vs.getD 1 .null),
        ValSat (joinTwo (elemOfSeq ((inferList sorts ords extraOk isDebugFmt args).getD 0 .any))
                        (elemOfSeq ((inferList sorts ords extraOk isDebugFmt args).getD 1 .any))) y := by
      intro y hy
      rcases List.mem_append.mp hy with h0 | h1
      · exact joinTwo_sound_left (valSat_elemOfSeq_seqOf (argSat_any 0) y h0)
      · exact joinTwo_sound_right (valSat_elemOfSeq_seqOf (argSat_any 1) y h1)
    split
    · rename_i hor; simp only [Bool.or_eq_true] at hor
      refine ⟨_, rfl, ?_, hmem⟩
      rcases hor with hn0 | hn1
      · obtain ⟨xs, hxs, hne, _⟩ := valSat_isNonEmptySeq hn0 (argSat_any 0)
        rw [hxs]; simp [seqOf, hne]
      · obtain ⟨xs, hxs, hne, _⟩ := valSat_isNonEmptySeq hn1 (argSat_any 1)
        rw [hxs]; simp [seqOf, hne]
    · exact ⟨_, rfl, hmem⟩
  case map_names_to_ids =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨?_, fun _ => LocSpanInv.of_seq ..⟩
    unfold inferCall; dsimp only
    split
    · rename_i hsub
      obtain ⟨xs, hxs_eq, hne, hxs⟩ := subSort_sound hsub (argSat_any 0)
      rw [hxs_eq]; dsimp only [seqOf]
      refine ⟨xs.map (fieldOf · "id"), rfl, by simp [hne], fun y hy => ?_⟩
      obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
      obtain ⟨id, l, rfl, _, hid⟩ := hxs x hx; exact hid
    · split
      · rename_i hsub
        have h0 := subSort_sound hsub (argSat_any 0)
        refine ⟨(seqOf (vs.getD 0 .null)).map (fieldOf · "id"), rfl, fun y hy => ?_⟩
        obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
        rcases h0 with hnull | ⟨xs, hxs_eq, hxs⟩
        · rw [hnull] at hx; cases hx
        · rw [hxs_eq] at hx; obtain ⟨id, l, rfl, _, hid⟩ := hxs x hx; exact hid
      · trivial
  case join_names_with_dot =>
    unfold callHelper at hcall; injection hcall with hv hq; subst hv hq
    cases args with
    | cons a0 r0 =>
      cases a0 <;> try (constructor; { simp [inferCall, ValSat] }; { intro h; simp [aeSpanSafe] at h })
      cases r0 with
      | cons a1 r1 =>
        cases a1 <;> try (constructor; { simp [inferCall, ValSat] }; { intro h; simp [aeSpanSafe] at h })
        cases r1 with
        | nil =>
          rename_i i j
          unfold inferCall; dsimp only
          obtain ⟨_, _, hev0, _⟩ := argEval 0 (by simp)
          obtain ⟨_, _, hev1, _⟩ := argEval 1 (by simp)
          have hv0 : vs.getD 0 .null = env.getD i .null := by injection hev0 with h _; exact h.symm
          have hv1 : vs.getD 1 .null = env.getD j .null := by injection hev1 with h _; exact h.symm
          rw [hv0, hv1]
          split
          · rename_i hcond; simp only [Bool.and_eq_true, decide_eq_true_eq] at hcond
            have hn0 := subSort_sound hcond.1.2 (henv.var_valSat i)
            have hn1 := subSort_sound hcond.2 (henv.var_valSat j)
            have hj_lt : j < env.size := Nat.lt_of_not_le fun hge => by
              have hnull : env.getD j .null = .null := by simp [Array.getD, Nat.not_lt.mpr hge]
              rw [hnull] at hn1; obtain ⟨_, _, hc, _, _⟩ := hn1; cases hc
            obtain ⟨lo1, hi1, lo2, hi2, hlo1, h12, hhi2, hsp0, hsp1⟩ := henv.var_pair_spans hcond.1.1 hj_lt
            have hres := joinNamesWithDot_valid hgood h12 hn0 hn1
              (hsp0.mono_grows hst_list.grows.toks) (hsp1.mono_grows hst_list.grows.toks)
            exact ⟨hres.1, fun _ => hres.2.mono_span hlo1 hhi2⟩
          · rename_i hcond
            refine ⟨trivial, fun hsp => ?_⟩
            simp only [aeSpanSafe] at hsp
            exact absurd hsp hcond
        | cons _ _ => exact ⟨by simp [inferCall, ValSat], fun h => by simp [aeSpanSafe] at h⟩
      | nil => exact ⟨by simp [inferCall, ValSat], fun h => by simp [aeSpanSafe] at h⟩
    | nil => exact ⟨by simp [inferCall, ValSat], fun h => by simp [aeSpanSafe] at h⟩
  case alias_for_star =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨?_, fun _ => LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferCall; dsimp only
    split
    · rename_i hex'
      obtain ⟨hok, _, hdrop⟩ := evalList_drop_extra hex' heval_list
      simp only [List.drop_zero] at hdrop
      have hc : Ctor.fields .alias_ = [fld "name" .identifier .one, fld "asname" .identifier .opt] := rfl
      rw [hdrop]; unfold mkAst; rw [hc]
      dsimp only [fld, List.length, List.drop, List.cons_append, List.nil_append, normFields, locArgs]
      exact .aliasNode ⟨[42], rfl, by decide, by decide, by decide⟩ (Or.inl rfl)
    · trivial
  case cmpop_expr_pair =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨?_, fun _ => LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferCall; dsimp only
    split
    · rename_i hsub; exact ⟨_, _, rfl, subSort_sound hsub (argSat_any 1)⟩
    · trivial
  case key_value_pair =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨?_, fun _ => LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferCall; dsimp only
    split
    · rename_i hc; simp only [Bool.and_eq_true] at hc
      exact ⟨_, _, rfl, subSort_sound hc.1 (argSat_any 0), subSort_sound hc.2 (argSat_any 1)⟩
    · split
      · rename_i hc; simp only [Bool.and_eq_true] at hc
        exact ⟨_, _, rfl, subSort_sound hc.1 (argSat_any 0), subSort_sound hc.2 (argSat_any 1)⟩
      · trivial
  case key_pattern_pair =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨?_, fun _ => LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferCall; dsimp only
    split
    · rename_i hc; simp only [Bool.and_eq_true] at hc
      exact ⟨_, _, rfl, subSort_sound hc.1 (argSat_any 0), subSort_sound hc.2 (argSat_any 1)⟩
    · split
      · rename_i hc; simp only [Bool.and_eq_true] at hc
        obtain ⟨h1, h2⟩ := subSort_sound hc.1 (argSat_any 0)
        exact ⟨_, _, rfl, h1, h2, subSort_sound hc.2 (argSat_any 1)⟩
      · trivial
  case set_expr_context =>
    unfold callHelper at hcall; injection hcall with hv hq; subst hv hq
    refine ⟨?_, fun hsp => ?_⟩
    · unfold inferCall; dsimp only
      split
      · rename_i hst; simp only [beq_iff_eq] at hst
        have hlen_ge : 1 < args.length := Nat.lt_of_not_le fun hle => by
          have : args.getD 1 .null = .null := by
            rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none hle]; rfl
          rw [this] at hst; cases hst
        obtain ⟨_, _, hev1, _⟩ := argEval 1 hlen_ge; rw [hst] at hev1
        rw [(evalA_pure_ctor hev1).1]
        split
        · rename_i hs; exact setExprContext_captureName (subSort_sound hs (argSat_any 0))
        · split
          · rename_i hs; exact setExprContext_nameLoad_store (subSort_sound hs (argSat_any 0))
          · split
            · rename_i hs
              have h0 := subSort_sound hs (argSat_any 0)
              rw [h0.setExprContext_id (Or.inl rfl) 100000]; exact h0
            · trivial
      · split
        · rename_i hdl; simp only [beq_iff_eq] at hdl
          have hlen_ge : 1 < args.length := Nat.lt_of_not_le fun hle => by
            have : args.getD 1 .null = .null := by
              rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none hle]; rfl
            rw [this] at hdl; cases hdl
          obtain ⟨_, _, hev1, _⟩ := argEval 1 hlen_ge; rw [hdl] at hev1
          rw [(evalA_pure_ctor hev1).1]
          split
          · rename_i hs; simp only [Bool.or_eq_true] at hs
            rcases hs with hs1 | hs2
            · exact setExprContext_nameLoad_del (subSort_sound hs1 (argSat_any 0))
            · have h0 := subSort_sound hs2 (argSat_any 0)
              rw [h0.setExprContext_id (Or.inr rfl) 100000]; exact h0
          · trivial
        · trivial
    · cases args with
      | nil => simp [aeSpanSafe] at hsp
      | cons a0 _ =>
        simp only [aeSpanSafe] at hsp
        exact setExprContext_locSpanInv ((hargs 0 (by simp)).2 hsp)
  case add_type_comment_to_arg =>
    unfold callHelper at hcall; injection hcall with hv hq; subst hv hq
    refine ⟨?_, fun hsp => ?_⟩
    · unfold inferCall; dsimp only
      split
      · rename_i hs; exact addTypeComment_valid (subSort_sound hs (argSat_any 0))
      · trivial
    · cases args with
      | nil => simp [aeSpanSafe] at hsp
      | cons a0 _ =>
        simp only [aeSpanSafe] at hsp
        exact addTypeComment_locSpanInv ((hargs 0 (by simp)).2 hsp)
  case name_default_pair =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨?_, fun _ => LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferCall; dsimp only
    split
    · rename_i hc; simp only [Bool.and_eq_true] at hc
      exact ⟨_, _, rfl, addTypeComment_valid (subSort_sound hc.1 (argSat_any 0)), subSort_sound hc.2 (argSat_any 1)⟩
    · split
      · rename_i hc; simp only [Bool.and_eq_true] at hc
        exact ⟨_, _, rfl, addTypeComment_valid (subSort_sound hc.1 (argSat_any 0)), subSort_sound hc.2 (argSat_any 1)⟩
      · trivial
  case slash_with_default =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨?_, fun _ => LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferCall; dsimp only
    split
    · rename_i hc; simp only [Bool.and_eq_true] at hc
      exact ⟨_, _, rfl, subSort_sound hc.1 (argSat_any 0), subSort_sound hc.2 (argSat_any 1)⟩
    · trivial
  case star_etc =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨?_, fun _ => LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferCall; dsimp only
    split
    · rename_i hc; simp only [Bool.and_eq_true] at hc
      exact ⟨_, _, _, rfl, subSort_sound hc.1.1 (argSat_any 0), subSort_sound hc.1.2 (argSat_any 1),
        subSort_sound hc.2 (argSat_any 2)⟩
    · trivial
  case empty_arguments =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    exact ⟨makeArguments_valid (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl),
      fun _ => LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
  case make_arguments =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨?_, fun _ => LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferCall; dsimp only
    split
    · rename_i hc; simp only [Bool.and_eq_true, Bool.or_eq_true] at hc
      have hdisj : isNullA (vs.getD 0 .null) = true ∨ isNullA (vs.getD 1 .null) = true := by
        rcases hc.1.1.1.1.1 with hn0 | hn1
        · by_cases hl0 : 0 < args.length
          · obtain ⟨_, _, hev0, _⟩ := argEval 0 hl0
            exact Or.inl (by rw [(evalA_pure_null hn0 hev0).1]; rfl)
          · have hvl := evalList_len (env := env) (ex := ex) args p; rw [heval_list] at hvl; dsimp only at hvl
            exact Or.inl (by rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none (by omega)]; rfl)
        · by_cases hl1 : 1 < args.length
          · obtain ⟨_, _, hev1, _⟩ := argEval 1 hl1
            exact Or.inr (by rw [(evalA_pure_null hn1 hev1).1]; rfl)
          · have hvl := evalList_len (env := env) (ex := ex) args p; rw [heval_list] at hvl; dsimp only at hvl
            exact Or.inr (by rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none (by omega)]; rfl)
      exact makeArguments_valid hdisj (subSort_sound hc.1.1.1.1.2 (argSat_any 0))
        (subSort_sound hc.1.1.1.2 (argSat_any 1)) (subSort_sound hc.1.1.2 (argSat_any 2))
        (subSort_sound hc.1.2 (argSat_any 3)) (subSort_sound hc.2 (argSat_any 4))
    · trivial
  case function_def_decorators =>
    unfold callHelper at hcall; dsimp only at hcall
    have hvq : v = (match vs.getD 1 .null with
        | .node c [n, ar, b, _, r, tc, tp] l => .node c [n, ar, b, vs.getD 0 .null, r, tc, tp] l
        | x => x) ∧ q = q1 := by
      generalize vs.getD 1 .null = a1 at hcall ⊢
      cases a1 with
      | node c fs l =>
        rcases fs with _ | ⟨n, _ | ⟨ar, _ | ⟨b, _ | ⟨d, _ | ⟨r, _ | ⟨tc, _ | ⟨tp, _ | _⟩⟩⟩⟩⟩⟩⟩ <;>
          (injection hcall with hv hq; exact ⟨hv.symm, hq.symm⟩)
      | _ => injection hcall with hv hq; exact ⟨hv.symm, hq.symm⟩
    obtain ⟨rfl, rfl⟩ := hvq
    refine ⟨?_, fun hsp => ?_⟩
    · unfold inferCall; dsimp only
      split
      · rename_i hc; simp only [Bool.and_eq_true] at hc
        obtain ⟨ds, hds_eq, hds⟩ := subSort_sound hc.1 (argSat_any 0)
        obtain ⟨hval, c, n, ar, b, d, r, tc, tp, l, _, heq⟩ := subSort_sound hc.2 (argSat_any 1)
        rw [heq] at hval ⊢; rw [hds_eq]
        cases hval with
        | funcDef hc' hl hn ha hne hb _ hr htps => exact .funcDef hc' hl hn ha hne hb hds hr htps
      · trivial
    · cases args with
      | nil => simp [aeSpanSafe] at hsp
      | cons _ r1 =>
        cases r1 with
        | nil => simp [aeSpanSafe] at hsp
        | cons _ r2 =>
          cases r2 with
          | cons _ _ => simp [aeSpanSafe] at hsp
          | nil =>
            simp only [aeSpanSafe] at hsp
            have hsp1 := (hargs 1 (by simp)).2 hsp
            cases hv1 : vs.getD 1 .null with
            | node c fs l =>
              cases fs with
              | cons a r1 => cases r1 with
                | cons b r2 => cases r2 with
                  | cons d r3 => cases r3 with
                    | cons e r4 => cases r4 with
                      | cons f r5 => cases r5 with
                        | cons g r6 => cases r6 with
                          | cons h' r7 => cases r7 with
                            | nil =>
                              rw [hv1] at hsp1; dsimp only
                              refine ⟨(fun _ h' => by cases h'),
                                (fun fs' l' heq => by injection heq with hc _ hl; subst hc hl; cases l <;> simpa [locOf] using hsp1.2.1 _ _ rfl),
                                (fun fs' l' heq => by injection heq with hc _ hl; subst hc hl; cases l <;> simpa [locOf] using hsp1.2.2.1 _ _ rfl),
                                (fun vs' rest' l' heq => by injection heq with hc hfs hl; injection hfs with hx _; subst hc hx hl; exact hsp1.2.2.2.1 a _ l rfl),
                                (fun vs' rest' l' heq => by injection heq with hc hfs hl; injection hfs with hx _; subst hc hx hl; exact hsp1.2.2.2.2.1 a _ l rfl),
                                (fun e' m' heq => by unfold rec_ at heq; injection heq with _ hfs; injection hfs with _ hfs2; injection hfs2 with _ hfs3; cases hfs3)⟩
                            | cons _ _ => rw [hv1] at hsp1; exact hsp1
                          | nil => rw [hv1] at hsp1; exact hsp1
                        | nil => rw [hv1] at hsp1; exact hsp1
                      | nil => rw [hv1] at hsp1; exact hsp1
                    | nil => rw [hv1] at hsp1; exact hsp1
                  | nil => rw [hv1] at hsp1; exact hsp1
                | nil => rw [hv1] at hsp1; exact hsp1
              | nil => rw [hv1] at hsp1; exact hsp1
            | _ => rw [hv1] at hsp1; exact hsp1
  case class_def_decorators =>
    unfold callHelper at hcall; dsimp only at hcall
    have hvq : v = (match vs.getD 1 .null with
        | .node c [n, ba, kw, b, _, tp] l => .node c [n, ba, kw, b, vs.getD 0 .null, tp] l
        | x => x) ∧ q = q1 := by
      generalize vs.getD 1 .null = a1 at hcall ⊢
      cases a1 with
      | node c fs l =>
        rcases fs with _ | ⟨n, _ | ⟨ba, _ | ⟨kw, _ | ⟨b, _ | ⟨d, _ | ⟨tp, _ | _⟩⟩⟩⟩⟩⟩ <;>
          (injection hcall with hv hq; exact ⟨hv.symm, hq.symm⟩)
      | _ => injection hcall with hv hq; exact ⟨hv.symm, hq.symm⟩
    obtain ⟨rfl, rfl⟩ := hvq
    refine ⟨?_, fun hsp => ?_⟩
    · unfold inferCall; dsimp only
      split
      · rename_i hc; simp only [Bool.and_eq_true] at hc
        obtain ⟨ds, hds_eq, hds⟩ := subSort_sound hc.1 (argSat_any 0)
        obtain ⟨hval, n, ba, kw, b, d, tp, l, heq⟩ := subSort_sound hc.2 (argSat_any 1)
        rw [heq] at hval ⊢; rw [hds_eq]
        cases hval with
        | classDef hl hn hba hkw hne hb _ htps => exact .classDef hl hn hba hkw hne hb hds htps
      · trivial
    · cases args with
      | nil => simp [aeSpanSafe] at hsp
      | cons _ r1 =>
        cases r1 with
        | nil => simp [aeSpanSafe] at hsp
        | cons _ r2 =>
          cases r2 with
          | cons _ _ => simp [aeSpanSafe] at hsp
          | nil =>
            simp only [aeSpanSafe] at hsp
            have hsp1 := (hargs 1 (by simp)).2 hsp
            cases hv1 : vs.getD 1 .null with
            | node c fs l =>
              cases fs with
              | cons a r1 => cases r1 with
                | cons b r2 => cases r2 with
                  | cons d r3 => cases r3 with
                    | cons e r4 => cases r4 with
                      | cons f r5 => cases r5 with
                        | cons g r6 => cases r6 with
                          | nil =>
                            rw [hv1] at hsp1; dsimp only
                            refine ⟨(fun _ h' => by cases h'),
                              (fun fs' l' heq => by injection heq with hc _ hl; subst hc hl; cases l <;> simpa [locOf] using hsp1.2.1 _ _ rfl),
                              (fun fs' l' heq => by injection heq with hc _ hl; subst hc hl; cases l <;> simpa [locOf] using hsp1.2.2.1 _ _ rfl),
                              (fun vs' rest' l' heq => by injection heq with hc hfs hl; injection hfs with hx _; subst hc hx hl; exact hsp1.2.2.2.1 a _ l rfl),
                              (fun vs' rest' l' heq => by injection heq with hc hfs hl; injection hfs with hx _; subst hc hx hl; exact hsp1.2.2.2.2.1 a _ l rfl),
                              (fun e' m' heq => by unfold rec_ at heq; injection heq with _ hfs; injection hfs with _ hfs2; injection hfs2 with _ hfs3; cases hfs3)⟩
                          | cons _ _ => rw [hv1] at hsp1; exact hsp1
                        | nil => rw [hv1] at hsp1; exact hsp1
                      | nil => rw [hv1] at hsp1; exact hsp1
                    | nil => rw [hv1] at hsp1; exact hsp1
                  | nil => rw [hv1] at hsp1; exact hsp1
                | nil => rw [hv1] at hsp1; exact hsp1
              | nil => rw [hv1] at hsp1; exact hsp1
            | _ => rw [hv1] at hsp1; exact hsp1
  case keyword_or_starred =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨?_, fun _ => LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferCall; dsimp only
    split
    · rename_i hc; simp only [Bool.and_eq_true, beq_iff_eq] at hc
      have hlen_ge : 1 < args.length := Nat.lt_of_not_le fun hle => by rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none hle] at hc; cases hc.1
      obtain ⟨_, _, hev1, _⟩ := argEval 1 hlen_ge; rw [hc.1] at hev1
      injection hev1 with h1 _; rw [← h1]
      exact Or.inl ⟨_, rfl, subSort_sound hc.2 (argSat_any 0)⟩
    · split
      · rename_i hc; simp only [Bool.and_eq_true, beq_iff_eq] at hc
        have hlen_ge : 1 < args.length := Nat.lt_of_not_le fun hle => by rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none hle] at hc; cases hc.1
        obtain ⟨_, _, hev1, _⟩ := argEval 1 hlen_ge; rw [hc.1] at hev1
        injection hev1 with h1 _; rw [← h1]
        exact Or.inr ⟨_, rfl, subSort_sound hc.2 (argSat_any 0)⟩
      · trivial
  case collect_call_seqs =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨?_, fun _ => by
      unfold collectCallSeqs
      cases vs.getD 1 .null <;> exact LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    unfold inferCall; dsimp only
    split
    · rename_i hc; simp only [Bool.and_eq_true] at hc
      exact collectCallSeqs_valid (subSort_sound hc.1.2 (argSat_any 0)) (subSort_sound hc.2 (argSat_any 1))
    · trivial
  case seq_extract_starred_exprs =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨?_, fun _ => by split <;> first | exact LocSpanInv.null .. | exact LocSpanInv.of_seq ..⟩
    unfold inferCall; dsimp only
    split
    · rename_i hs; exact seqExtractStarred_valid (subSort_sound hs (argSat_any 0))
    · trivial
  case seq_delete_starred_exprs =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨?_, fun _ => by split <;> first | exact LocSpanInv.null .. | exact LocSpanInv.of_seq ..⟩
    unfold inferCall; dsimp only
    split
    · rename_i hs; exact seqDeleteStarred_valid (subSort_sound hs (argSat_any 0))
    · trivial
  case checked_from_import =>
    unfold callHelper at hcall; dsimp only at hcall
    refine ⟨?_, fun _ => checkedFromImport_locSpanInv hcall⟩
    unfold inferCall; dsimp only
    split
    · rename_i hc; simp only [Bool.and_eq_true] at hc
      obtain ⟨hok, _, hdrop⟩ := evalList_drop_extra hc.1 heval_list
      have hloc_args : vs.getD 4 .null = .int ex.startLine ∧ vs.getD 5 .null = .int ex.startCol ∧
          vs.getD 6 .null = .int ex.endLine ∧ vs.getD 7 .null = .int ex.endCol := by
        have hget : ∀ j, j < 4 → vs.getD (4 + j) .null = (locArgs ⟨ex.startLine, ex.startCol, ex.endLine, ex.endCol⟩).getD j .null := by
          intro j hj
          rw [← hdrop, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_drop]
        exact ⟨hget 0 (by omega), hget 1 (by omega), hget 2 (by omega), hget 3 (by omega)⟩
      rw [hloc_args.1, hloc_args.2.1, hloc_args.2.2.1, hloc_args.2.2.2] at hcall
      exact (checkedFromImport_valid hcall hnoerr (hex hok).1 (subSort_sound hc.2 (argSat_any 2))).1
    · trivial
  case ensure_real =>
    unfold callHelper at hcall
    unfold ensureReal at hcall
    simp only [bind, pure] at hcall
    split at hcall
    · exact False.elim (bind_pure_err hcall (raiseErrorKnownLocation_sets_err _ _ _ _ _ _ q1) hnoerr)
    · rename_i hok
      simp only [StateT.pure, id_pure] at hcall
      injection hcall with hv hq; subst hv hq
      refine ⟨?_, fun hsp => ?_⟩
      · unfold inferCall; dsimp only
        split
        · rename_i hs
          rcases subSort_sound hs (argSat_any 0) with hr | ⟨r, i, k, l, heq, _⟩
          · exact hr
          · rw [heq] at hok; simp [isConstant, isComplexConst] at hok
        · trivial
      · cases args with
        | nil => simp [aeSpanSafe] at hsp
        | cons a0 _ => simp only [aeSpanSafe] at hsp; exact (hargs 0 (by simp)).2 hsp
  case ensure_imaginary =>
    unfold callHelper at hcall
    unfold ensureImaginary at hcall
    simp only [bind, pure] at hcall
    split at hcall
    · exact False.elim (bind_pure_err hcall (raiseErrorKnownLocation_sets_err _ _ _ _ _ _ q1) hnoerr)
    · rename_i hok
      simp only [StateT.pure, id_pure] at hcall
      injection hcall with hv hq; subst hv hq
      refine ⟨?_, fun hsp => ?_⟩
      · unfold inferCall; dsimp only
        split
        · rename_i hs
          rcases subSort_sound hs (argSat_any 0) with ⟨val, k, l, heq, _, hval⟩ | hi'
          · rw [heq] at hok
            rcases hval with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> simp [isConstant, isComplexConst] at hok
          · exact hi'
        · trivial
      · cases args with
        | nil => simp [aeSpanSafe] at hsp
        | cons a0 _ => simp only [aeSpanSafe] at hsp; exact (hargs 0 (by simp)).2 hsp
  case constant_from_token =>
    unfold callHelper at hcall; dsimp only at hcall
    have hvq : v = (match vs.getD 0 .null with
        | .tok t => mkAt .Constant [.const (.str (utf8Decode t.bytes)), .null] (tokLoc t)
        | _ => .null) ∧ q = q1 := by
      generalize vs.getD 0 .null = a0 at hcall ⊢
      cases a0 <;> (injection hcall with hv hq; exact ⟨hv.symm, hq.symm⟩)
    obtain ⟨rfl, rfl⟩ := hvq
    refine ⟨?_, fun hsp => ?_⟩
    · unfold inferCall; dsimp only
      split
      · rename_i hsub
        obtain ⟨t, ht, _, hlv⟩ := subSort_sound hsub (argSat_any 0)
        rw [ht]
        exact ⟨.constantExpr hlv, Or.inr (Or.inr (Or.inl ⟨_, _, _, rfl, Or.inl ⟨_, rfl⟩⟩))⟩
      · trivial
    · cases args with
      | nil => simp [aeSpanSafe] at hsp
      | cons a0 r0 =>
        cases r0 with
        | nil =>
          simp only [aeSpanSafe, Bool.and_eq_true] at hsp
          obtain ⟨t, ht, hnw, _⟩ := subSort_sound hsp.1 (hargs 0 (by simp)).1
          have hsp0 := (hargs 0 (by simp)).2 hsp.2
          rw [ht] at hsp0 ⊢
          exact LocSpanInv.of_constant (hsp0.1 t rfl hnw)
        | cons _ _ => simp [aeSpanSafe] at hsp
  case decoded_constant_from_token =>
    unfold callHelper at hcall
    refine ⟨?_, fun hsp => ?_⟩
    · unfold inferCall; dsimp only
      split
      · rename_i hsub
        obtain ⟨t, ht, _, hlv⟩ := subSort_sound hsub (argSat_any 0)
        rw [ht] at hcall
        simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
          pure, StateT.pure, id_bind, id_pure] at hcall
        generalize hds : decodeString (q1.tok.insideFString && q1.tok.mode.raw) t.bytes (some t) q1 = r at hcall
        obtain ⟨rs, q2⟩ := r; dsimp only at hcall
        cases rs with
        | none =>
          injection hcall with _ hq; subst hq
          have herr := decodeString_none_sets_err hds
          rw [hnoerr] at herr; cases herr
        | some s =>
          injection hcall with hv _; subst hv
          exact ⟨.constantExpr hlv, Or.inr (Or.inr (Or.inl ⟨_, _, _, rfl, Or.inl ⟨_, rfl⟩⟩))⟩
      · trivial
    · cases args with
      | nil => simp [aeSpanSafe] at hsp
      | cons a0 r0 =>
        cases r0 with
        | nil =>
          simp only [aeSpanSafe, Bool.and_eq_true] at hsp
          exact (decodedConstantFromToken_valid hcall hnoerr
            (subSort_sound hsp.1 (hargs 0 (by simp)).1) ((hargs 0 (by simp)).2 hsp.2)).2
        | cons _ _ => simp [aeSpanSafe] at hsp
  case constant_from_string =>
    unfold callHelper at hcall
    refine ⟨?_, fun hsp => ?_⟩
    · unfold inferCall; dsimp only
      split
      · rename_i hsub
        obtain ⟨t, ht, _, hlv⟩ := subSort_sound hsub (argSat_any 0)
        rw [ht] at hcall
        simp only [bind, StateT.bind, pure, id_bind] at hcall
        generalize hps : parseString t q1 = r at hcall
        obtain ⟨sv, q2⟩ := r; dsimp only at hcall
        cases sv with
        | fail =>
          exact False.elim (bind_pure_err hcall (raiseDecodeError_preserves_err_local (parseString_fail_sets_err hps)) hnoerr)
        | str s =>
          simp only [StateT.pure, id_pure] at hcall; injection hcall with hv _; subst hv
          exact ⟨.constantExpr hlv, Or.inr (Or.inr (Or.inl ⟨_, _, _, rfl, Or.inl ⟨_, rfl⟩⟩))⟩
        | bytes bs =>
          simp only [StateT.pure, id_pure] at hcall; injection hcall with hv _; subst hv
          exact ⟨.constantExpr hlv, Or.inr (Or.inr (Or.inl ⟨_, _, _, rfl, Or.inr ⟨_, rfl⟩⟩))⟩
      · trivial
    · cases args with
      | nil => simp [aeSpanSafe] at hsp
      | cons a0 r0 =>
        cases r0 with
        | nil =>
          simp only [aeSpanSafe, Bool.and_eq_true] at hsp
          exact (constantFromString_valid hcall hnoerr
            (subSort_sound hsp.1 (hargs 0 (by simp)).1) ((hargs 0 (by simp)).2 hsp.2)).2
        | cons _ _ => simp [aeSpanSafe] at hsp
  case check_fstring_conversion =>
    unfold callHelper at hcall
    cases args with
    | cons a0 r0 =>
      cases r0 with
      | cons a1 r1 =>
        cases a1 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
        cases r1 with
        | nil =>
          rename_i j
          unfold inferCall; dsimp only
          obtain ⟨_, _, hev1, _⟩ := argEval 1 (by simp)
          have hv1 : vs.getD 1 .null = env.getD j .null := by injection hev1 with h _; exact h.symm
          rw [hv1] at hcall
          split
          · rename_i hsub
            have h1 := subSort_sound hsub (henv.var_valSat j)
            have hsp1 := (henv.var_locInv j).mono_grows hst_list.grows.toks
            have hres := checkFstringConversion_valid hcall hnoerr h1 hsp1
            exact ⟨hres.1, fun _ => hres.2⟩
          · rename_i hsub
            exact ⟨trivial, fun hsp => by simp only [aeSpanSafe] at hsp; exact absurd hsp hsub⟩
        | cons _ _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
      | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
    | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
  case setup_full_format_spec =>
    unfold callHelper at hcall; dsimp only at hcall
    cases args with
    | cons a0 r0 =>
      cases r0 with
      | cons a1 r1 =>
        cases a1 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
        cases r1 with
        | cons a2 r2 =>
          cases a2 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
          cases r2 with
          | cons a3 r3 =>
            cases a3 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
            cases r3 with
            | cons a4 r4 =>
              cases a4 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
              cases r4 with
              | cons a5 r5 =>
                cases a5 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
                cases r5 with
                | nil =>
                  rename_i m
                  unfold inferCall; dsimp only
                  obtain ⟨_, _, hev1, _⟩ := argEval 1 (by simp)
                  obtain ⟨_, _, hev2, _⟩ := argEval 2 (by simp)
                  obtain ⟨_, _, hev3, _⟩ := argEval 3 (by simp)
                  obtain ⟨_, _, hev4, _⟩ := argEval 4 (by simp)
                  obtain ⟨_, _, hev5, _⟩ := argEval 5 (by simp)
                  have hv1 : vs.getD 1 .null = env.getD m .null := by injection hev1 with h _; exact h.symm
                  have hv2 : vs.getD 2 .null = .int ex.startLine := by injection hev2 with h _; exact h.symm
                  have hv3 : vs.getD 3 .null = .int ex.startCol := by injection hev3 with h _; exact h.symm
                  have hv4 : vs.getD 4 .null = .int ex.endLine := by injection hev4 with h _; exact h.symm
                  have hv5 : vs.getD 5 .null = .int ex.endCol := by injection hev5 with h _; exact h.symm
                  rw [hv1, hv2, hv3, hv4, hv5] at hcall
                  split
                  · rename_i hcond; simp only [Bool.and_eq_true] at hcond
                    obtain ⟨xs, hxs_eq, hxs⟩ := subSort_sound hcond.2 (henv.var_valSat m)
                    rw [hxs_eq] at hcall
                    have hnn := setupFullFormatSpec_ne_null hcall hnoerr
                    have hord : OrderedSeqInv q1 lo hi (.seq xs) := by
                      have := (henv.var_ordInv (i := m) hcond.1.2).mono_grows hst_list.grows.toks
                      rwa [hxs_eq] at this
                    have hres := setupFullFormatSpec_valid hcall hnoerr
                      ((hex hcond.1.1).mono_grows hst_list.grows.toks) (Or.inr ⟨xs, rfl, hxs⟩) hord hnn
                    exact ⟨hres.1, fun _ => hres.2⟩
                  · rename_i hcond
                    exact ⟨trivial, fun hsp => by simp only [aeSpanSafe] at hsp; exact absurd hsp hcond⟩
                | cons _ _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
              | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
            | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
          | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
        | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
      | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
    | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
  case formatted_value =>
    unfold callHelper at hcall; injection hcall with hv hq; subst hv hq
    cases args with
    | cons a0 r0 =>
      cases a0 with
      | var i0 =>
        by_cases hi0 : i0 = 1
        · subst hi0
          cases r0 with
          | cons a1 r1 =>
            cases a1 with
            | var i1 =>
              by_cases hi1 : i1 = 2
              · subst hi1
                cases r1 with
                | cons a2 r2 =>
                  cases a2 with
                  | var i2 =>
                    by_cases hi2 : i2 = 3
                    · subst hi2
                      cases r2 with
                      | cons a3 r3 =>
                        cases a3 with
                        | var i3 =>
                          by_cases hi3 : i3 = 4
                          · subst hi3
                            cases r3 with
                            | cons a4 r4 =>
                              cases a4 with
                              | var i4 =>
                                by_cases hi4 : i4 = 5
                                · subst hi4
                                  cases r4 with
                                  | cons a5 r5 =>
                                    cases a5 with
                                    | extra0 =>
                                      cases r5 with
                                      | cons a6 r6 =>
                                        cases a6 with
                                        | extra1 =>
                                          cases r6 with
                                          | cons a7 r7 =>
                                            cases a7 with
                                            | extra2 =>
                                              cases r7 with
                                              | cons a8 r8 =>
                                                cases a8 with
                                                | extra3 =>
                                                  cases r8 with
                                                  | nil =>
                                                    obtain ⟨_, _, hev0, _⟩ := argEval 0 (by simp)
                                                    obtain ⟨_, _, hev1, _⟩ := argEval 1 (by simp)
                                                    obtain ⟨_, _, hev2, _⟩ := argEval 2 (by simp)
                                                    obtain ⟨_, _, hev3, _⟩ := argEval 3 (by simp)
                                                    obtain ⟨_, _, hev4, _⟩ := argEval 4 (by simp)
                                                    obtain ⟨_, _, hev5, _⟩ := argEval 5 (by simp)
                                                    obtain ⟨_, _, hev6, _⟩ := argEval 6 (by simp)
                                                    obtain ⟨_, _, hev7, _⟩ := argEval 7 (by simp)
                                                    obtain ⟨_, _, hev8, _⟩ := argEval 8 (by simp)
                                                    have hv0 : vs.getD 0 .null = env.getD 1 .null := by injection hev0 with h _; exact h.symm
                                                    have hv1 : vs.getD 1 .null = env.getD 2 .null := by injection hev1 with h _; exact h.symm
                                                    have hv2 : vs.getD 2 .null = env.getD 3 .null := by injection hev2 with h _; exact h.symm
                                                    have hv3 : vs.getD 3 .null = env.getD 4 .null := by injection hev3 with h _; exact h.symm
                                                    have hv4 : vs.getD 4 .null = env.getD 5 .null := by injection hev4 with h _; exact h.symm
                                                    have hv5 : vs.getD 5 .null = .int ex.startLine := by injection hev5 with h _; exact h.symm
                                                    have hv6 : vs.getD 6 .null = .int ex.startCol := by injection hev6 with h _; exact h.symm
                                                    have hv7 : vs.getD 7 .null = .int ex.endLine := by injection hev7 with h _; exact h.symm
                                                    have hv8 : vs.getD 8 .null = .int ex.endCol := by injection hev8 with h _; exact h.symm
                                                    dsimp only
                                                    rw [hv0, hv1, hv2, hv3, hv4, hv5, hv6, hv7, hv8]
                                                    have hif : inferCall sorts ords extraOk isDebugFmt .formatted_value
                                                        [.var 1, .var 2, .var 3, .var 4, .var 5, .extra0, .extra1, .extra2, .extra3]
                                                        (inferList sorts ords extraOk isDebugFmt [.var 1, .var 2, .var 3, .var 4, .var 5, .extra0, .extra1, .extra2, .extra3]) =
                                                      (if extraOk && isDebugFmt &&
                                                         subSort (sorts.getD 1 (.opt .bot)) .exprLoad &&
                                                         subSort (sorts.getD 3 (.opt .bot)) (.opt .resTokMeta) &&
                                                         subSort (sorts.getD 4 (.opt .bot)) (.opt .resTokMeta)
                                                       then .exprLoad else .any) := rfl
                                                    have hsp_eq : aeSpanSafe sorts ords extraOk isDebugFmt
                                                        (.call .formatted_value [.var 1, .var 2, .var 3, .var 4, .var 5, .extra0, .extra1, .extra2, .extra3]) =
                                                      (extraOk && isDebugFmt &&
                                                       subSort (sorts.getD 1 (.opt .bot)) .exprLoad &&
                                                       subSort (sorts.getD 3 (.opt .bot)) (.opt .resTokMeta) &&
                                                       subSort (sorts.getD 4 (.opt .bot)) (.opt .resTokMeta)) := rfl
                                                    rw [hif, hsp_eq]
                                                    split
                                                    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
                                                      have hres := formattedValue_valid hgood
                                                        ((hex hcond.1.1.1.1).mono_grows hst_list.grows.toks)
                                                        ((hdbg hcond.1.1.1.2).mono_grows hst_list.grows.toks)
                                                        (subSort_sound hcond.1.1.2 (henv.var_valSat 1))
                                                        (subSort_sound hcond.1.2 (henv.var_valSat 3))
                                                        (subSort_sound hcond.2 (henv.var_valSat 4))
                                                      exact ⟨hres.1, fun _ => hres.2⟩
                                                    · rename_i hcond
                                                      exact ⟨trivial, fun hsp => absurd hsp hcond⟩
                                                  | cons _ _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                                | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                              | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                            | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                          | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                        | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                      | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                    | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                  | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                · exact ⟨by simp [inferCall, ValSat, hi4], fun hsp => by simp [aeSpanSafe, hi4] at hsp⟩
                              | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                            | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                          · exact ⟨by simp [inferCall, ValSat, hi3], fun hsp => by simp [aeSpanSafe, hi3] at hsp⟩
                        | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                      | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                    · exact ⟨by simp [inferCall, ValSat, hi2], fun hsp => by simp [aeSpanSafe, hi2] at hsp⟩
                  | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
              · exact ⟨by simp [inferCall, ValSat, hi1], fun hsp => by simp [aeSpanSafe, hi1] at hsp⟩
            | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
          | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
        · exact ⟨by simp [inferCall, ValSat, hi0], fun hsp => by simp [aeSpanSafe, hi0] at hsp⟩
      | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
    | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
  case interpolation =>
    unfold callHelper at hcall; injection hcall with hv hq; subst hv hq
    cases args with
    | cons a0 r0 =>
      cases a0 with
      | var i0 =>
        by_cases hi0 : i0 = 1
        · subst hi0
          cases r0 with
          | cons a1 r1 =>
            cases a1 with
            | var i1 =>
              by_cases hi1 : i1 = 2
              · subst hi1
                cases r1 with
                | cons a2 r2 =>
                  cases a2 with
                  | var i2 =>
                    by_cases hi2 : i2 = 3
                    · subst hi2
                      cases r2 with
                      | cons a3 r3 =>
                        cases a3 with
                        | var i3 =>
                          by_cases hi3 : i3 = 4
                          · subst hi3
                            cases r3 with
                            | cons a4 r4 =>
                              cases a4 with
                              | var i4 =>
                                by_cases hi4 : i4 = 5
                                · subst hi4
                                  cases r4 with
                                  | cons a5 r5 =>
                                    cases a5 with
                                    | extra0 =>
                                      cases r5 with
                                      | cons a6 r6 =>
                                        cases a6 with
                                        | extra1 =>
                                          cases r6 with
                                          | cons a7 r7 =>
                                            cases a7 with
                                            | extra2 =>
                                              cases r7 with
                                              | cons a8 r8 =>
                                                cases a8 with
                                                | extra3 =>
                                                  cases r8 with
                                                  | nil =>
                                                    obtain ⟨_, _, hev0, _⟩ := argEval 0 (by simp)
                                                    obtain ⟨_, _, hev1, _⟩ := argEval 1 (by simp)
                                                    obtain ⟨_, _, hev2, _⟩ := argEval 2 (by simp)
                                                    obtain ⟨_, _, hev3, _⟩ := argEval 3 (by simp)
                                                    obtain ⟨_, _, hev4, _⟩ := argEval 4 (by simp)
                                                    obtain ⟨_, _, hev5, _⟩ := argEval 5 (by simp)
                                                    obtain ⟨_, _, hev6, _⟩ := argEval 6 (by simp)
                                                    obtain ⟨_, _, hev7, _⟩ := argEval 7 (by simp)
                                                    obtain ⟨_, _, hev8, _⟩ := argEval 8 (by simp)
                                                    have hv0 : vs.getD 0 .null = env.getD 1 .null := by injection hev0 with h _; exact h.symm
                                                    have hv1 : vs.getD 1 .null = env.getD 2 .null := by injection hev1 with h _; exact h.symm
                                                    have hv2 : vs.getD 2 .null = env.getD 3 .null := by injection hev2 with h _; exact h.symm
                                                    have hv3 : vs.getD 3 .null = env.getD 4 .null := by injection hev3 with h _; exact h.symm
                                                    have hv4 : vs.getD 4 .null = env.getD 5 .null := by injection hev4 with h _; exact h.symm
                                                    have hv5 : vs.getD 5 .null = .int ex.startLine := by injection hev5 with h _; exact h.symm
                                                    have hv6 : vs.getD 6 .null = .int ex.startCol := by injection hev6 with h _; exact h.symm
                                                    have hv7 : vs.getD 7 .null = .int ex.endLine := by injection hev7 with h _; exact h.symm
                                                    have hv8 : vs.getD 8 .null = .int ex.endCol := by injection hev8 with h _; exact h.symm
                                                    dsimp only
                                                    rw [hv0, hv1, hv2, hv3, hv4, hv5, hv6, hv7, hv8]
                                                    have hif : inferCall sorts ords extraOk isDebugFmt .interpolation
                                                        [.var 1, .var 2, .var 3, .var 4, .var 5, .extra0, .extra1, .extra2, .extra3]
                                                        (inferList sorts ords extraOk isDebugFmt [.var 1, .var 2, .var 3, .var 4, .var 5, .extra0, .extra1, .extra2, .extra3]) =
                                                      (if extraOk && isDebugFmt &&
                                                         subSort (sorts.getD 1 (.opt .bot)) .exprLoad &&
                                                         subSort (sorts.getD 3 (.opt .bot)) (.opt .resTokMeta) &&
                                                         subSort (sorts.getD 4 (.opt .bot)) (.opt .resTokMeta)
                                                       then .exprLoad else .any) := rfl
                                                    have hsp_eq : aeSpanSafe sorts ords extraOk isDebugFmt
                                                        (.call .interpolation [.var 1, .var 2, .var 3, .var 4, .var 5, .extra0, .extra1, .extra2, .extra3]) =
                                                      (extraOk && isDebugFmt &&
                                                       subSort (sorts.getD 1 (.opt .bot)) .exprLoad &&
                                                       subSort (sorts.getD 3 (.opt .bot)) (.opt .resTokMeta) &&
                                                       subSort (sorts.getD 4 (.opt .bot)) (.opt .resTokMeta)) := rfl
                                                    rw [hif, hsp_eq]
                                                    split
                                                    · rename_i hcond; simp only [Bool.and_eq_true] at hcond
                                                      have hres := interpolation_valid hgood
                                                        ((hex hcond.1.1.1.1).mono_grows hst_list.grows.toks)
                                                        ((hdbg hcond.1.1.1.2).mono_grows hst_list.grows.toks)
                                                        (subSort_sound hcond.1.1.2 (henv.var_valSat 1))
                                                        (subSort_sound hcond.1.2 (henv.var_valSat 3))
                                                        (subSort_sound hcond.2 (henv.var_valSat 4))
                                                      exact ⟨hres.1, fun _ => hres.2⟩
                                                    · rename_i hcond
                                                      exact ⟨trivial, fun hsp => absurd hsp hcond⟩
                                                  | cons _ _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                                | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                              | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                            | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                          | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                        | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                      | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                    | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                  | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                                · exact ⟨by simp [inferCall, ValSat, hi4], fun hsp => by simp [aeSpanSafe, hi4] at hsp⟩
                              | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                            | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                          · exact ⟨by simp [inferCall, ValSat, hi3], fun hsp => by simp [aeSpanSafe, hi3] at hsp⟩
                        | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                      | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                    · exact ⟨by simp [inferCall, ValSat, hi2], fun hsp => by simp [aeSpanSafe, hi2] at hsp⟩
                  | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
                | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
              · exact ⟨by simp [inferCall, ValSat, hi1], fun hsp => by simp [aeSpanSafe, hi1] at hsp⟩
            | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
          | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
        · exact ⟨by simp [inferCall, ValSat, hi0], fun hsp => by simp [aeSpanSafe, hi0] at hsp⟩
      | _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
    | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
  case joined_str =>
    unfold callHelper at hcall
    cases args with
    | cons a0 r0 =>
      cases a0 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
      cases r0 with
      | cons a1 r1 =>
        cases a1 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
        cases r1 with
        | cons a2 r2 =>
          cases a2 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
          cases r2 with
          | nil =>
            rename_i i m j
            unfold inferCall; dsimp only
            obtain ⟨_, _, hev0, _⟩ := argEval 0 (by simp)
            obtain ⟨_, _, hev1, _⟩ := argEval 1 (by simp)
            obtain ⟨_, _, hev2, _⟩ := argEval 2 (by simp)
            have hv0 : vs.getD 0 .null = env.getD i .null := by injection hev0 with h _; exact h.symm
            have hv1 : vs.getD 1 .null = env.getD m .null := by injection hev1 with h _; exact h.symm
            have hv2 : vs.getD 2 .null = env.getD j .null := by injection hev2 with h _; exact h.symm
            rw [hv0, hv1, hv2] at hcall
            split
            · rename_i hcond; simp only [Bool.and_eq_true, decide_eq_true_eq] at hcond
              obtain ⟨t1, ht1, hnw1, _⟩ := subSort_sound hcond.1.1.2 (henv.var_valSat i)
              obtain ⟨t2, ht2, hnw2, _⟩ := subSort_sound hcond.2 (henv.var_valSat j)
              have hj_lt : j < env.size := Nat.lt_of_not_le fun hge => by
                have : env.getD j .null = .null := by simp [Array.getD, Nat.not_lt.mpr hge]
                rw [this] at ht2; cases ht2
              obtain ⟨lo1, hi1, lo2, hi2, hlo1, h12, hhi2, hsp1, hsp2⟩ := henv.var_pair_spans hcond.1.1.1.1 hj_lt
              have hmloc : LocInSpan q lo hi
                  ⟨(locOf (env.getD i .null)).lineno, (locOf (env.getD i .null)).colOffset,
                   (locOf (env.getD j .null)).endLineno, (locOf (env.getD j .null)).endColOffset⟩ := by
                rw [ht1, ht2]
                have hl1 := (hsp1.1 t1 ht1 hnw1).mono_grows hg_pq
                have hl2 := (hsp2.1 t2 ht2 hnw2).mono_grows hg_pq
                exact (hl1.merge hgood hl2 h12).mono_span hlo1 hhi2
              simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at hcall
              generalize hgr : getResizedExprs (env.getD i .null) (env.getD m .null) (env.getD j .null) false q1 = r at hcall
              obtain ⟨res, q2⟩ := r; dsimp only at hcall
              cases res with
              | none =>
                injection hcall with _ hq; subst hq
                unfold getResizedExprs at hgr
                have herr := resizedLoop_none_sets_err _ _ hgr
                rw [hnoerr] at herr; cases herr
              | some xs =>
                injection hcall with hv hq; subst hv hq
                have hraw_val : ∀ x ∈ seqOf (env.getD m .null), ValidAst (.expr .Load) x := by
                  rcases subSort_sound hcond.1.2 (henv.var_valSat m) with hnull | ⟨ms, hms, hmsv⟩
                  · rw [hnull]; intro _ hx; cases hx
                  · rw [hms]; exact hmsv
                have hraw_ord : OrderedConsts q1 lo hi ((seqOf (env.getD m .null)).flatMap flatStrElems) := by
                  rcases subSort_sound hcond.1.2 (henv.var_valSat m) with hnull | ⟨ms, hms, _⟩
                  · rw [hnull]; exact OrderedConsts.nil q1 lo hi
                  · have hmo := (henv.var_ordInv (i := m) hcond.1.1.1.2).mono_grows hst_list.grows.toks
                    rw [hms] at hmo ⊢; exact hmo ms rfl
                obtain ⟨hxv, hxo⟩ := getResizedExprs_valid hgr hnoerr hraw_val hraw_ord
                rw [mkAt_joinedStr]
                exact ⟨⟨.joinedTemplateStr (Or.inl rfl) hmloc.1 hxv,
                  Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨_, _, rfl⟩))))⟩,
                  fun _ => LocSpanInv.of_joinedStr hxo⟩
            · rename_i hcond
              exact ⟨trivial, fun hsp => by simp only [aeSpanSafe] at hsp; exact absurd hsp hcond⟩
          | cons _ _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
        | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
      | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
    | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
  case template_str =>
    unfold callHelper at hcall
    cases args with
    | cons a0 r0 =>
      cases a0 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
      cases r0 with
      | cons a1 r1 =>
        cases a1 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
        cases r1 with
        | cons a2 r2 =>
          cases a2 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
          cases r2 with
          | nil =>
            rename_i i m j
            unfold inferCall; dsimp only
            obtain ⟨_, _, hev0, _⟩ := argEval 0 (by simp)
            obtain ⟨_, _, hev1, _⟩ := argEval 1 (by simp)
            obtain ⟨_, _, hev2, _⟩ := argEval 2 (by simp)
            have hv0 : vs.getD 0 .null = env.getD i .null := by injection hev0 with h _; exact h.symm
            have hv1 : vs.getD 1 .null = env.getD m .null := by injection hev1 with h _; exact h.symm
            have hv2 : vs.getD 2 .null = env.getD j .null := by injection hev2 with h _; exact h.symm
            rw [hv0, hv1, hv2] at hcall
            split
            · rename_i hcond; simp only [Bool.and_eq_true, decide_eq_true_eq] at hcond
              obtain ⟨t1, ht1, hnw1, _⟩ := subSort_sound hcond.1.1.2 (henv.var_valSat i)
              obtain ⟨t2, ht2, hnw2, _⟩ := subSort_sound hcond.2 (henv.var_valSat j)
              have hj_lt : j < env.size := Nat.lt_of_not_le fun hge => by
                have : env.getD j .null = .null := by simp [Array.getD, Nat.not_lt.mpr hge]
                rw [this] at ht2; cases ht2
              obtain ⟨lo1, hi1, lo2, hi2, hlo1, h12, hhi2, hsp1, hsp2⟩ := henv.var_pair_spans hcond.1.1.1.1 hj_lt
              have hmloc : LocInSpan q lo hi
                  ⟨(locOf (env.getD i .null)).lineno, (locOf (env.getD i .null)).colOffset,
                   (locOf (env.getD j .null)).endLineno, (locOf (env.getD j .null)).endColOffset⟩ := by
                rw [ht1, ht2]
                have hl1 := (hsp1.1 t1 ht1 hnw1).mono_grows hg_pq
                have hl2 := (hsp2.1 t2 ht2 hnw2).mono_grows hg_pq
                exact (hl1.merge hgood hl2 h12).mono_span hlo1 hhi2
              simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at hcall
              generalize hgr : getResizedExprs (env.getD i .null) (env.getD m .null) (env.getD j .null) true q1 = r at hcall
              obtain ⟨res, q2⟩ := r; dsimp only at hcall
              cases res with
              | none =>
                injection hcall with _ hq; subst hq
                unfold getResizedExprs at hgr
                have herr := resizedLoop_none_sets_err _ _ hgr
                rw [hnoerr] at herr; cases herr
              | some xs =>
                injection hcall with hv hq; subst hv hq
                have hraw_val : ∀ x ∈ seqOf (env.getD m .null), ValidAst (.expr .Load) x := by
                  rcases subSort_sound hcond.1.2 (henv.var_valSat m) with hnull | ⟨ms, hms, hmsv⟩
                  · rw [hnull]; intro _ hx; cases hx
                  · rw [hms]; exact hmsv
                have hraw_ord : OrderedConsts q1 lo hi ((seqOf (env.getD m .null)).flatMap flatStrElems) := by
                  rcases subSort_sound hcond.1.2 (henv.var_valSat m) with hnull | ⟨ms, hms, _⟩
                  · rw [hnull]; exact OrderedConsts.nil q1 lo hi
                  · have hmo := (henv.var_ordInv (i := m) hcond.1.1.1.2).mono_grows hst_list.grows.toks
                    rw [hms] at hmo ⊢; exact hmo ms rfl
                obtain ⟨hxv, hxo⟩ := getResizedExprs_valid hgr hnoerr hraw_val hraw_ord
                rw [mkAt_templateStr]
                exact ⟨⟨.joinedTemplateStr (Or.inr rfl) hmloc.1 hxv,
                  Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨_, _, rfl⟩))))⟩,
                  fun _ => LocSpanInv.of_templateStr hxo⟩
            · rename_i hcond
              exact ⟨trivial, fun hsp => by simp only [aeSpanSafe] at hsp; exact absurd hsp hcond⟩
          | cons _ _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
        | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
      | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
    | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
  case concatenate_strings =>
    unfold callHelper at hcall; dsimp only at hcall
    cases args with
    | cons a0 r0 =>
      cases a0 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
      cases r0 with
      | cons a1 r1 =>
        cases a1 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
        cases r1 with
        | cons a2 r2 =>
          cases a2 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
          cases r2 with
          | cons a3 r3 =>
            cases a3 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
            cases r3 with
            | cons a4 r4 =>
              cases a4 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
              cases r4 with
              | nil =>
                rename_i m
                unfold inferCall; dsimp only
                obtain ⟨_, _, hev0, _⟩ := argEval 0 (by simp)
                obtain ⟨_, _, hev1, _⟩ := argEval 1 (by simp)
                obtain ⟨_, _, hev2, _⟩ := argEval 2 (by simp)
                obtain ⟨_, _, hev3, _⟩ := argEval 3 (by simp)
                obtain ⟨_, _, hev4, _⟩ := argEval 4 (by simp)
                have hv0 : vs.getD 0 .null = env.getD m .null := by injection hev0 with h _; exact h.symm
                have hv1 : vs.getD 1 .null = .int ex.startLine := by injection hev1 with h _; exact h.symm
                have hv2 : vs.getD 2 .null = .int ex.startCol := by injection hev2 with h _; exact h.symm
                have hv3 : vs.getD 3 .null = .int ex.endLine := by injection hev3 with h _; exact h.symm
                have hv4 : vs.getD 4 .null = .int ex.endCol := by injection hev4 with h _; exact h.symm
                rw [hv0, hv1, hv2, hv3, hv4] at hcall
                split
                · rename_i hcond; simp only [Bool.and_eq_true] at hcond
                  obtain ⟨xs, hxs_eq, hne, hxs⟩ := subSort_sound hcond.2 (henv.var_valSat m)
                  have hord : OrderedConsts q1 lo hi ((seqOf (env.getD m .null)).flatMap flatStrElems) := by
                    have hmo := (henv.var_ordInv (i := m) hcond.1.2).mono_grows hst_list.grows.toks
                    rw [hxs_eq] at hmo ⊢; exact hmo xs rfl
                  have hres := concatenateStrings_valid hcall hnoerr
                    ((hex hcond.1.1).mono_grows hst_list.grows.toks) (by rw [hxs_eq]; exact hne)
                    (by rw [hxs_eq]; exact hxs) hord
                  exact ⟨hres.1, fun _ => hres.2⟩
                · rename_i hcond
                  exact ⟨trivial, fun hsp => by simp only [aeSpanSafe] at hsp; exact absurd hsp hcond⟩
              | cons _ _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
            | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
          | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
        | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
      | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
    | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
  case concatenate_tstrings =>
    unfold callHelper at hcall; injection hcall with hv hq; subst hv hq
    cases args with
    | cons a0 r0 =>
      cases a0 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
      cases r0 with
      | cons a1 r1 =>
        cases a1 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
        cases r1 with
        | cons a2 r2 =>
          cases a2 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
          cases r2 with
          | cons a3 r3 =>
            cases a3 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
            cases r3 with
            | cons a4 r4 =>
              cases a4 <;> try (constructor; { simp [inferCall, ValSat] }; { intro hsp; simp [aeSpanSafe] at hsp })
              cases r4 with
              | nil =>
                rename_i m
                unfold inferCall; dsimp only
                obtain ⟨_, _, hev0, _⟩ := argEval 0 (by simp)
                obtain ⟨_, _, hev1, _⟩ := argEval 1 (by simp)
                obtain ⟨_, _, hev2, _⟩ := argEval 2 (by simp)
                obtain ⟨_, _, hev3, _⟩ := argEval 3 (by simp)
                obtain ⟨_, _, hev4, _⟩ := argEval 4 (by simp)
                have hv0 : vs.getD 0 .null = env.getD m .null := by injection hev0 with h _; exact h.symm
                have hv1 : vs.getD 1 .null = .int ex.startLine := by injection hev1 with h _; exact h.symm
                have hv2 : vs.getD 2 .null = .int ex.startCol := by injection hev2 with h _; exact h.symm
                have hv3 : vs.getD 3 .null = .int ex.endLine := by injection hev3 with h _; exact h.symm
                have hv4 : vs.getD 4 .null = .int ex.endCol := by injection hev4 with h _; exact h.symm
                rw [hv0, hv1, hv2, hv3, hv4]
                split
                · rename_i hcond; simp only [Bool.and_eq_true] at hcond
                  have hval : ∀ x ∈ seqOf (env.getD m .null), ValidAst (.expr .Load) x := by
                    rcases subSort_sound hcond.2 (henv.var_valSat m) with hnull | ⟨xs, hxs_eq, hxs⟩
                    · rw [hnull]; intro _ hx; cases hx
                    · rw [hxs_eq]; exact hxs
                  have hord : OrderedConsts q1 lo hi ((seqOf (env.getD m .null)).flatMap flatStrElems) := by
                    rcases subSort_sound hcond.2 (henv.var_valSat m) with hnull | ⟨xs, hxs_eq, _⟩
                    · rw [hnull]; exact OrderedConsts.nil q1 lo hi
                    · have hmo := (henv.var_ordInv (i := m) hcond.1.2).mono_grows hst_list.grows.toks
                      rw [hxs_eq] at hmo ⊢; exact hmo xs rfl
                  have hres := concatenateTstrings_valid ((hex hcond.1.1).mono_grows hst_list.grows.toks) hval hord
                  exact ⟨hres.1, fun _ => hres.2⟩
                · rename_i hcond
                  exact ⟨trivial, fun hsp => by simp only [aeSpanSafe] at hsp; exact absurd hsp hcond⟩
              | cons _ _ => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
            | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
          | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
        | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
      | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
    | nil => exact ⟨by simp [inferCall, ValSat], fun hsp => by simp [aeSpanSafe] at hsp⟩
  case asdl_seq_GET =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨?_, fun hsp => by simp [aeSpanSafe] at hsp⟩
    unfold inferCall; dsimp only
    split
    · rename_i hc; simp only [Bool.and_eq_true, beq_iff_eq] at hc
      have hlen_ge : 1 < args.length := Nat.lt_of_not_le fun hle => by rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none hle] at hc; cases hc.1
      obtain ⟨_, _, hev1, _⟩ := argEval 1 hlen_ge; rw [hc.1] at hev1
      injection hev1 with h1 _; rw [← h1]
      obtain ⟨xs, hxs_eq, hne, hxs⟩ := valSat_isNonEmptySeq hc.2 (argSat_any 0)
      rw [hxs_eq]
      cases xs with
      | nil => exact absurd rfl hne
      | cons x0 _ => exact hxs x0 (List.mem_cons_self ..)
    · trivial
  -- `.any`-sorted helpers
  case dummy_name =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    exact ⟨trivial, fun _ => LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
  case seq_append_to_end =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    exact ⟨trivial, fun _ => LocSpanInv.of_seq ..⟩
  case seq_first_item =>
    exact ⟨trivial, fun hsp => by simp [aeSpanSafe] at hsp⟩
  case seq_last_item =>
    exact ⟨trivial, fun hsp => by simp [aeSpanSafe] at hsp⟩
  case seq_count_dots =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩
  case get_cmpops =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    exact ⟨trivial, fun _ => LocSpanInv.of_seq ..⟩
  case get_exprs =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    exact ⟨trivial, fun _ => LocSpanInv.of_seq ..⟩
  case get_keys =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    exact ⟨trivial, fun _ => LocSpanInv.of_seq ..⟩
  case get_values =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    exact ⟨trivial, fun _ => LocSpanInv.of_seq ..⟩
  case get_pattern_keys =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    exact ⟨trivial, fun _ => LocSpanInv.of_seq ..⟩
  case get_patterns =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    exact ⟨trivial, fun _ => LocSpanInv.of_seq ..⟩
  case augoperator =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    exact ⟨trivial, fun _ => LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
  case NEW_TYPE_COMMENT =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    refine ⟨trivial, fun _ => ?_⟩
    unfold typeCommentOf; cases vs.getD 0 .null <;> first | exact LocSpanInv.null .. | exact LocSpanInv.of_str ..
  case check_barry_as_flufl =>
    unfold callHelper at hcall
    exact ⟨trivial, fun _ => checkBarry_locSpanInv hcall⟩
  case check_legacy_stmt =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩
  case raise_error_for_missing_comma =>
    unfold callHelper at hcall
    exact ⟨trivial, fun _ => raiseErrorForMissingComma_locSpanInv hcall⟩
  case tokens_are_adjacent =>
    unfold callHelper at hcall; dsimp only at hcall
    refine ⟨trivial, fun _ => ?_⟩
    generalize vs.getD 0 .null = a0 at hcall
    generalize vs.getD 1 .null = a1 at hcall
    cases a0 <;> cases a1 <;> (injection hcall with hv _; subst hv; exact LocSpanInv.of_int ..)
  case get_expr_name =>
    unfold callHelper at hcall; dsimp only at hcall
    refine ⟨trivial, fun _ => ?_⟩
    generalize exprName (vs.getD 0 .null) = en at hcall
    cases en with
    | some _ => injection hcall with hv _; subst hv; exact LocSpanInv.of_str ..
    | none =>
      simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at hcall
      generalize setErr _ q1 = r at hcall
      obtain ⟨_, _⟩ := r
      injection hcall with hv _; subst hv; exact LocSpanInv.null ..
  case get_last_comprehension_item =>
    exact ⟨trivial, fun hsp => by simp [aeSpanSafe] at hsp⟩
  case arguments_parsing_error =>
    unfold callHelper at hcall
    exact ⟨trivial, fun _ => argumentsParsingError_locSpanInv hcall⟩
  case nonparen_genexp_in_call =>
    unfold callHelper at hcall
    exact ⟨trivial, fun _ => nonparenGenexp_locSpanInv hcall⟩
  case interactive_exit =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    exact ⟨trivial, fun _ => LocSpanInv.null ..⟩
  case PyErr_Occurred =>
    unfold callHelper at hcall
    simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
      pure, StateT.pure, id_bind, id_pure] at hcall
    injection hcall with hv _; subst hv
    exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩
  case asdl_seq_LEN =>
    unfold callHelper at hcall; injection hcall with hv _; subst hv
    exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩
  case PyBytes_AS_STRING =>
    exact ⟨trivial, fun hsp => by simp [aeSpanSafe] at hsp⟩
  case RAISE_SYNTAX_ERROR_INVALID_TARGET =>
    unfold callHelper at hcall; dsimp only at hcall
    refine ⟨trivial, fun _ => ?_⟩
    generalize invalidTarget _ 100000 _ = it at hcall
    cases it with
    | null =>
      simp only [pure, StateT.pure, id_pure] at hcall
      injection hcall with hv _; subst hv; exact LocSpanInv.null ..
    | _ =>
      simp only [bind, pure] at hcall
      exact False.elim (bind_pure_err hcall (raiseRange_sets_err "SyntaxError" _ _ _ q1) hnoerr)

/-! ### Mutual soundness of `inferAE` and `inferList` -/

private theorem truth_ne_null {v : Ast} (h : truth v = true) : v ≠ .null := by
  intro hn; rw [hn] at h; cases h

mutual
  theorem inferAE_sound {lo hi : Nat} {env : Array Ast} {ex : Extra}
      {ords : List Bool} {extraOk isDebugFmt : Bool} :
      ∀ (ae : AE) {p q : PS} {sorts : List PegSort} {v : Ast},
        evalA env ex ae p = (v, q) →
        TokStreamInv p → GoodTokens q → q.tok.err = none →
        EnvSpans p lo hi env sorts ords →
        ExtraOk p lo hi ex extraOk →
        (isDebugFmt = true → DebugFmtItems p lo hi ex env) →
        ValSat (inferAE sorts ords extraOk isDebugFmt ae) v ∧
        (aeSpanSafe sorts ords extraOk isDebugFmt ae = true → LocSpanInv q lo hi v)
    | .var i, p, q, sorts, v, heval, _, _, _, henv, _, _ => by
      injection heval with hv hq; subst hv hq
      exact ⟨henv.var_valSat i, fun _ => henv.var_locInv i⟩
    | .null, p, q, _, v, heval, _, _, _, _, _, _ => by
      injection heval with hv hq; subst hv hq
      exact ⟨Or.inl rfl, fun _ => LocSpanInv.null ..⟩
    | .extra0, p, q, _, v, heval, _, _, _, _, _, _ => by
      injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩
    | .extra1, p, q, _, v, heval, _, _, _, _, _, _ => by
      injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩
    | .extra2, p, q, _, v, heval, _, _, _, _, _, _ => by
      injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩
    | .extra3, p, q, _, v, heval, _, _, _, _, _, _ => by
      injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩
    | .lastTok, _, _, _, _, _, _, _, _, _, _, _ =>
      ⟨trivial, fun hsp => by simp [aeSpanSafe] at hsp⟩
    | .tokState, p, q, _, v, heval, _, _, _, _, _, _ => by
      injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.null ..⟩
    | .pyNone, p, q, _, v, heval, _, _, _, _, _, _ => by
      injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.of_const ..⟩
    | .pyTrue, p, q, _, v, heval, _, _, _, _, _, _ => by
      injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.of_const ..⟩
    | .pyFalse, p, q, _, v, heval, _, _, _, _, _, _ => by
      injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.of_const ..⟩
    | .pyEllipsis, p, q, _, v, heval, _, _, _, _, _, _ => by
      injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.of_const ..⟩
    | .int _, p, q, _, v, heval, _, _, _, _, _, _ => by
      injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩
    | .str _, p, q, _, v, heval, _, _, _, _, _, _ => by
      injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.of_str ..⟩
    | .ctor c, p, q, _, v, heval, _, _, _, _, _, _ => by
      injection heval with hv _; subst hv
      refine ⟨trivial, fun hsp => ?_⟩
      simp only [aeSpanSafe, Bool.and_eq_true, bne_iff_ne] at hsp
      exact LocSpanInv.of_node_other hsp.1.1.1.1 hsp.1.1.1.2 hsp.1.1.2 hsp.1.2 hsp.2
    | .mk c args, p, q, sorts, v, heval, hinv, hgood, hnoerr, henv, hex, hdbg => by
      unfold evalA at heval
      simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at heval
      generalize hl : evalA.evalList env ex args p = r at heval
      obtain ⟨vs, q1⟩ := r; dsimp only at heval
      injection heval with hv hq; subst hv hq
      have hargs := inferList_sound args hl hinv hgood hnoerr henv hex hdbg
      exact inferMk_sound hl hinv hgood hnoerr henv hex (fun k hk => (hargs k hk).1)
    | .call h args, p, q, sorts, v, heval, hinv, hgood, hnoerr, henv, hex, hdbg => by
      unfold evalA at heval
      simp only [bind, StateT.bind, id_bind] at heval
      generalize hl : evalA.evalList env ex args p = r at heval
      obtain ⟨vs, q1⟩ := r; dsimp only at heval
      have hst_call := frame_callHelper h vs q1; rw [heval] at hst_call
      have hinv_list := invFrame_evalList env ex args p; rw [hl] at hinv_list
      have hinv_call := invFrame_callHelper h vs q1; rw [heval] at hinv_call
      have hinv1 := hinv_list.inv hinv
      have hnoerr1 := err_none_of_invStep hinv1 hinv_call hnoerr
      have hgood1 := hgood.of_tokGrows hst_call.grows.toks
      have hargs := inferList_sound args hl hinv hgood1 hnoerr1 henv hex hdbg
      exact inferCall_sound hl heval hinv hgood hnoerr henv hex hdbg hargs
    | .check e, p, q, sorts, v, heval, hinv, hgood, hnoerr, henv, hex, hdbg => by
      unfold evalA at heval
      simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at heval
      generalize he : evalA env ex e p = r at heval
      obtain ⟨v1, q1⟩ := r; dsimp only at heval
      have hveq : v = v1 ∧ q.tokens = q1.tokens ∧ q.tok = q1.tok := by
        cases v1 with
        | null =>
          simp only [modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, id_bind, id_pure] at heval
          injection heval with hv hq; subst hv hq; exact ⟨rfl, rfl, rfl⟩
        | _ => injection heval with hv hq; subst hv hq; exact ⟨rfl, rfl, rfl⟩
      have hg : TokGrows q1 q := ⟨by simp [PS.fill, hveq.2.1], fun i _ => by simp [PS.tokenAt, hveq.2.1]⟩
      have hgood1 : GoodTokens q1 := hgood.of_tokGrows hg
      have hnoerr1 : q1.tok.err = none := by rw [← hveq.2.2]; exact hnoerr
      have ih := inferAE_sound e he hinv hgood1 hnoerr1 henv hex hdbg
      refine ⟨by rw [hveq.1]; exact ih.1, fun hsp => ?_⟩
      rw [hveq.1]; exact (ih.2 hsp).mono_grows hg
    | .checkNull e, p, q, sorts, v, heval, hinv, hgood, hnoerr, henv, hex, hdbg => by
      unfold evalA at heval
      simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at heval
      generalize he : evalA env ex e p = r at heval
      obtain ⟨v1, q1⟩ := r; dsimp only at heval
      have hveq : v = v1 ∧ q.tokens = q1.tokens ∧ q.tok = q1.tok := by
        cases v1 with
        | null =>
          simp only [get, getThe, MonadStateOf.get, StateT.get,
            bind, StateT.bind, pure, StateT.pure,
            modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, id_bind, id_pure] at heval
          split at heval <;> (injection heval with hv hq; subst hv hq; exact ⟨rfl, rfl, rfl⟩)
        | _ => injection heval with hv hq; subst hv hq; exact ⟨rfl, rfl, rfl⟩
      have hg : TokGrows q1 q := ⟨by simp [PS.fill, hveq.2.1], fun i _ => by simp [PS.tokenAt, hveq.2.1]⟩
      have hgood1 : GoodTokens q1 := hgood.of_tokGrows hg
      have hnoerr1 : q1.tok.err = none := by rw [← hveq.2.2]; exact hnoerr
      have ih := inferAE_sound e he hinv hgood1 hnoerr1 henv hex hdbg
      refine ⟨by rw [hveq.1]; exact ih.1, fun hsp => ?_⟩
      rw [hveq.1]; exact (ih.2 hsp).mono_grows hg
    | .checkVersion ve msge node, p, q, sorts, v, heval, hinv, hgood, hnoerr, henv, hex, hdbg => by
      unfold evalA at heval
      simp only [bind, StateT.bind, pure, id_bind] at heval
      generalize hn : evalA env ex node p = r1 at heval
      obtain ⟨v1, q1⟩ := r1; dsimp only at heval
      cases v1 with
      | null =>
        simp only [modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet,
          StateT.pure, id_bind, id_pure] at heval
        injection heval with hv hq; subst hv hq
        have ih := inferAE_sound node hn hinv hgood hnoerr henv hex hdbg
        exact ⟨ih.1, fun _ => LocSpanInv.null ..⟩
      | _ =>
        simp only [bind, StateT.bind, pure, StateT.pure, get, getThe, MonadStateOf.get, StateT.get,
          id_bind, id_pure] at heval
        generalize hv' : evalA env ex ve q1 = r2 at heval
        obtain ⟨vv, q2⟩ := r2; dsimp only at heval
        generalize hm' : evalA env ex msge q2 = r3 at heval
        obtain ⟨vm, q3⟩ := r3; dsimp only at heval
        have heq_done : q3 = q ∧ evalA env ex node p = (v, q1) := by
          cases vv <;> (
            dsimp only at heval
            simp only [pm_ite_apply, stateT_ite_apply] at heval
            split at heval
            · simp only [modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet,
                StateT.bind, StateT.pure, id_bind, id_pure] at heval
              exact False.elim (bind_pure_err heval (raiseError0_sets_err _ _ _) hnoerr)
            · simp only [StateT.pure, id_pure] at heval
              injection heval with hv hq; subst hv; exact ⟨hq, hn⟩)
        obtain ⟨rfl, hn'⟩ := heq_done
        have hs2 := frame_evalA env ex ve q1; rw [hv'] at hs2
        have hs3 := frame_evalA env ex msge q2; rw [hm'] at hs3
        have hi1 := invFrame_evalA env ex node p; rw [hn'] at hi1
        have hi2 := invFrame_evalA env ex ve q1; rw [hv'] at hi2
        have hi3 := invFrame_evalA env ex msge q2; rw [hm'] at hi3
        have hinv1 := hi1.inv hinv
        have hinv2 := hi2.inv hinv1
        have hnoerr2 := err_none_of_invStep hinv2 hi3 hnoerr
        have hnoerr1 := err_none_of_invStep hinv1 hi2 hnoerr2
        have hg13 : TokGrows q1 q3 := hs2.grows.toks.trans hs3.grows.toks
        have hgood1 := hgood.of_tokGrows hg13
        have ih := inferAE_sound node hn' hinv hgood1 hnoerr1 henv hex hdbg
        exact ⟨ih.1, fun hsp => (ih.2 hsp).mono_grows hg13⟩
    | .field e fn, p, q, sorts, v, heval, hinv, hgood, hnoerr, henv, hex, hdbg => by
      unfold evalA at heval
      simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at heval
      generalize he : evalA env ex e p = r at heval
      obtain ⟨v1, q1⟩ := r; dsimp only at heval
      injection heval with hv hq; subst hv hq
      have ih := (inferAE_sound e he hinv hgood hnoerr henv hex hdbg).1
      refine ⟨?_, fun hsp => by simp [aeSpanSafe] at hsp⟩
      unfold inferAE; dsimp only
      split
      · rename_i hbot; simp only [beq_iff_eq] at hbot; rw [hbot] at ih; exact False.elim ih
      · split
        · rename_i hfn; simp only [beq_iff_eq] at hfn; subst hfn
          split
          · rename_i hsub
            obtain ⟨id, l, rfl, _, hid⟩ := subSort_sound hsub ih
            exact hid
          · split
            · rename_i hsub; simp only [Bool.or_eq_true] at hsub
              rcases hsub with hs | hs
              · obtain ⟨id, l, rfl, _, hid⟩ := subSort_sound hs ih; exact hid
              · obtain ⟨id, l, rfl, _, hid⟩ := subSort_sound hs ih; exact hid
            · trivial
        · split
          · rename_i hfn; simp only [beq_iff_eq] at hfn; subst hfn
            split
            · rename_i hsub
              obtain ⟨as, kws, l, rfl, has, _⟩ := subSort_sound hsub ih
              exact ⟨as, rfl, has⟩
            · trivial
          · split
            · rename_i hfn; simp only [beq_iff_eq] at hfn; subst hfn
              split
              · rename_i hsub
                obtain ⟨as, kws, l, rfl, _, hkws⟩ := subSort_sound hsub ih
                exact ⟨kws, rfl, hkws⟩
              · trivial
            · trivial
    | .attr e an, p, q, sorts, v, heval, hinv, hgood, hnoerr, henv, hex, hdbg => by
      unfold evalA at heval
      simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at heval
      generalize he : evalA env ex e p = r at heval
      obtain ⟨v1, q1⟩ := r; dsimp only at heval
      injection heval with hv hq; subst hv hq
      have ih := (inferAE_sound e he hinv hgood hnoerr henv hex hdbg).1
      refine ⟨?_, fun hsp => by simp [aeSpanSafe] at hsp⟩
      unfold inferAE; dsimp only
      split
      · rename_i han; simp only [beq_iff_eq] at han; subst han
        split
        · rename_i hsub
          obtain ⟨k, val, rfl, hk, _⟩ := subSort_sound hsub ih; exact hk
        · split
          · rename_i hsub
            obtain ⟨k, val, rfl, hk, _⟩ := subSort_sound hsub ih; exact hk
          · trivial
      · split
        · rename_i han; simp only [beq_iff_eq] at han; subst han
          split
          · rename_i hsub
            obtain ⟨k, val, rfl, _, hval⟩ := subSort_sound hsub ih; exact hval
          · trivial
        · trivial
    | .kind _, _, _, _, _, _, _, _, _, _, _, _ =>
      ⟨trivial, fun hsp => by simp [aeSpanSafe] at hsp⟩
    | .and_ a b, p, q, _, v, heval, _, _, _, _, _, _ => by
      unfold evalA at heval
      simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at heval
      generalize evalA env ex a p = r1 at heval
      obtain ⟨va, p1⟩ := r1; dsimp only at heval
      split at heval
      · generalize evalA env ex b p1 = r2 at heval
        obtain ⟨vb, p2⟩ := r2
        injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩
      · injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩
    | .or_ a b, p, q, _, v, heval, _, _, _, _, _, _ => by
      unfold evalA at heval
      simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at heval
      generalize evalA env ex a p = r1 at heval
      obtain ⟨va, p1⟩ := r1; dsimp only at heval
      split at heval
      · injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩
      · generalize evalA env ex b p1 = r2 at heval
        obtain ⟨vb, p2⟩ := r2
        injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩
    | .eq a b, p, q, _, v, heval, _, _, _, _, _, _ => by
      unfold evalA at heval
      simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at heval
      generalize evalA env ex a p = r1 at heval
      obtain ⟨va, p1⟩ := r1; dsimp only at heval
      generalize evalA env ex b p1 = r2 at heval
      obtain ⟨vb, p2⟩ := r2; dsimp only at heval
      injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩
    | .not_ a, p, q, _, v, heval, _, _, _, _, _, _ => by
      unfold evalA at heval
      simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at heval
      generalize evalA env ex a p = r1 at heval
      obtain ⟨va, p1⟩ := r1; dsimp only at heval
      injection heval with hv _; subst hv; exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩
    | .sub a b, p, q, _, v, heval, _, _, _, _, _, _ => by
      unfold evalA at heval
      simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at heval
      generalize evalA env ex a p = r1 at heval
      obtain ⟨va, p1⟩ := r1; dsimp only at heval
      generalize evalA env ex b p1 = r2 at heval
      obtain ⟨vb, p2⟩ := r2; dsimp only at heval
      cases va <;> cases vb <;> (injection heval with hv _; subst hv; first | exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩ | exact ⟨trivial, fun _ => LocSpanInv.null ..⟩)
    | .add a b, p, q, _, v, heval, _, _, _, _, _, _ => by
      unfold evalA at heval
      simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at heval
      generalize evalA env ex a p = r1 at heval
      obtain ⟨va, p1⟩ := r1; dsimp only at heval
      generalize evalA env ex b p1 = r2 at heval
      obtain ⟨vb, p2⟩ := r2; dsimp only at heval
      cases va <;> cases vb <;> (injection heval with hv _; subst hv; first | exact ⟨trivial, fun _ => LocSpanInv.of_int ..⟩ | exact ⟨trivial, fun _ => LocSpanInv.null ..⟩)
    | .ite c t e, p, q, sorts, v, heval, hinv, hgood, hnoerr, henv, hex, hdbg => by
      -- Generic `ite` soundness helper (reused for every non-`r72`, non-`.var` arm)
      have hgen : ValSat (joinTwo (inferAE sorts ords extraOk isDebugFmt t) (inferAE sorts ords extraOk isDebugFmt e)) v ∧
          ((aeSpanSafe sorts ords extraOk isDebugFmt t && aeSpanSafe sorts ords extraOk isDebugFmt e) = true →
            LocSpanInv q lo hi v) := by
        unfold evalA at heval
        simp only [bind, StateT.bind, id_bind] at heval
        generalize hc : evalA env ex c p = r1 at heval
        obtain ⟨vc, p1⟩ := r1; dsimp only at heval
        have hs1 := frame_evalA env ex c p; rw [hc] at hs1
        have hi1 := invFrame_evalA env ex c p; rw [hc] at hi1
        have hinv1 := hi1.inv hinv
        have henv1 := henv.mono_grows hs1.grows.toks
        have hex1 := hex.mono_grows hs1.grows.toks
        have hdbg1 : isDebugFmt = true → DebugFmtItems p1 lo hi ex env :=
          fun h => (hdbg h).mono_grows hs1.grows.toks
        split at heval
        · have ih := inferAE_sound t heval hinv1 hgood hnoerr henv1 hex1 hdbg1
          exact ⟨joinTwo_sound_left ih.1, fun hsp => ih.2 (Bool.and_eq_true _ _ |>.mp hsp).1⟩
        · have ih := inferAE_sound e heval hinv1 hgood hnoerr henv1 hex1 hdbg1
          exact ⟨joinTwo_sound_right ih.1, fun hsp => ih.2 (Bool.and_eq_true _ _ |>.mp hsp).2⟩
      cases c with
      | var i =>
        unfold evalA at heval
        simp only [evalA, bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at heval
        unfold inferAE aeSpanSafe; dsimp only
        split at heval
        · rename_i htr
          have hnn := truth_ne_null htr
          have henv' := henv.set_unwrapOpt hnn
          have ih := inferAE_sound t heval hinv hgood hnoerr henv' hex hdbg
          exact ⟨joinTwo_sound_left ih.1, fun hsp => ih.2 (Bool.and_eq_true _ _ |>.mp hsp).1⟩
        · have ih := inferAE_sound e heval hinv hgood hnoerr henv hex hdbg
          exact ⟨joinTwo_sound_right ih.1, fun hsp => ih.2 (Bool.and_eq_true _ _ |>.mp hsp).2⟩
      | eq c1 c2 =>
        -- Check whether `(eq c1 c2, t, e)` is the special `r72` MatchOr pattern
        cases c1 with
        | call h1 as1 =>
          cases h1 with
          | asdl_seq_LEN =>
            cases as1 with
            | cons a10 r10 =>
              cases a10 with
              | var i =>
                cases r10 with
                | cons _ _ => exact hgen
                | nil =>
                  cases c2 with
                  | int n =>
                    by_cases hn1 : n = 1
                    · subst hn1
                      cases t with
                      | call h2 as2 =>
                        cases h2 with
                        | asdl_seq_GET =>
                          cases as2 with
                          | nil => exact hgen
                          | cons a20 r20 =>
                            cases a20 with
                            | var i' =>
                              cases r20 with
                              | nil => exact hgen
                              | cons a21 r21 =>
                                cases a21 with
                                | int n2 =>
                                  by_cases hn2 : n2 = 0
                                  · subst hn2
                                    cases r21 with
                                    | cons _ _ => exact hgen
                                    | nil =>
                                      cases e with
                                      | mk ce ase =>
                                        cases ce with
                                        | MatchOr =>
                                          cases ase with
                                          | cons ae0 re0 =>
                                            cases ae0 with
                                            | var i'' =>
                                              cases re0 with
                                              | cons ae1 re1 =>
                                                cases ae1 with
                                                | extra0 =>
                                                  cases re1 with
                                                  | cons ae2 re2 =>
                                                    cases ae2 with
                                                    | extra1 =>
                                                      cases re2 with
                                                      | cons ae3 re3 =>
                                                        cases ae3 with
                                                        | extra2 =>
                                                          cases re3 with
                                                          | cons ae4 re4 =>
                                                            cases ae4 with
                                                            | extra3 =>
                                                              cases re4 with
                                                              | cons _ _ => exact hgen
                                                              | nil =>
                                                                have hif : inferAE sorts ords extraOk isDebugFmt
                                                                    (.ite (.eq (.call .asdl_seq_LEN [.var i]) (.int 1))
                                                                      (.call .asdl_seq_GET [.var i', .int 0])
                                                                      (.mk .MatchOr [.var i'', .extra0, .extra1, .extra2, .extra3])) =
                                                                  (if i == i' && i == i'' && extraOk && subSort (sorts.getD i (.opt .bot)) (.neSeq .patFalse)
                                                                   then .patFalse else .any) := rfl
                                                                have hsp_eq : aeSpanSafe sorts ords extraOk isDebugFmt
                                                                    (.ite (.eq (.call .asdl_seq_LEN [.var i]) (.int 1))
                                                                      (.call .asdl_seq_GET [.var i', .int 0])
                                                                      (.mk .MatchOr [.var i'', .extra0, .extra1, .extra2, .extra3])) =
                                                                  (i == i' && i == i'' && extraOk && subSort (sorts.getD i (.opt .bot)) (.neSeq .patFalse)) := rfl
                                                                rw [hif, hsp_eq]
                                                                split
                                                                · rename_i hcond
                                                                  simp only [Bool.and_eq_true, beq_iff_eq] at hcond
                                                                  obtain ⟨⟨⟨rfl, rfl⟩, hok⟩, hsub⟩ := hcond
                                                                  obtain ⟨xs, hxs_eq, hne, hxs⟩ := subSort_sound hsub (henv.var_valSat i)
                                                                  unfold evalA at heval
                                                                  simp only [evalA, evalA.evalList, bind, StateT.bind, pure, StateT.pure, id_bind, id_pure,
                                                                    callHelper, List.getD, List.getElem?_cons_zero, Option.getD_some, hxs_eq, seqOf] at heval
                                                                  by_cases hlen1 : xs.length = 1
                                                                  · rw [hlen1] at heval
                                                                    have htr : truth (Ast.int (if (Ast.int ↑(1 : Nat) == Ast.int 1) = true then 1 else 0)) = true := by decide
                                                                    simp only [htr, ↓reduceIte, Int.toNat_zero] at heval
                                                                    injection heval with hv hq; subst hv hq
                                                                    cases xs with
                                                                    | nil => exact absurd rfl hne
                                                                    | cons p0 _ =>
                                                                      have hp0 := hxs p0 (List.mem_cons_self ..)
                                                                      exact ⟨hp0, fun _ => LocSpanInv.of_pat hp0⟩
                                                                  · have hbeq : (Ast.int (xs.length : Int) == Ast.int 1) = false := by
                                                                      change ((xs.length : Int) == (1 : Int)) = false
                                                                      simp only [beq_eq_false_iff_ne]; omega
                                                                    have htr : truth (Ast.int (if (Ast.int (xs.length : Int) == Ast.int 1) = true then 1 else 0)) = false := by
                                                                      rw [hbeq]; rfl
                                                                    simp only [htr, Bool.false_eq_true, ↓reduceIte] at heval
                                                                    injection heval with hv hq; subst hv hq
                                                                    have hmk : mkAst .MatchOr [.seq xs, .int ex.startLine, .int ex.startCol, .int ex.endLine, .int ex.endCol] =
                                                                        .node .MatchOr [.seq xs] (some ⟨ex.startLine, ex.startCol, ex.endLine, ex.endCol⟩) := by
                                                                      have hc : Ctor.fields .MatchOr = [fld "patterns" .pattern_ .seq] := rfl
                                                                      unfold mkAst; rw [hc]
                                                                      dsimp only [fld, List.length, List.drop]
                                                                      rw [normFields_cons_seq]; rfl
                                                                    rw [hmk]
                                                                    have hge2 : xs.length ≥ 2 := by
                                                                      cases xs with
                                                                      | nil => exact absurd rfl hne
                                                                      | cons _ r => cases r with | nil => exact absurd rfl hlen1 | cons _ _ => simp
                                                                    exact ⟨.matchOrPat (hex hok).1 hge2 hxs,
                                                                      fun _ => LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
                                                                · rename_i hcond
                                                                  exact ⟨trivial, fun hsp => absurd hsp hcond⟩
                                                            | _ => exact hgen
                                                          | nil => exact hgen
                                                        | _ => exact hgen
                                                      | nil => exact hgen
                                                    | _ => exact hgen
                                                  | nil => exact hgen
                                                | _ => exact hgen
                                              | nil => exact hgen
                                            | _ => exact hgen
                                          | nil => exact hgen
                                        | _ => exact hgen
                                      | _ => exact hgen
                                  · simpa [inferAE, aeSpanSafe, hn2] using hgen
                                | _ => exact hgen
                            | _ => exact hgen
                        | _ => exact hgen
                      | _ => exact hgen
                    · simpa [inferAE, aeSpanSafe, hn1] using hgen
                  | _ => exact hgen
              | _ => exact hgen
            | nil => exact hgen
          | _ => exact hgen
        | _ => exact hgen
      | _ => exact hgen

  theorem inferList_sound {lo hi : Nat} {env : Array Ast} {ex : Extra}
      {ords : List Bool} {extraOk isDebugFmt : Bool} :
      ∀ (args : List AE) {p q : PS} {sorts : List PegSort} {vs : List Ast},
        evalA.evalList env ex args p = (vs, q) →
        TokStreamInv p → GoodTokens q → q.tok.err = none →
        EnvSpans p lo hi env sorts ords →
        ExtraOk p lo hi ex extraOk →
        (isDebugFmt = true → DebugFmtItems p lo hi ex env) →
        ∀ (k : Nat), k < args.length →
          ValSat (inferAE sorts ords extraOk isDebugFmt (args.getD k .null)) (vs.getD k .null) ∧
          (aeSpanSafe sorts ords extraOk isDebugFmt (args.getD k .null) = true → LocSpanInv q lo hi (vs.getD k .null))
    | [], _, _, _, _, _, _, _, _, _, _, _, _, hk => by cases hk
    | a :: rest, p, q, sorts, vs, heval, hinv, hgood, hnoerr, henv, hex, hdbg, k, hk => by
      unfold evalA.evalList at heval
      simp only [bind, StateT.bind, pure, StateT.pure, id_bind, id_pure] at heval
      generalize ha : evalA env ex a p = r1 at heval
      obtain ⟨v0, p1⟩ := r1; dsimp only at heval
      generalize hr : evalA.evalList env ex rest p1 = r2 at heval
      obtain ⟨vs', q'⟩ := r2; dsimp only at heval
      injection heval with hvs hq; subst hvs hq
      have hs1 := frame_evalA env ex a p; rw [ha] at hs1
      have hs2 := frame_evalList env ex rest p1; rw [hr] at hs2
      have hi1 := invFrame_evalA env ex a p; rw [ha] at hi1
      have hi2 := invFrame_evalList env ex rest p1; rw [hr] at hi2
      have hinv1 := hi1.inv hinv
      have hnoerr1 := err_none_of_invStep hinv1 hi2 hnoerr
      have hgood1 := hgood.of_tokGrows hs2.grows.toks
      cases k with
      | zero =>
        have ih := inferAE_sound a ha hinv hgood1 hnoerr1 henv hex hdbg
        exact ⟨ih.1, fun hsp => (ih.2 hsp).mono_grows hs2.grows.toks⟩
      | succ k' =>
        have henv1 := henv.mono_grows hs1.grows.toks
        have hex1 := hex.mono_grows hs1.grows.toks
        have hdbg1 : isDebugFmt = true → DebugFmtItems p1 lo hi ex env :=
          fun h => (hdbg h).mono_grows hs1.grows.toks
        exact inferList_sound rest hr hinv1 hgood hnoerr henv1 hex1 hdbg1 k' (by simp at hk; omega)
end

end PyLean.PyGrammar.Peg
