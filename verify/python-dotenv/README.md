# Formalization of python-dotenv 1.2.4 with ROMI

Lean 4 models of python-dotenv, built on PyLean (this repository) and verified with
[ROMI](https://github.com/nanoman657/romi) at `cd636e8`. The bugs found are in [`BUGS.md`](BUGS.md).

## What is modelled

| Source | Modelled |
|---|---|
| `parser.py` | all of it |
| `variables.py` | `parse_variables`, `Literal.resolve`, `Variable.resolve` |
| `main.py` | `_load_dotenv_disabled`, `DotEnv.parse/dict/get/set_as_environment_variables`, `get_key`, `set_key`, `unset_key`, `resolve_variables`, `rewrite`, `find_dotenv`, `load_dotenv`, `dotenv_values` |
| `cli.py` | `list` (not `json`), `get`, the environment `run` builds |
| `__init__.py` | `get_cli_string` |

Not modelled: the IPython magic and `load_ipython_extension`, the `set`/`unset` command
wrappers, the `click` option handling, `enumerate_env`, `stream_file`, `_discard_temp_file`,
`_is_file_or_fifo`, logging, and the `Atom` comparison and `repr` methods.

Scope limits: strings are lists of code points (lone surrogates are exercised in `set_key`'s arguments and in `load_dotenv` streams);
`rewrite`'s file operations and `find_dotenv`'s file system are parameters of the model
(a failing `_discard_temp_file` is not modelled; `_walk_to_root` is not modelled, the
ancestor list is an input);
`follow_symlinks`, file modes and Windows behaviour are not modelled. Environment names are
compared as strings, but `os.environ` compares their encodings, so a stream holding both `é` and
`\udcc3\udca9` names one variable twice; the model treats them as two.

## Checking it

Needs Lean 4.35.0, CPython 3.15.2, and python-dotenv 1.2.4 with `click` installed in the
interpreter that runs the difftest and the reproducers.

```sh
cd verify/python-dotenv
(cd lean && lake build)
python difftest/dotenv_diff.py --lean lean/.lake/build/bin/dotenvdiff --cases 50000 --seed 1
romi verify --dir .
```

Differential test: 50,000 of 50,000 cases agree on each of seeds 1, 2 and 3. Planting two
errors in the model produced 113 mismatches in 4,000 cases.
