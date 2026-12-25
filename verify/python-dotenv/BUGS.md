# Bugs found in python-dotenv 1.2.4

Commit `4fbc6ff` of [theskumar/python-dotenv](https://github.com/theskumar/python-dotenv), on CPython 3.15.2, Linux.
Nothing was reported upstream, and the upstream tracker was not searched, so some of
these may be known.

Ids below are prefixed `dotenv-` in `bugs/`. Each has a `.py` reproducer that prints
`REPRODUCED <id>` and a `.yaml` record with the cause and a possible fix, and a Lean
refutation in `lean/UserModels/Dotenv/Refute.lean`.

## Security-relevant

| Id | What happens |
|---|---|
| `list-export-injection` | `dotenv list --format=export` quotes values but not keys. A `.env` line `x;echo${IFS}INJECTED;y=1` runs `echo INJECTED` when the output is evaluated by a shell. |
| `cli-string-quoting` | `get_cli_string` does not escape its arguments: `value="a;b"` gives `dotenv set K a;b`. `path` and `quote` are never quoted. |

## Data loss or corruption when writing

| Id | What happens |
|---|---|
| `quoted-value-interpolated` | `set_key(f, "PASSWORD", "pa${NOPE}ss")` then `get_key` returns something else. Interpolating single-quoted values is intended upstream (its tests assert it); the defect is that `set_key` writes a value it cannot read back. |
| `rewrite-leaves-temp-file` | If the final flush fails, `set_key`/`unset_key` raise and leave a `.tmp_*` file holding part of the secrets next to `.env`. Forced with a file size limit. |
| `set-after-unterminated-quote` | If the file has an unclosed quote, `set_key` reports success but the new key cannot be read. |
| `set-key-unvalidated` | `set_key` accepts keys such as `a b`, `a=b`, `#c` (unreadable afterwards) or `X\nPATH` (injects a `PATH` entry). |
| `set-deletes-blank-lines` | Replacing a value deletes the blank lines above it (`unset_key` does too). |
| `crlf-rewritten` | `set_key` turns every CRLF into LF and removes a BOM. |
| `unset-absent-rewrites` | `unset_key` of a missing key reports failure but still rewrites the file. |
| `cr-roundtrip` | A value containing `\r` is read back as `\n`. |

## Parsing and interpolation

| Id | What happens |
|---|---|
| `empty-default` | `${A:-d}` with `A=` gives an empty string; POSIX gives `d`. |
| `nested-default` | `${A:-${B}}` with `A=1` gives `1}`. |
| `bare-name-masks-env` | With `dotenv_values` or `override=True`, a line `ZED` with no value makes `${ZED}` empty even though the environment has `ZED`. |
| `export-key-spaced` | `export = 1` is a parse error, though `export=1` and `foo = 1` work. |
| `warning-line-number` | The "could not parse statement" warning says the statement starts at the first blank line before the bad line. The line number itself is pinned by upstream tests; the wording is what misleads. |

## Loading and finding

| Id | What happens |
|---|---|
| `load-raises-on-bad-name` | A quoted key containing `=`, or a NUL, makes `load_dotenv` raise `ValueError` after setting whatever came before it. `dotenv run` crashes too, except that it accepts a `=` in the first position. |
| `find-dotenv-assert` | In a zipapp, `load_dotenv()` with no path raises `AssertionError`. |
| `load-true-nothing-set` | `load_dotenv` returns `True` when it set nothing, against its docstring. |
| `cli-string-empty-value` | `get_cli_string(value="")` drops the value, giving an incomplete command. |

## Seen on the real interpreter, but with no Lean property

These are outside the modelled functions or are design questions.

- `dotenv list` and `dotenv set` end in a `TypeError` traceback when `os.getcwd()` raises
  `FileNotFoundError` (`cli.py:25-36` returns `None`, and nothing checks it). Checked by
  making `os.getcwd` raise, not by deleting a directory.
- `dotenv run` prints a traceback when the command is not executable (`PermissionError`);
  only `FileNotFoundError` is handled.
- Replacing a key with `set_key` drops its `export` prefix (unless `export=True`) and its
  inline comment. This may be intended.

## From reading only, not reproduced

- `dotenv list` and `dotenv get` open the file without an encoding (`cli.py:71-83`), while
  `set` writes UTF-8. With a non-UTF-8 default encoding they could disagree.
