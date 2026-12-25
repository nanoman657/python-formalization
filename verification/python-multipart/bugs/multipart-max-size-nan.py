#!/usr/bin/env python3
"""Reproducer for multipart-max-size-nan. Runs against .upstream/orig (or .upstream/$1)."""
import os
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import pm_load

pm = pm_load.load(sys.argv[1] if len(sys.argv) > 1 else "orig")

accepted = []
for name, make in [
    ("octet", lambda: pm.multipart.OctetStreamParser(max_size=float("nan"))),
    ("querystring", lambda: pm.multipart.QuerystringParser(max_size=float("nan"))),
    ("multipart", lambda: pm.multipart.MultipartParser(b"b", max_size=float("nan"))),
]:
    try:
        p = make()
    except ValueError as e:
        print("ok:", name, "rejected", e)
        continue
    n = p.write(b"x" * 1000 if name != "multipart" else b"\r\n" * 500)
    print(name, "accepted; parsed", n, "bytes")
    if n == 1000:
        accepted.append(name)
if len(accepted) == 3:
    print("REPRODUCED multipart-max-size-nan")
