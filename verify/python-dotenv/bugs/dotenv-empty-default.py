"""Reproducer: ${A:-d} gives d when A is empty.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

got = values("A=\nB=${A:-d}")["B"]
sh = subprocess.run(["sh", "-c", 'A=; printf %s "${A:-d}"'], capture_output=True, text=True).stdout
print(repr(got), repr(sh))
bad = got == "" and sh == "d"
print("REPRODUCED dotenv-empty-default" if bad else "NOT REPRODUCED dotenv-empty-default")
