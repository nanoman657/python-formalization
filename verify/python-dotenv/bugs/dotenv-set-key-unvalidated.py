"""Reproducer: Every key set_key accepts can be read back.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

out = []
for k in ["a b", "a=b", "#c"]:
    env_file.write_text("")
    out.append((set_key(env_file, k, "v")[0], values(env_file.read_text()).get(k)))
env_file.write_text("")
set_key(env_file, "X\nPATH", "v")
injected = values(env_file.read_text())
print(out, injected)
bad = all(ok and got is None for ok, got in out) and injected.get("PATH") == "v"
print("REPRODUCED dotenv-set-key-unvalidated" if bad else "NOT REPRODUCED dotenv-set-key-unvalidated")
