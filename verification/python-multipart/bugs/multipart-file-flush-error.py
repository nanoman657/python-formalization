#!/usr/bin/env python3
"""Reproducer for multipart-file-flush-error. Runs against .upstream/orig (or .upstream/$1)."""
import resource
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import pm_load

pm = pm_load.load(sys.argv[1] if len(sys.argv) > 1 else "orig")

f = pm.multipart.File(b"a", config={"MAX_MEMORY_FILE_SIZE": 0})
f.write(b"x")  # goes to disk
f.write(b"y" * 100)  # stays in the write buffer
soft, hard = resource.getrlimit(resource.RLIMIT_FSIZE)
resource.setrlimit(resource.RLIMIT_FSIZE, (1, hard))  # the disk is now "full"
error = None
try:
    f.finalize()
except Exception as e:
    error = e
finally:
    resource.setrlimit(resource.RLIMIT_FSIZE, (soft, hard))  # stdout may be a file too

if isinstance(error, pm.exceptions.FormParserError):
    print("ok:", type(error).__name__)
elif isinstance(error, OSError):
    print("escaped:", type(error).__name__, error)
    print("REPRODUCED multipart-file-flush-error")
else:
    print("ok" if error is None else error)
