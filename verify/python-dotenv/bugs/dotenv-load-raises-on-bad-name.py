"""Reproducer: load_dotenv returns for any file text.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

try:
    load_dotenv(stream=io.StringIO("QQ_A=1\n'a=b'=2\nQQ_C=3\n"))
    err = None
except ValueError as e:
    err = str(e)
try:
    load_dotenv(stream=io.StringIO("QQ_N=a\x00b\n"))
    err2 = None
except ValueError as e:
    err2 = str(e)
print(err, "|", err2, "QQ_A" in os.environ, "QQ_C" in os.environ)
bad = err is not None and err2 is not None and "QQ_A" in os.environ and "QQ_C" not in os.environ
print("REPRODUCED dotenv-load-raises-on-bad-name" if bad else "NOT REPRODUCED dotenv-load-raises-on-bad-name")
