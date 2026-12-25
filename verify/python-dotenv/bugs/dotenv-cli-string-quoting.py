"""Reproducer: The command string splits back into the arguments for any non-empty value.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

import shlex
a = get_cli_string(action="set", key="K", value="a;b")
b = get_cli_string(action="set", key="K", value='a "b" c')
c = get_cli_string(path="/my dir/.env", action="list")
print(a, "|", b, "|", c)
bad = a == "dotenv set K a;b" and shlex.split(b)[-1] != 'a "b" c' and "/my" in shlex.split(c)
print("REPRODUCED dotenv-cli-string-quoting" if bad else "NOT REPRODUCED dotenv-cli-string-quoting")
