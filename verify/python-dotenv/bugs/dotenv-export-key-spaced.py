"""Reproducer: KEY = 1, with spaces, defines KEY for every plain KEY, including export.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

a, b, c = values("export = 1"), values("export=1"), values("foo = 1")
print(a, b, c)
bad = a == {} and b == {"export": "1"} and c == {"foo": "1"}
print("REPRODUCED dotenv-export-key-spaced" if bad else "NOT REPRODUCED dotenv-export-key-spaced")
