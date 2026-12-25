"""Reproducer: Replacing a value keeps the line count of the file.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

env_file.write_text("A=1\n\n# section\n\nB=2\n")
set_key(env_file, "B", "3")
print(repr(env_file.read_text()))
bad = env_file.read_text() == "A=1\n\n# section\nB='3'\n"
print("REPRODUCED dotenv-set-deletes-blank-lines" if bad else "NOT REPRODUCED dotenv-set-deletes-blank-lines")
