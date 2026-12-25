# The 19 fixes, and what proves them

`python-dotenv.patch` fixes the bugs listed in [`../BUGS.md`](../BUGS.md). It applies to
python-dotenv commit `4fbc6ff` and includes `tests/test_regressions.py`. The Lean workspace
here models the **patched** code; `../lean` still models the original, with its refutations.

```
git -C python-dotenv apply <this directory>/python-dotenv.patch
romi verify --dir .
python difftest/dotenv_diff.py --lean lean/.lake/build/bin/dotenvdiff --cases 50000 --seed 1
python difftest/set_key_liveness.py --cases 20000 --seed 1
```

The difftest imports `dotenv`, so install the patched checkout first. Put the same
environment's `bin` on `PATH` before running the upstream tests, which call `dotenv`.

## Review

A separate reviewer agent judged the theorems four times, under `REVIEW_PROMPT.md`, and broke
the model on purpose to see whether the proofs noticed. The first round passed 13 of 33
entries; the fourth passed all 21 (`review.tsv`). `review-round*.tsv` hold the earlier verdicts.

## Behaviour that changes

These are choices a maintainer may want to make differently.

- `set_key` now raises `ValueError` (and `dotenv set` exits 1) instead of writing an entry
  that would not read back. This includes any value containing `${...}`, which 1.2.4 wrote
  and which readers with `interpolate=False` could read correctly.
- A value with a carriage return is written in double quotes.
- `dotenv list --format=shell|export` skips, with a message on stderr, names that are not
  shell identifiers, such as `a.b`.
- `load_dotenv` skips, with a warning, entries the environment cannot hold, and returns
  `False` when the file gives no name a value. It still returns `True` when a name already
  exists and `override` is off, because an upstream test requires that; the docstring now
  says so.
- `${A:-d}` uses `d` when `A` is empty, and a nested default is now expanded, up to 32 deep.
- `get_cli_string` quotes every argument with `shlex.quote`, keeping `"a b"` where double
  quotes suffice. `action` is split with `shlex.split`, so its own quoting is honoured and an
  unclosed quote raises `ValueError`. The quoting is for a POSIX shell. `cmd.exe` would receive the single
  quotes literally, and a path such as `$HOME/.env` is no longer expanded by the shell.
- `rewrite` preserves line endings, so callers of it now see `\r\n` in the source.
- `set_key` and `unset_key` raise `ValueError` rather than make an edit that would change
  another name's entries. This can happen only in a malformed file.
- `find_dotenv` returns `""` (or raises, if asked) when no calling file is on disk, as in a
  zipapp. It does not fall back to the current directory.

The nineteen original reproducers no longer report `REPRODUCED`; three of them now stop at
one of the `ValueError`s above.

## Known limits, unchanged from 1.2.4

- `set_key(..., quote_mode="never")` with `x #y` reads back as `x`.
- `click.echo` strips terminal escape sequences from piped output, so `dotenv list` and
  `dotenv get` drop them from values. The `list` theorem assumes values hold no ESC.
- If a failed rewrite also cannot delete its temporary file, the file stays.

## What is not proven

- That `set_key` succeeds on every file without parse errors. It is proven for any file made
  of `KEY='value'` entries and blank lines, with LF or CRLF and an optional BOM. Files with
  comments, `export`, unquoted or multi-line-source entries are covered by the difftest and
  by `set_key_liveness.py`, not by that theorem.
- On arbitrary files the theorems say what a successful edit keeps (other names' entries),
  not that the edit succeeds, and not that comments survive byte for byte.
- That `unset_key` leaves no entry for the key is proven for files of entries only. It held
  in the reviewer's runs on arbitrary files.
- The Lean models are hand-written mirrors. The difftest is what ties them to the code.
- The same parts as before are not modelled (see [`../README.md`](../README.md)), and the
  new `ValueError` handling in `dotenv set` is covered by a test only.
- The `find_dotenv` walk, the CLI and the `shlex` model are checked on Linux only.
