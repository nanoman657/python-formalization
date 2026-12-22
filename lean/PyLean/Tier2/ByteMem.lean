import PyLean.Registry

/-!
PyLean.Tier2.ByteMem — Gap 8 Part A (CompCert-Style Block-Offset Byte Memory).

Models physical byte-addressed memory with fresh block allocation, deallocation,
bounds/validity checks, little-endian 64-bit `BitVec 64` encode/decode, and
non-aliasing frame theorems (`load64_store64_same`, `disjoint_block`,
`disjoint_range`, `alloc_fresh_disjoint`, `free_invalidates`).
Uses `BitVec.eq_of_toNat_eq` + base-256 arithmetic (`omega`), never `bv_decide`.
-/

namespace PyLean.Tier2.ByteMem

open PyLean.Registry

abbrev Byte := UInt8
abbrev BlockId := Nat

structure ByteBlock where
  size : Nat
  alive : Bool
  bytes : Nat → Byte

structure Mem where
  nextBlock : BlockId
  blocks : BlockId → ByteBlock

def Mem.empty : Mem :=
  { nextBlock := 1
    blocks := fun _ => { size := 0, alive := false, bytes := fun _ => 0 } }

def ValidAccess (m : Mem) (b : BlockId) (off len : Nat) : Prop :=
  (m.blocks b).alive = true ∧ off + len ≤ (m.blocks b).size

