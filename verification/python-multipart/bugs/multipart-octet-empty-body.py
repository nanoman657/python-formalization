#!/usr/bin/env python3
"""Reproducer for multipart-octet-empty-body. Runs against .upstream/orig (or .upstream/$1)."""
import os
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import pm_load

pm = pm_load.load(sys.argv[1] if len(sys.argv) > 1 else "orig")

files = []
p = pm.multipart.FormParser("application/octet-stream", None, files.append)
try:
    p.finalize()
except AssertionError:
    print("REPRODUCED multipart-octet-empty-body")
else:
    print("ok:", files)
