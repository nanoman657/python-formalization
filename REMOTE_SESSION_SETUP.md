# Setting up a Claude Code remote session to write Lean

This is what had to be configured, installed and checked before `lake build` and
`lake env lean ...` worked in this project's cloud container. It was written from the
session of 2026-12-05. Items marked **(untested)** were added but I did not check
whether they are needed.

Read the sections in order the first time. After that, use the quick start in section 9.

---

## 1. Cloud environment settings

The container's outbound network is blocked unless the environment allows a host.
The `Default` environment has limited access, an empty host allowlist, and package
managers and MCP servers allowed.

I created a personal environment and moved the session onto it:

- **Name:** `python-formalization` (personal; applies to future sessions that use it)
- **Repository:** `nanoman657/python-formalization`
- **Network:** limited; package managers and MCP servers allowed
- **Allowed hosts:**

  | Host | Why |
  |---|---|
  | `www.python.org` | CPython 3.15.2 source tarball. Returned HTTP 403 under `Default`; worked after the switch. |
  | `releases.lean-lang.org` | Lean 4.35.0 toolchain download. **This is the host that mattered.** The toolchain download returned 403 until this was added. |
  | `release.lean-lang.org` | Added at creation. elan also contacted this host (refused under `Default`), but the toolchain itself came from `releases.lean-lang.org`. Whether this host is needed is **(untested)**. |
  | `github.com`, `objects.githubusercontent.com`, `release-assets.githubusercontent.com` | Added at creation. git fetch/push to github.com worked under `Default`, so these are probably not needed. **(untested)** |

- **Environment variables:** none
- **Setup script:** none
- **Network secrets / credentials:** none

Under `Default` these worked: the elan installer from `raw.githubusercontent.com`,
and `git fetch` from `github.com`. These failed under `Default`: the Python tarball
from `www.python.org` (403), the Lean toolchain from `release.lean-lang.org` (403),
and the CPython archive from `github.com` (a 736-byte response that was not a gzip
file).

---

## 2. Shell PATH

- The sandbox's `python3` is **3.13.18** (`/usr/local/bin/python3`). This project needs
  **3.15.2**, so use the interpreter built in section 4 for anything that runs Python
  against CPython behaviour.
- elan installs to `~/.elan`. `~/.profile` adds `$HOME/.elan/bin` to `PATH`, but the
  tool shell does not load it. Set it on every command:

  ```bash
  export PATH="$HOME/.elan/bin:$PATH"
  ```

- Without a default toolchain, `lean` and `lake` fail outside `lean/` with
  `no default toolchain configured`. Inside `lean/`, the `lean-toolchain` file selects
  `leanprover/lean4:v4.35.0`.

---

## 3. Install Lean (once per container)

```bash
curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh \
  | sh -s -- -y --default-toolchain none
export PATH="$HOME/.elan/bin:$PATH"
cd /home/user/python-formalization/lean
elan toolchain install leanprover/lean4:v4.35.0
lean --version      # Lean (version 4.35.0, x86_64-unknown-linux-gnu, ...)
```

This installed elan 4.5.0 and the 4.35.0 toolchain. The toolchain download needs
`releases.lean-lang.org` (section 1). The first two attempts failed with 403 before
that host was allowed.

---

## 4. Build CPython 3.15.2 (once per container)

Needed for the difftests, for checking marshal behaviour, and for reproducers.

```bash
export SCRATCH=/tmp/claude-0/s/<your-session-id>/scratchpad   # the session's scratchpad
mkdir -p "$SCRATCH/vendor" && cd "$SCRATCH/vendor"
curl -sSfL -o Python-3.15.2.tar.xz https://www.python.org/ftp/python/3.15.2/Python-3.15.2.tar.xz
tar xJf Python-3.15.2.tar.xz && cd Python-3.15.2
./configure --prefix="$SCRATCH/py315" -q && make -j4 -s && make -s install
"$SCRATCH/py315/bin/python3" -c 'import sys, marshal; print(sys.version, marshal.version)'
# expect: 3.15.2 ... 6
```

Notes:

- `configure` warns that no system libmpdec was found, so `decimal` uses the pure-Python
  fallback. The build also reports three missing modules; I did not check which ones.
- The scratchpad is ephemeral: a reboot or cleanup can remove it. Rebuild it in a new
  session.
- `vendor/` in the checkout holds CPython source trees (`vendor/cpython-3.15`,
  `vendor/cpython-build`). It has no built `python.exe`, so the build above is needed.

---

## 5. Build and check the Lean project

From `lean/`, with the PATH from section 2:

```bash
cd /home/user/python-formalization/lean
export PATH="$HOME/.elan/bin:$PATH"
lake build                                           # full build, about 3086 modules
lake env lean PyLean/Pickle/Marshal/FileFlag.lean    # check a single file
lake env lean Audit.lean                             # project audit (command from AGENTS.md)
```

- `lake-manifest.json` lists no packages (no Mathlib), so `lake build` needs no network
  beyond the toolchain.
- The full build on this machine (4 CPUs, 15 GB RAM) finished with no errors in its log.
- Single-file checks such as `lake env lean <file>` are the quick loop when editing one
  module.

