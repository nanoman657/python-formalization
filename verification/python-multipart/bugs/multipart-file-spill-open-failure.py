#!/usr/bin/env python3
"""Reproducer for multipart-file-spill-open-failure. Runs against .upstream/orig (or .upstream/$1)."""
import sys
import tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import pm_load

pm = pm_load.load(sys.argv[1] if len(sys.argv) > 1 else "orig")

with tempfile.TemporaryDirectory() as d:
    f = pm.multipart.File(
        b"a", config={"UPLOAD_DIR": d + "/missing", "UPLOAD_KEEP_FILENAME": True, "MAX_MEMORY_FILE_SIZE": 3}
    )
    for data in (b"abcdef", b"XY"):
        try:
            f.write(data)
        except pm.exceptions.FileError:
            pass
    f.file_object.seek(0)
    content = f.file_object.read()
    print("content:", content, "size:", f.size)
    if content != b"abcdefXY":
        print("REPRODUCED multipart-file-spill-open-failure")
    else:
        print("ok")
