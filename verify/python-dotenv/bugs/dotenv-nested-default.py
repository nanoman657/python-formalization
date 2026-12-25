"""Reproducer: ${A:-${B}} is the value of A when A is set.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

got = values("A=1\nX=${A:-${B}}")["X"]
lit = values("Y=${C:-${D}}")["Y"]
print(repr(got), repr(lit))
bad = got == "1}" and lit == "${D}"
print("REPRODUCED dotenv-nested-default" if bad else "NOT REPRODUCED dotenv-nested-default")