**Compute location.** `AGENTS.md` says to run `lake`, `lean` and difftests on the build
pod through `scripts/r`, not locally. In this session the user allowed local `lake` for
this session only. A new session needs that permission again, or the pod route working
(section 6).

---

## 6. The build-pod route (`scripts/r`): not available here

`scripts/r` syncs the worktree with `rsync` and runs the command over `ssh` on a host
called `pylean`, sourcing `pf/env.sh` on the pod. In this container:

- `ssh` and `rsync` are not installed (`which ssh rsync` finds neither).
- `~/.ssh` is empty, so there is no key and no `pylean` host entry.

So every command ran locally. To enable the pod route you need `openssh-client` and
`rsync` installed, an SSH key, and a `pylean` entry in `~/.ssh/config`. I did not find how
that key is supplied to this container. Ask the user before trying to create one.

---

## 7. Git and GitHub

- `origin` is `https://github.com/nanoman657/python-formalization`.
- The working branch is `C-module-work`, which tracks `origin/C-module-work`:

  ```bash
  git fetch origin
  git checkout -B C-module-work --track origin/C-module-work
  ```

- The git identity was already set in the container: `Claude <noreply@anthropic.com>`.
- `git fetch` from github.com worked under the `Default` environment. Pushes worked
  later in the session, after the switch to `python-formalization`.
- `gh api` works for `nanoman657/python-formalization`, which is in the session's GitHub
  scope. For other repositories, such as `python/cpython`, `gh` returns 403 with "GitHub
  access to this repository is not enabled".
- Do not run `gh auth status`. It can report a working token as invalid.

---

## 8. Project rules to keep

From `AGENTS.md` and the session's instructions:

- Forbidden in proofs: `sorry`, `admit`, `native_decide`, `bv_decide`, `ofReduceBool`,
  new axioms, `implemented_by`, `@[extern]`.
- Do not run `scripts/update_coverage.sh`. It commits.
- Do not create or comment on GitHub issues or pull requests.
- Commit and push only when asked.
- Keep scratch `.lean` files in `scratch/` or `.scratch/`. Both are gitignored.
- Kill only your own processes, by PID. Never `pkill -f`.

---

## 9. Quick start (copy and paste)

```bash
# Once per container: Lean, then CPython 3.15.2 (sections 3 and 4).
export PATH="$HOME/.elan/bin:$PATH"

cd /home/user/python-formalization
git fetch origin && git checkout -B C-module-work --track origin/C-module-work

cd lean
lake build
lake env lean PyLean/Pickle/Marshal/FileFlag.lean
```

Before any of this, the environment must allow `www.python.org` and
`releases.lean-lang.org`, and the session must be on the `python-formalization`
environment (section 1).

---

## 10. Open items

- The pod route (`scripts/r`) does not work in this container (section 6).
- The CPython 3.15.2 build lives in the scratchpad and must be rebuilt when it is gone.
- Local `lake` needs the user's permission each session.
- Four of the six allowed hosts are untested and may be unnecessary (section 1).

---

## 11. Agent scripts, permissions and the budget guard

Cloud sessions in Auto mode block some commands and wait for a person to approve them.
To avoid that, `.claude/settings.json` allows exactly the scripts in `.claude/bin/` and
nothing broader. Run them from the repository root, one per command, never chained with
`&&` or `;` (a rule must match every part of a chained command):

| Script | Does |
|---|---|
| `.claude/bin/lean-build [targets]` | `lake build` from `lean/` |
| `.claude/bin/lean-check FILE.lean...` | `lake env lean FILE` (paths from the root or from `lean/`) |
| `.claude/bin/audit` | `lake build`, then `lake env lean Audit.lean` only if the build passed |
| `.claude/bin/difftest NAME [args]` | `difftest/NAME_diff.py` under CPython 3.15.2 |
| `.claude/bin/check-bugs [ids]` | `scripts/check_bugs.py` against CPython 3.15.2 |
| `.claude/bin/py315 ARGS` | CPython 3.15.2 itself, for checking a statement |
| `.claude/bin/install-lean`, `.claude/bin/build-cpython` | Fallbacks if the environment's setup script did not install them |
| `.claude/bin/budget` | This session's estimated spend and budget |

The scripts set `PATH` themselves. CPython 3.15.2 is expected at `/opt/py315`, where the
`python-formalization` environment's setup script builds it before Claude starts.

Edits under `.claude/` are denied, so a session cannot change its own permissions or budget.

**Budget guard** (`.claude/hooks/budget_guard.py`, limit in `.claude/budget.json`):

- At the start, the agent is told its budget.
- After each tool call, the session's spend is estimated from its transcript (list prices;
  within a few percent of the platform's figure on this project's sessions).
- At 80% and 90% the agent is told to commit, push and update its report.
- At 100% the session stops. It may run one more step first, because the transcript is
  written a moment after each step.
- To continue, send a message containing a line `budget 40` (new limit in USD) or
  `budget +10`.
- To match a plan's usage window, add resets to `budget.json`:
  `"resets": [{"at": "2026-12-06T08:00:00Z", "limit_usd": 20}]`. From that time on, only
  spending after it counts, against the new limit, and an earlier `budget` raise no longer
  applies. A session still working then just goes on. One that had already stopped waits for
  a message, and any message after the reset resumes it on the new budget.
