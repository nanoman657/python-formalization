"""Reproducer: An unset_key that reports failure leaves the file as it was.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

env_file.write_bytes(b"\xef\xbb\xbfA=1\r\n")
r = unset_key(env_file, "MISSING")
print(r, env_file.read_bytes())
bad = r[0] is None and env_file.read_bytes() == b"A=1\n"
print("REPRODUCED dotenv-unset-absent-rewrites" if bad else "NOT REPRODUCED dotenv-unset-absent-rewrites")
