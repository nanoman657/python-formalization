"""Reproducer: dotenv list --format=export prints no shell syntax taken from keys.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

env_file.write_text("x;echo${IFS}INJECTED;y=1\n")
out = subprocess.run([sys.executable, "-m", "dotenv", "-f", str(env_file), "list", "--format=export"],
                     capture_output=True, text=True).stdout
script = tmp / "exports.sh"
script.write_text(out)
ran = subprocess.run(["sh", str(script)], capture_output=True, text=True).stdout
print(repr(out), repr(ran))
bad = ran.strip() == "INJECTED"
print("REPRODUCED dotenv-list-export-injection" if bad else "NOT REPRODUCED dotenv-list-export-injection")
