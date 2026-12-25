"""Reproducer: find_dotenv never fails its own assertion.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

import zipapp
d = tmp / "app"; d.mkdir()
(d / "__main__.py").write_text("from dotenv import load_dotenv\nload_dotenv()\n")
zipapp.create_archive(d, tmp / "a.pyz")
r = subprocess.run([sys.executable, str(tmp / "a.pyz")], capture_output=True, text=True, cwd=tmp)
print(r.stderr.strip().splitlines()[-1:])
bad = "AssertionError" in r.stderr and "find_dotenv" in r.stderr
print("REPRODUCED dotenv-find-dotenv-assert" if bad else "NOT REPRODUCED dotenv-find-dotenv-assert")
