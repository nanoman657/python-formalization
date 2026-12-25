"""Reproducer: The command string splits back into the arguments, including an empty value.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

s = get_cli_string(action="set", key="K", value="")
print(repr(s))
bad = s == "dotenv set K"
print("REPRODUCED dotenv-cli-string-empty-value" if bad else "NOT REPRODUCED dotenv-cli-string-empty-value")
