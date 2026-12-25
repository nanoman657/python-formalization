# python-multipart, checked with ROMI

Target: [Kludex/python-multipart](https://github.com/Kludex/python-multipart) at
commit `ccae070`, on CPython 3.15.2. The method is ROMI's: mirror the source in
Lean, difftest the mirror against the real library, then prove or refute each
property. A refuted property gets a bug record, a reproducer, a fix and a proof
of the same promise for the fixed code.

## Result

The main `multipart/form-data` loop held up: delivering a request in any number
of pieces gives the same result as a one-byte-at-a-time state machine, and a
well-formed body comes back exactly. Thirteen defects were found around it, all
fixed in [`fixes.patch`](fixes.patch).

| Bug record (`bugs/`) | What goes wrong in the published code |
|---|---|
| `pm-base64-line-breaks-and-chunking` | MIME line breaks are rejected; output depends on how input is split |
| `pm-qp-chunk-dependent` | Quoted-printable output depends on how input is split |
| `pm-qs-empty-value-is-none` | `name=` gives `None`, not `b""` |
| `pm-qs-strict-accepts-no-equals` | Strict parsing accepts a last field with no `=` |
| `multipart-octet-empty-body` | Empty octet-stream body raises `AssertionError` |
| `multipart-parse-form-short-read` | `parse_form` drops the body after a short read |
| `multipart-max-size-nan` | `max_size=nan` switches the limit off |
| `multipart-max-size-after-error` | `max_size` is exceeded after a callback raises |
| `multipart-file-nul-filename` | NUL in a kept file name raises `ValueError`, not `FileError` |
| `multipart-file-non-utf8-extension` | Non-UTF-8 extension raises `UnicodeDecodeError` |
| `multipart-file-non-utf8-upload-dir` | Non-UTF-8 `UPLOAD_DIR` (or system temp dir) raises a `Unicode*Error` |
| `multipart-file-spill-open-failure` | A failed spill to disk lets the next write overwrite the upload |
| `multipart-file-flush-error` | A failing final flush raises a bare `OSError` |

## Before you apply the patch

These change behaviour that callers may rely on.

- A urlencoded `name=` now gives `b""`. Code testing `value is None` will differ.
- `Base64Decoder` is stricter: apart from space, tab, CR and LF, characters
  outside the alphabet and excess padding are now errors. RFC 2045 lets a decoder
  ignore them, so ignoring them would be the other reasonable fix.
- `parse_form` now reads until end of stream or `Content-Length`. On a socket
  with no `Content-Length` that stays open, it now waits.
- Strict parsing rejects a trailing field with no `=`, including one cut off by
  `max_size`.
- An empty octet-stream body now produces an empty file.

## Left as they are

- Text starting with `-` before the first boundary is rejected (the upstream
  tests expect this).
- A quoted-pair such as `\a` in a header parameter is kept verbatim.
- `MultipartParser.finalize` accepts a truncated body (a TODO upstream).
- `max_header_count` and `max_header_size` are not validated.
- A full disk during `File.write` raises a bare `OSError`.
- Events delivered before a parse error can depend on how the body was split.
- A `str` `UPLOAD_DIR` holding a lone surrogate that the file system encoding
  cannot represent raises `UnicodeEncodeError` when the file name is kept.

## Running it

```sh
./setup.sh                                  # fetch upstream into .upstream/, apply the patch
(cd lean && lake build UserModels diffmain diffio diffheader && lake env lean Audit.lean)
python3.15 run_difftest.py                  # also difftest_io.py, difftest_header.py
romi verify --dir .
(cd .upstream/fixed && PYTHONPATH=. python3.15 -m pytest)
```

Reproducers run against the published code, or the patched code with the
argument `fixed`.

## Limits of what was proven

- The proofs are about Lean mirrors. Their match with the Python source rests on
  line-by-line review and difftesting, not on proof.
- Callbacks are assumed not to raise except where an entry says otherwise.
- File-system behaviour is modelled for posix. Windows path splitting follows the
  pure-Python `ntpath`.
- Each registry entry's `notes` gives its own scope.
- This repository's `AGENTS.md` sends Lean runs to a build pod. That pod was not
  reachable from the session that did this work, so everything ran in its
  container.

Reviews by independent agents are in `review-*.tsv`, in the order they were done;
`review.tsv` holds the latest verdict for each current entry. A passing entry can
still carry caveats, listed in its row.
