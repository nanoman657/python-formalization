#!/usr/bin/env python3
"""Reproducer for multipart-file-non-utf8-extension. Runs against .upstream/orig (or .upstream/$1)."""
import os
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import pm_load

pm = pm_load.load(sys.argv[1] if len(sys.argv) > 1 else "orig")

f = pm.multipart.File(b"a.\xff", config={"UPLOAD_KEEP_EXTENSIONS": True, "MAX_MEMORY_FILE_SIZE": 0})
try:
    f.write(b"x")
except pm.exceptions.FormParserError as e:
    print("ok:", type(e).__name__)
except UnicodeDecodeError as e:
    print("escaped:", type(e).__name__)
    print("REPRODUCED multipart-file-non-utf8-extension")
else:
    print("ok: saved as", f.actual_file_name)
    f.close()
