# Shared settings for the scripts in .claude/bin. Sourced, not run.
set -euo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
export PATH="$HOME/.elan/bin:$PATH"
# CPython 3.15.2: built by the environment's setup script, or by .claude/bin/build-cpython.
PY315_PREFIX="${PY315_PREFIX:-/opt/py315}"
PY315="${PY315:-$PY315_PREFIX/bin/python3}"

need_lean() {
  command -v lake >/dev/null 2>&1 || { echo "Lean is not installed. Run: .claude/bin/install-lean" >&2; exit 3; }
}
need_py315() {
  [ -x "$PY315" ] || { echo "CPython 3.15.2 is not at $PY315. Run: .claude/bin/build-cpython" >&2; exit 3; }
}
