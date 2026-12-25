"""Reproducer: set_key then get_key returns the value, including values containing $.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

set_key(env_file, "PASSWORD", "pa${NOPE}ss")
got = get_key(env_file, "PASSWORD")
single = values("A=1\nB='${A}'")["B"]
print(repr(got), repr(single))
bad = got != "pa${NOPE}ss" and single == "1"
print("REPRODUCED dotenv-quoted-value-interpolated" if bad else "NOT REPRODUCED dotenv-quoted-value-interpolated")
