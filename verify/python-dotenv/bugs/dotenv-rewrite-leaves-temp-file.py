"""Reproducer: A rewrite that raises leaves no temporary file behind.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

import resource, signal
env_file.write_text("SECRET=hunter2\n")
signal.signal(signal.SIGXFSZ, signal.SIG_IGN)
soft, hard = resource.getrlimit(resource.RLIMIT_FSIZE)
resource.setrlimit(resource.RLIMIT_FSIZE, (8, hard))
err = None
try:
    set_key(env_file, "A", "b")
except OSError as e:
    err = e
finally:
    resource.setrlimit(resource.RLIMIT_FSIZE, (soft, hard))
left = [p.read_bytes() for p in tmp.glob(".tmp_*")]
print(err, left, env_file.read_bytes())
bad = err is not None and left == [b"SECRET=h"]
print("REPRODUCED dotenv-rewrite-leaves-temp-file" if bad else "NOT REPRODUCED dotenv-rewrite-leaves-temp-file")
