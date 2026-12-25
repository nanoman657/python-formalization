#!/usr/bin/env python3
"""Reproducer for multipart-parse-form-short-read. Runs against .upstream/orig (or .upstream/$1)."""
import os
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import pm_load

pm = pm_load.load(sys.argv[1] if len(sys.argv) > 1 else "orig")

class Trickle:
    """A socket-like stream: each read returns at most 3 bytes."""
    def __init__(self, b):
        self.b = b

    def read(self, n):
        out, self.b = self.b[:min(n, 3)], self.b[min(n, 3):]
        return out


got = []
pm.multipart.parse_form({"Content-Type": b"application/octet-stream"}, Trickle(b"abcdefgh"), None,
                        lambda f: got.append(f.file_object.getvalue()))
print(got)
if got == [b"abc"]:
    print("REPRODUCED multipart-parse-form-short-read")
