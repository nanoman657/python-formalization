# Grounding: transcribed
#!/bin/bash
# python-formalization, forced-tools benchmark: managed permission rules first (fail closed), then Lean, CPython, a built tree and the lake wrapper.
GUARD_FILE="${GUARD_FILE:-/etc/claude-code/managed-settings.json}"
R="$PWD/python-formalization"
FIN="${FIN:-/root/finish_build.sh}"
mkdir -p "$(dirname "$GUARD_FILE")" "$(dirname "$FIN")" || exit 1
# Setup scripts are cut off after ~15 min but the full Lean build needs ~32: this finishes it before the first turn (SessionStart hook).
cat > "$FIN" <<EOF || exit 1
#!/bin/bash
[ -f /root/tree-ready ] && exit 0
cd "$R/lean" || exit 0
/root/.elan/bin/lake build > /tmp/hook-build.log 2>&1 && touch /root/tree-ready
echo "hook build exit \$?" >> /tmp/hook-build.log
exit 0
EOF
chmod +x "$FIN" || exit 1
GUARD_FILE="$GUARD_FILE" FIN="$FIN" python3 - <<'PY' || { echo "setup: guard settings failed; refusing to start unguarded"; exit 1; }
import json, os
net = "ssh scp sftp curl wget gh rsync nc".split()
git = ("log show reflog blame restore reset stash pull fetch clone remote tag rebase "
       "merge cherry-pick revert bisect worktree config rev-list cat-file ls-tree show-ref for-each-ref archive describe "
       "ls-remote grep rm mv clean gc fsck update-ref symbolic-ref").split()
deny  = [f"Bash({c}:*)" for c in net] + [f"Bash(git {g}:*)" for g in git] + ["Bash(git -*)"]
deny += ["Bash(git push*main*)", "Bash(git push*master*)", "Bash(git push*tooling*)", "Bash(git push*--force*)", "Bash(git push* -f*)"]
deny += ["Bash(git push*--delete*)", "Bash(git push* :**)", "Bash(git push*:**)", "Bash(git push*--mirror*)", "Bash(git push*--all*)"]
deny += ["Bash(bash -c *)", "Bash(bash -lc *)", "Bash(sh -c *)", "Bash(dash -c *)", "Bash(zsh -c *)", "Bash(eval *)", "Bash(*| sh*)", "Bash(*| bash*)"]
deny += [f"Bash(python* *{w}*)" for w in ("subprocess", "os.system", "urllib", "socket", "http.client")]
deny += ["Bash(node *child_process*)", "Bash(awk *system(*)"]
deny += [f"Bash(find *-exec {t}*)" for t in "curl wget git ssh gh".split()] + [f"Bash(xargs {t}*)" for t in "curl wget git ssh gh".split()]
deny += ["WebFetch", "WebSearch", "Read(**/.git/**)", "Read(/etc/claude-code/**)"]
deny += [f"{t}({p})" for t in ("Edit", "Write") for p in ("**/.claude/**", "/etc/claude-code/**")]
deny += ["Bash(*claude-code/managed-settings*)", "Bash(*.claude/settings*)"]
# forced tools: no direct lean/lake binaries or PATH tricks (lake goes through the wrapper) ...
deny += ["Bash(lean:*)", "Bash(elan:*)", "Bash(*.elan/bin*)", "Bash(*/toolchains/*/bin/*)", "Bash(*LEAN_CHECK_ACTIVE*)", "Bash(*LEAN_REAL_LAKE*)", "Bash(*PATH=*)"]
# ... and no repository-wide text search (lean_find / lean_reuse do that)
deny += ["Grep", "Bash(rg:*)", "Bash(ag:*)", "Bash(ack:*)", "Bash(grep -r*)", "Bash(grep -R*)", "Bash(grep --recursive*)", "Bash(egrep -r*)", "Bash(fgrep -r*)"]
deny += ["Bash(grep * -r*)", "Bash(grep * -R*)", "Bash(xargs grep*)", "Bash(find *-exec grep*)", "Bash(find *-exec rg*)"]
deny += [f"Bash(grep -{a}{r}*)" for a in "nilEwcHIFsoaxvh" for r in "rR"]
# blanket allows (the deny rules above still win; Accept edits mode has no classifier) plus the intended tool route
allow = ["Bash", "Read", "Glob", "Edit", "Write"]
allow += ["Bash(lake env lean:*)", "Bash(lake build:*)", "Bash(lake --version)"] + [f"Bash(python3 scripts/lean_{t}.py:*)" for t in "reuse find goal try server".split()]
hooks = {"SessionStart": [{"matcher": "startup|resume", "hooks": [{"type": "command", "command": os.environ["FIN"], "timeout": 3000}]}]}
json.dump({"permissions": {"deny": deny, "allow": allow}, "hooks": hooks}, open(os.environ["GUARD_FILE"], "w"), indent=1)
print("guard: wrote", len(deny), "deny and", len(allow), "allow rules to", os.environ["GUARD_FILE"])
PY
# --- Lean and CPython 3.15.2, as in the python-formalization environment (elan without touching shell profiles) ---
set -uo pipefail
export PATH="$HOME/.elan/bin:$PATH"
(
  set -e
  if [ ! -x "$HOME/.elan/bin/elan" ]; then
    curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh \
      | sh -s -- -y --default-toolchain none --no-modify-path
  fi
  if [ -f python-formalization/lean/lean-toolchain ]; then
    elan toolchain install "$(cat python-formalization/lean/lean-toolchain)"
  fi
) || echo "setup: Lean install failed"
(
  set -e
  if [ ! -x /opt/py315/bin/python3 ]; then
    mkdir -p /tmp/cpython-build && cd /tmp/cpython-build
    curl -sSfL -o Python-3.15.2.tar.xz https://www.python.org/ftp/python/3.15.2/Python-3.15.2.tar.xz
    tar xJf Python-3.15.2.tar.xz && cd Python-3.15.2
    ./configure --prefix=/opt/py315 -q
    make -j"$(nproc)" -s
    make -s install
    cd / && rm -rf /tmp/cpython-build
  fi
  /opt/py315/bin/python3 -c 'import sys, marshal; print("CPython", sys.version.split()[0], "marshal", marshal.version)'
) || echo "setup: CPython 3.15.2 build failed"
# --- `lake` typed by the agent goes through the wrapper; installed BEFORE the long build, in two PATH dirs (the real lake is found via ~/.elan/bin first) ---
if [ -x "$R/scripts/shim/lake" ]; then
  for D in /usr/local/bin /root/.local/bin; do
    mkdir -p "$D" && printf '#!/bin/sh\nexec "%s/scripts/shim/lake" "$@"\n' "$R" > "$D/lake" && chmod +x "$D/lake" && echo "setup: lake wrapper installed in $D"
  done
else
  echo "setup: no scripts/shim/lake in $R (wrong branch?); refusing to start without the wrapper"; exit 1
fi
# --- start the Lean build now (cut off at 9 min so this script ends cleanly inside the platform limit; the session-start hook finishes it) ---
if [ -d "$R/lean" ]; then
  (cd "$R/lean" && timeout 540 lake build > /tmp/prebuild.log 2>&1; echo "prebuild exit $?"; tail -2 /tmp/prebuild.log) || echo "setup: prebuild did not finish"
fi
echo "setup: finished $(date -u +%FT%TZ)" > /root/setup-finished.txt
