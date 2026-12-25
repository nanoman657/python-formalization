"""Reproducer: Appending a key keeps the existing bytes.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

env_file.write_bytes(b"A=1\r\nB=2\r\n")
set_key(env_file, "C", "3")
print(env_file.read_bytes())
bad = env_file.read_bytes() == b"A=1\nB=2\nC='3'\n"
print("REPRODUCED dotenv-crlf-rewritten" if bad else "NOT REPRODUCED dotenv-crlf-rewritten")
