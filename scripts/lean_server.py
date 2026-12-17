#!/usr/bin/env python3
"""Persistent Lean server for fast goal-state / diagnostic queries.

Unlike scripts/lean_goal.py (which re-elaborates a file per call), this keeps one
`lake serve` process alive in a background daemon.  Lean re-elaborates only what
changed after an edit, so repeat queries on a big file take ~1s instead of minutes.

usage:
  lean_server.py goal FILE LINE[:COL] [--after] [--max N]
        goal state at a position (default: before the first token on LINE;
        --after: end of LINE; COL is 1-based)
  lean_server.py diag FILE [--max N]     errors/warnings for the whole file
  lean_server.py status                  daemon state
  lean_server.py stop                    stop the daemon

The daemon starts automatically on first use.  FILE is read from disk on every
call (save your edits first); unsaved buffers are not seen.
Env: LEAN_DIR = lake project dir (default: <script>/../lean).
"""
import hashlib, json, os, socket, subprocess, sys, tempfile, threading, time

LEAN_DIR = os.path.abspath(os.environ.get("LEAN_DIR") or
                           os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "lean"))


def _sock_path():
    """Unix socket of the daemon: <project>/.scratch/ (inside the checkout; git-ignored), or the
    directory in $LEAN_TOOLS_TMP. A socket path may not exceed about 107 bytes, so a long checkout
    path, or a directory that cannot be created, falls back to the system temp dir."""
    name = "lean_server_%s.sock" % hashlib.md5(LEAN_DIR.encode()).hexdigest()[:10]
    d = os.environ.get("LEAN_TOOLS_TMP") or os.path.join(os.path.dirname(LEAN_DIR), ".scratch")
    try:
        os.makedirs(d, exist_ok=True)
        usable = os.access(d, os.W_OK)
    except OSError:
        usable = False
    path = os.path.join(d, name)
    return path if usable and len(path.encode()) < 100 else os.path.join(tempfile.gettempdir(), name)


SOCK = _sock_path()
IDLE_SECONDS = 3600
SEV = {1: "error", 2: "warning", 3: "info", 4: "hint"}


def tagged(t):
    """Render a Lean TaggedText to a plain string."""
    if t is None:
        return ""
    if "text" in t:
        return t["text"]
    if "append" in t:
        return "".join(tagged(x) for x in t["append"])
    if "tag" in t:
        return tagged(t["tag"][1])
    return ""


def render_goals(res):
    if not res or not res.get("goals"):
        return None
    out = []
    for g in res["goals"]:
        lines = []
        if g.get("userName"):
            lines.append("case " + g["userName"])
        for h in g.get("hyps", []):
            s = " ".join(h["names"]) + " : " + tagged(h["type"])
            if h.get("val"):
                s += " := " + tagged(h["val"])
            lines.append(s)
        lines.append("⊢ " + tagged(g["type"]))
        out.append("\n".join(lines))
    return "\n\n".join(out)


# ----------------------------------------------------------------------------- daemon
class LeanLsp:
    def __init__(self):
        env = dict(os.environ)
        env["PATH"] = os.path.expanduser("~/.elan/bin") + ":" + env.get("PATH", "")
        self.p = subprocess.Popen(["lake", "serve", "--"], cwd=LEAN_DIR, env=env,
                                  stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                                  stderr=subprocess.DEVNULL)
        self.lock = threading.Lock()
        self.next_id = 1
        self.waiters = {}      # id -> [event, response]
        self.diags = {}        # uri -> (version, [diag])
        self.files = {}        # uri -> [version, text, rpc_session]
        threading.Thread(target=self._reader, daemon=True).start()
        self.request("initialize", {"processId": os.getpid(),
                                    "rootUri": "file://" + LEAN_DIR, "capabilities": {}},
                     timeout=120)
        self.notify("initialized", {})

    def _send(self, msg):
        data = json.dumps(msg).encode()
        with self.lock:
            self.p.stdin.write(b"Content-Length: %d\r\n\r\n" % len(data) + data)
            self.p.stdin.flush()

    def notify(self, method, params):
        self._send({"jsonrpc": "2.0", "method": method, "params": params})

    def request(self, method, params, timeout=600):
        with self.lock:
            rid = self.next_id
            self.next_id += 1
        ev = threading.Event()
        self.waiters[rid] = [ev, None]
        self._send({"jsonrpc": "2.0", "id": rid, "method": method, "params": params})
        if not ev.wait(timeout):
            self.waiters.pop(rid, None)
            raise TimeoutError(method)
        return self.waiters.pop(rid)[1]

    def _reader(self):
        f = self.p.stdout
        while True:
            length = None
            while True:
                line = f.readline()
                if not line:
                    return
                line = line.strip()
                if not line:
                    break
                if line.lower().startswith(b"content-length:"):
                    length = int(line.split(b":")[1])
            msg = json.loads(f.read(length))
            if "id" in msg and ("result" in msg or "error" in msg):
                w = self.waiters.get(msg["id"])
                if w:
                    w[1] = msg
                    w[0].set()
            elif msg.get("method") == "textDocument/publishDiagnostics":
                p = msg["params"]
                self.diags[p["uri"]] = (p.get("version"), p["diagnostics"])
            elif "id" in msg and "method" in msg:      # server->client request: ack
                self._send({"jsonrpc": "2.0", "id": msg["id"], "result": None})

    # -- documents
    def sync(self, path):
        uri = "file://" + path
        text = open(path, encoding="utf-8").read()
        f = self.files.get(uri)
        if f is None:
            self.files[uri] = [1, text, None]
            self.notify("textDocument/didOpen", {"textDocument": {
                "uri": uri, "languageId": "lean4", "version": 1, "text": text}})
        elif f[1] != text:
            f[0] += 1
            f[1] = text
            f[2] = None            # rpc session refs die with the edit; reconnect lazily
            self.notify("textDocument/didChange", {
                "textDocument": {"uri": uri, "version": f[0]},
                "contentChanges": [{"text": text}]})
        return uri

    def wait_diags(self, uri, timeout=1800):
        r = self.request("textDocument/waitForDiagnostics",
                         {"uri": uri, "version": self.files[uri][0]}, timeout=timeout)
        return r

    def goals(self, uri, line, col):
        f = self.files[uri]
        pos = {"line": line, "character": col}
        for attempt in range(2):
            if f[2] is None:
                r = self.request("$/lean/rpc/connect", {"uri": uri})
                f[2] = r["result"]["sessionId"]
            r = self.request("$/lean/rpc/call", {
                "sessionId": f[2], "method": "Lean.Widget.getInteractiveGoals",
                "textDocument": {"uri": uri}, "position": pos,
                "params": {"textDocument": {"uri": uri}, "position": pos}})
            if "error" in r:
                if attempt == 0:
                    f[2] = None
                    continue
                return None, r["error"].get("message", str(r["error"]))
            return render_goals(r["result"]), None
        return None, "rpc failed"


