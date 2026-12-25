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
  quotes suffice. The quoting is for a POSIX shell, not `cmd.exe`.
- `rewrite` preserves line endings, so callers of it now see `\r\n` in the source.

## What is not proven

- That `set_key` succeeds on every existing well-formed file. It is proven for a new file;
  for existing files it is only tested (`set_key_liveness.py`, 100,000 cases).
- Line preservation is proven for replaced entries that occupy one line. A multi-line
  quoted value replaced by a new value becomes one line, as intended.
- The Lean models are hand-written mirrors. The difftest is what ties them to the code.
- The same parts as before are not modelled (see [`../README.md`](../README.md)), and the
  new `ValueError` handling in `dotenv set` is covered by a test only.
- The `find_dotenv` walk, the CLI and the `shlex` model are checked on Linux only.
