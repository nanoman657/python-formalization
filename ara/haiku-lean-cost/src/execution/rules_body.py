# Grounding: transcribed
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
json.dump({"permissions": {"deny": deny}}, open(os.environ["GUARD_FILE"], "w"), indent=1)
print("guard: wrote", len(deny), "deny rules to", os.environ["GUARD_FILE"])
