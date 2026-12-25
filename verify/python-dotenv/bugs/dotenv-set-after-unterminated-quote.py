"""Reproducer: A key set_key reports as written can be read back, whatever the file held.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

env_file.write_text("A='abc\n")
r = set_key(env_file, "B", "x")
got = get_key(env_file, "B")
print(r, repr(got), repr(env_file.read_text()))
bad = r[0] is True and got is None
print("REPRODUCED dotenv-set-after-unterminated-quote" if bad else "NOT REPRODUCED dotenv-set-after-unterminated-quote")
