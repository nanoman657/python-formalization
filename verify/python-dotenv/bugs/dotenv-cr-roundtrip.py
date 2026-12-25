"""Reproducer: set_key then get_key returns values containing a carriage return.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

set_key(env_file, "K", "a\rb")
got = get_key(env_file, "K")
print(repr(got))
bad = got != "a\rb"
print("REPRODUCED dotenv-cr-roundtrip" if bad else "NOT REPRODUCED dotenv-cr-roundtrip")
