"""Reproducer: load_dotenv returns True only if the environment changed.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

r = load_dotenv(stream=io.StringIO("QQ_BARE"))
os.environ["QQ_SET"] = "1"
r2 = load_dotenv(stream=io.StringIO("QQ_SET=2"))
print(r, r2, "QQ_BARE" in os.environ, os.environ["QQ_SET"])
bad = r is True and r2 is True and "QQ_BARE" not in os.environ and os.environ["QQ_SET"] == "1"
print("REPRODUCED dotenv-load-true-nothing-set" if bad else "NOT REPRODUCED dotenv-load-true-nothing-set")
