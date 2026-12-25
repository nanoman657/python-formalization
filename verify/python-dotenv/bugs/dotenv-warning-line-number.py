"""Reproducer: An unparsable binding starts at the offending line, so the warning names it.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

records = []
logging.disable(logging.NOTSET)
h = logging.Handler(); h.emit = lambda r: records.append(r.getMessage())
logging.getLogger("dotenv.main").addHandler(h)
values("A=1\n\n\n=bad\n")
print(records)
bad = records == ["python-dotenv could not parse statement starting at line 2"]
print("REPRODUCED dotenv-warning-line-number" if bad else "NOT REPRODUCED dotenv-warning-line-number")
