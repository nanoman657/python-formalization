import PyLean.PyGrammar.Lexer.Props

/-!
Refutations for open `PyGrammar/Lexer` entries that are false as written:
- `pygrammar-lex-accepts-valid` (`TokenizeAcceptsValid`)
- `pygrammar-lex-debug-text` (`DebugTextKeepsEquals`)
-/

namespace PyLean.PyGrammar.Lexer

/-- `f"a{x}"`: matches `JoinedStr [Constant (str "a"), FormattedValue ...]` with no `=` debug
specifier, so `debugTextOk` returns `false`. -/
def plainFString : List Nat := lit "f\"a{x}\""

set_option maxRecDepth 100000 in
theorem debugTextKeepsEquals_refuted : ¬ DebugTextKeepsEquals := fun h =>
  absurd (h plainFString) (by decide +kernel)

/-- `[0]` (a NUL byte): `parseStr` calls `translateNewlines`, which truncates at NUL and accepts
the empty program, whereas `fromReadline` retains the byte and `tok_nextc` raises
`SyntaxError: source code cannot contain null bytes`. -/
def nulByteSrc : List Nat := [0]

set_option maxRecDepth 100000 in
theorem tokenizeAcceptsValid_refuted : ¬ TokenizeAcceptsValid := fun h =>
  absurd (h nulByteSrc) (by decide +kernel)

/-- `a\r\r\rb\r`: pure CR-separated lines accepted by `parseStr` (which normalizes `\r` to `\n`),
but rejected by `tokenizeText` (whose `fromReadline` splits on `\n` only) with
`SyntaxError: invalid non-printable character U+000D`. -/
def crOnlySrc : List Nat := lit "a\r\r\rb\r"

set_option maxRecDepth 100000 in
theorem tokenizeAcceptsValid_refuted_cr : ¬ TokenizeAcceptsValid := fun h =>
  absurd (h crOnlySrc) (by decide +kernel)

end PyLean.PyGrammar.Lexer
