#!/usr/bin/env python3
"""Reproducer for multipart-file-non-utf8-upload-dir. Runs against .upstream/orig (or .upstream/$1)."""
import os
import sys
import tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import pm_load

pm = pm_load.load(sys.argv[1] if len(sys.argv) > 1 else "orig")

with tempfile.TemporaryDirectory() as root:
    d = os.path.join(os.fsencode(root), b"\xff")
    os.mkdir(d)  # the directory exists
    f = pm.multipart.File(b"a", config={"UPLOAD_DIR": d, "MAX_MEMORY_FILE_SIZE": 0})
    try:
        f.write(b"x")
    except pm.exceptions.FormParserError as e:
        print("ok:", type(e).__name__)
    except UnicodeDecodeError as e:
        print("escaped:", type(e).__name__)
        print("REPRODUCED multipart-file-non-utf8-upload-dir")
    else:
        print("ok: written")
        f.close()