def Mem.alloc (m : Mem) (sz : Nat) : BlockId × Mem :=
  let b := m.nextBlock
  let blk : ByteBlock := { size := sz, alive := true, bytes := fun _ => 0 }
  (b, { nextBlock := b + 1
        blocks := fun b' => if b' = b then blk else m.blocks b' })

def Mem.free (m : Mem) (b : BlockId) : Mem :=
  { m with blocks := fun b' =>
      if b' = b then { m.blocks b with alive := false } else m.blocks b' }

def Mem.loadByte (m : Mem) (b : BlockId) (off : Nat) : Option Byte :=
  if (m.blocks b).alive ∧ off < (m.blocks b).size then
    some ((m.blocks b).bytes off)
  else none

def Mem.storeByte (m : Mem) (b : BlockId) (off : Nat) (v : Byte) : Option Mem :=
  if (m.blocks b).alive ∧ off < (m.blocks b).size then
    let blk := m.blocks b
    let blk' : ByteBlock := { blk with bytes := fun i => if i = off then v else blk.bytes i }
    some { m with blocks := fun b' => if b' = b then blk' else m.blocks b' }
  else none

/-! ### Little-Endian `BitVec 64` Encoding / Decoding -/

def encodeBV64 (w : BitVec 64) (i : Nat) : Byte :=
  UInt8.ofNat ((w.toNat >>> (8 * i)) % 256)

def decodeBV64 (bs : Nat → Byte) (off : Nat) : BitVec 64 :=
  BitVec.ofNat 64 (
    (bs off).toNat +
    (bs (off + 1)).toNat * 256 +
    (bs (off + 2)).toNat * 65536 +
    (bs (off + 3)).toNat * 16777216 +
    (bs (off + 4)).toNat * 4294967296 +
    (bs (off + 5)).toNat * 1099511627776 +
    (bs (off + 6)).toNat * 281474976710656 +
    (bs (off + 7)).toNat * 72057594037927936)

theorem encodeBV64_toNat (w : BitVec 64) (i : Nat) :
    (encodeBV64 w i).toNat = (w.toNat / (256 ^ i)) % 256 := by
  simp only [encodeBV64, UInt8.toNat_ofNat', Nat.mod_mod, Nat.shiftRight_eq_div_pow]
  have hp : 2 ^ (8 * i) = 256 ^ i := by
    rw [Nat.pow_mul]
  rw [hp]

theorem decodeBV64_encodeBV64 (w : BitVec 64) :
    decodeBV64 (fun i => encodeBV64 w i) 0 = w := by
  apply BitVec.eq_of_toNat_eq
  simp only [decodeBV64, BitVec.toNat_ofNat, encodeBV64_toNat]
  have hlt : w.toNat < 2 ^ 64 := w.isLt
  have hmod :
      ((w.toNat / 256 ^ 0) % 256 +
       (w.toNat / 256 ^ 1) % 256 * 256 +
       (w.toNat / 256 ^ 2) % 256 * 65536 +
       (w.toNat / 256 ^ 3) % 256 * 16777216 +
       (w.toNat / 256 ^ 4) % 256 * 4294967296 +
       (w.toNat / 256 ^ 5) % 256 * 1099511627776 +
       (w.toNat / 256 ^ 6) % 256 * 281474976710656 +
       (w.toNat / 256 ^ 7) % 256 * 72057594037927936) = w.toNat := by
    omega
  rw [hmod]
  exact Nat.mod_eq_of_lt hlt

/-! ### 64-bit Little-Endian Memory Load / Store -/

def Mem.load64 (m : Mem) (b : BlockId) (off : Nat) : Option (BitVec 64) :=
  if (m.blocks b).alive ∧ off + 8 ≤ (m.blocks b).size then
    some (decodeBV64 (m.blocks b).bytes off)
  else none

def Mem.store64 (m : Mem) (b : BlockId) (off : Nat) (w : BitVec 64) : Option Mem :=
  if (m.blocks b).alive ∧ off + 8 ≤ (m.blocks b).size then
    let blk := m.blocks b
    let blk' : ByteBlock := {
      blk with bytes := fun i =>
        if off ≤ i ∧ i < off + 8 then encodeBV64 w (i - off) else blk.bytes i
    }
    some { m with blocks := fun b' => if b' = b then blk' else m.blocks b' }
  else none

theorem load64_store64_same (m m' : Mem) (b : BlockId) (off : Nat) (w : BitVec 64)
    (hs : m.store64 b off w = some m') :
    m'.load64 b off = some w := by
  simp only [Mem.store64] at hs
  split at hs
  · rename_i hv
    simp only [Option.some.injEq] at hs
    subst hs
    simp only [Mem.load64, if_pos rfl, hv, and_self, ↓reduceIte, Option.some.injEq]
    have hfun : ∀ k, k < 8 →
        (if off ≤ off + k ∧ off + k < off + 8 then encodeBV64 w (off + k - off) else (m.blocks b).bytes (off + k)) =
        encodeBV64 w k := by
      intro k hk
      rw [if_pos ⟨by omega, by omega⟩]
      congr 1; omega
    simp only [decodeBV64]
    have h0 := hfun 0 (by omega)
    have h1 := hfun 1 (by omega)
    have h2 := hfun 2 (by omega)
    have h3 := hfun 3 (by omega)
    have h4 := hfun 4 (by omega)
    have h5 := hfun 5 (by omega)
    have h6 := hfun 6 (by omega)
    have h7 := hfun 7 (by omega)
    simp only [Nat.add_zero] at h0
    rw [h0, h1, h2, h3, h4, h5, h6, h7]
    exact decodeBV64_encodeBV64 w
  · cases hs

theorem load64_store64_disjoint_block (m m' : Mem) (b1 b2 : BlockId) (off1 off2 : Nat)
    (w : BitVec 64) (hne : b1 ≠ b2) (hs : m.store64 b1 off1 w = some m') :
    m'.load64 b2 off2 = m.load64 b2 off2 := by
  simp only [Mem.store64] at hs
  split at hs
  · simp only [Option.some.injEq] at hs
    subst hs
    simp only [Mem.load64, if_neg hne.symm]
  · cases hs

theorem load64_store64_disjoint_range (m m' : Mem) (b : BlockId) (off1 off2 : Nat)
    (w : BitVec 64) (hdisj : off1 + 8 ≤ off2 ∨ off2 + 8 ≤ off1)
    (hs : m.store64 b off1 w = some m') :
    m'.load64 b off2 = m.load64 b off2 := by
  simp only [Mem.store64] at hs
  split at hs
  · simp only [Option.some.injEq] at hs
    subst hs
    simp only [Mem.load64, if_pos rfl]
    split
    · simp only [Option.some.injEq, decodeBV64]
      have hout : ∀ k, k < 8 →
          ¬(off1 ≤ off2 + k ∧ off2 + k < off1 + 8) := by
        intro k hk; omega
      have h0 := hout 0 (by omega)
      have h1 := hout 1 (by omega)
      have h2 := hout 2 (by omega)
      have h3 := hout 3 (by omega)
      have h4 := hout 4 (by omega)
      have h5 := hout 5 (by omega)
      have h6 := hout 6 (by omega)
      have h7 := hout 7 (by omega)
      simp only [Nat.add_zero] at h0
      rw [if_neg h0, if_neg h1, if_neg h2, if_neg h3, if_neg h4, if_neg h5, if_neg h6, if_neg h7]
    · rfl
  · cases hs

theorem alloc_fresh_disjoint (m : Mem) (sz : Nat) (b : BlockId) (hb : b < m.nextBlock) :
    let (bNew, m') := m.alloc sz
    bNew ≠ b ∧ m'.blocks b = m.blocks b ∧ (m'.blocks bNew).alive = true ∧ (m'.blocks bNew).size = sz := by
  unfold Mem.alloc
  dsimp only
  exact ⟨Nat.ne_of_gt hb, by simp [Nat.ne_of_lt hb], by simp, by simp⟩

theorem free_invalidates (m : Mem) (b : BlockId) (off : Nat) :
    (m.free b).load64 b off = none ∧ (m.free b).loadByte b off = none := by
  simp [Mem.free, Mem.load64, Mem.loadByte]

/-! ### Registered Gap 8a Properties -/

def decode_encode_spec : Prop :=
  ∀ w : BitVec 64, decodeBV64 (fun i => encodeBV64 w i) 0 = w
theorem decode_encode_thm : decode_encode_spec := decodeBV64_encodeBV64

def store_load_same_spec : Prop :=
  ∀ (m m' : Mem) (b : BlockId) (off : Nat) (w : BitVec 64),
    m.store64 b off w = some m' → m'.load64 b off = some w
theorem store_load_same_thm : store_load_same_spec := load64_store64_same

def store_load_disjoint_range_spec : Prop :=
  ∀ (m m' : Mem) (b : BlockId) (off1 off2 : Nat) (w : BitVec 64),
    (off1 + 8 ≤ off2 ∨ off2 + 8 ≤ off1) → m.store64 b off1 w = some m' →
    m'.load64 b off2 = m.load64 b off2
theorem store_load_disjoint_range_thm : store_load_disjoint_range_spec := load64_store64_disjoint_range

def entries : List Entry := [
  { id := "t2-bytemem-bv64-roundtrip"
    pyFile := "Objects/obmalloc.c"
    pyFns := ["decodeBV64", "encodeBV64"]
    statement := "Little-endian BitVec 64 byte encode/decode exact roundtrip (no bv_decide)"
    source := "lean/PyLean/Tier2/ByteMem.lean"
    status := .proven
    prop := ``decode_encode_spec
    thm := some ``decode_encode_thm },
  { id := "t2-bytemem-load-store-same"
    pyFile := "Objects/obmalloc.c"
    pyFns := ["Mem.store64", "Mem.load64"]
    statement := "Reading back a stored 64-bit word from valid block memory returns the exact BitVec 64"
    source := "lean/PyLean/Tier2/ByteMem.lean"
    status := .proven
    prop := ``store_load_same_spec
    thm := some ``store_load_same_thm },
  { id := "t2-bytemem-disjoint-range"
    pyFile := "Objects/obmalloc.c"
    pyFns := ["load64_store64_disjoint_range"]
    statement := "Disjoint 8-byte ranges within the same block do not alias under store64/load64"
    source := "lean/PyLean/Tier2/ByteMem.lean"
    status := .proven
    prop := ``store_load_disjoint_range_spec
    thm := some ``store_load_disjoint_range_thm }
]

end PyLean.Tier2.ByteMem