def handle(lsp, req):
    cmd = req["cmd"]
    if cmd == "status":
        return {"ok": True, "lean_dir": LEAN_DIR, "open": [u[7:] for u in lsp.files]}
    path = os.path.abspath(req["file"])
    uri = lsp.sync(path)
    if cmd == "diag":
        lsp.wait_diags(uri)
        ver, ds = lsp.diags.get(uri, (None, []))
        out = []
        for d in ds:
            s = d["range"]["start"]
            out.append("%s:%d:%d: %s: %s" % (os.path.basename(path), s["line"] + 1,
                                            s["character"] + 1, SEV.get(d.get("severity", 3), "info"),
                                            d["message"]))
        return {"ok": True, "text": "\n".join(out) or "no diagnostics"}
    if cmd == "goal":
        lines = lsp.files[uri][1].split("\n")
        ln = req["line"] - 1
        if not 0 <= ln < len(lines):
            return {"ok": False, "error": "line out of range"}
        if req.get("col"):
            col = req["col"] - 1
        elif req.get("after"):
            col = len(lines[ln])
        else:
            col = len(lines[ln]) - len(lines[ln].lstrip())
        g, err = lsp.goals(uri, ln, col)
        if err:
            return {"ok": False, "error": err}
        return {"ok": True, "text": g or "no goals at this position "
                "(not inside a tactic block, or elaboration of this declaration failed; try `diag`)"}
    return {"ok": False, "error": "unknown command"}


def daemon():
    lsp = LeanLsp()
    if os.path.exists(SOCK):
        os.unlink(SOCK)
    srv = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    srv.bind(SOCK)
    os.chmod(SOCK, 0o600)
    srv.listen(8)
    srv.settimeout(IDLE_SECONDS)
    try:
        while True:
            try:
                conn, _ = srv.accept()
            except socket.timeout:
                break
            with conn:
                try:
                    req = json.loads(conn.makefile().readline())
                    if req["cmd"] == "stop":
                        conn.sendall(b'{"ok": true, "text": "stopped"}\n')
                        break
                    res = handle(lsp, req)
                except Exception as e:     # keep the daemon alive
                    res = {"ok": False, "error": "%s: %s" % (type(e).__name__, e)}
                conn.sendall((json.dumps(res) + "\n").encode())
    finally:
        try:
            lsp.p.kill()
        finally:
            if os.path.exists(SOCK):
                os.unlink(SOCK)


# ----------------------------------------------------------------------------- client
def call(req, autostart=True):
    def attempt():
        s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
        s.connect(SOCK)
        return s
    try:
        s = attempt()
    except OSError:
        if not autostart:
            return {"ok": False, "error": "daemon not running"}
        subprocess.Popen([sys.executable, os.path.abspath(__file__), "--daemon"],
                         stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL,
                         stderr=subprocess.DEVNULL, start_new_session=True)
        for _ in range(300):
            time.sleep(0.2)
            try:
                s = attempt()
                break
            except OSError:
                continue
        else:
            return {"ok": False, "error": "daemon failed to start"}
    s.settimeout(None)
    s.sendall((json.dumps(req) + "\n").encode())
    data = s.makefile().readline()
    return json.loads(data) if data else {"ok": False, "error": "daemon closed connection"}


def main():
    a = sys.argv[1:]
    if not a or a[0] in ("-h", "--help"):
        sys.exit(__doc__)
    if a[0] == "--daemon":
        return daemon()
    mx = int(a[a.index("--max") + 1]) if "--max" in a else 4000
    cmd = a[0]
    if cmd in ("status", "stop"):
        r = call({"cmd": cmd}, autostart=False)
    elif cmd == "diag" and len(a) >= 2:
        r = call({"cmd": "diag", "file": a[1]})
    elif cmd == "goal" and len(a) >= 3:
        ln, _, col = a[2].partition(":")
        r = call({"cmd": "goal", "file": a[1], "line": int(ln),
                  "col": int(col) if col else None, "after": "--after" in a})
    else:
        sys.exit(__doc__)
    print((r.get("text") or r.get("error") or json.dumps(r))[:mx] if r.get("ok") or True else "")
    sys.exit(0 if r.get("ok") else 1)


if __name__ == "__main__":
    main()
