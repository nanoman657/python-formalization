#!/usr/bin/env python3
"""Reproducer for multipart-file-nul-filename. Runs against .upstream/orig (or .upstream/$1)."""
import os
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import pm_load

pm = pm_load.load(sys.argv[1] if len(sys.argv) > 1 else "orig")

import tempfile

with tempfile.TemporaryDirectory() as d:
    f = pm.multipart.File(b"a\x00b", config={"UPLOAD_DIR": d, "UPLOAD_KEEP_FILENAME": True, "MAX_MEMORY_FILE_SIZE": 0})
    try:
        f.write(b"x")
    except pm.exceptions.FormParserError as e:
        print("ok:", type(e).__name__)
    except ValueError as e:
        print("escaped:", type(e).__name__, e)
        print("REPRODUCED multipart-file-nul-filename")
    else:
        print("ok: written")
