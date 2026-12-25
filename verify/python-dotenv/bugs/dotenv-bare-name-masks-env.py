"""Reproducer: A name declared without a value does not hide the environment value from ${...}.  (expected to fail)"""
import io, logging, os, subprocess, sys, tempfile
from pathlib import Path
from dotenv import dotenv_values, get_cli_string, get_key, load_dotenv, set_key, unset_key

logging.disable(logging.CRITICAL)
tmp = Path(tempfile.mkdtemp())
env_file = tmp / ".env"

def values(text):
    return dict(dotenv_values(stream=io.StringIO(text)))

os.environ["ZED"] = "real"
got = values("ZED\nY=${ZED}")["Y"]
ref = values("Y=${ZED}")["Y"]
print(repr(got), repr(ref))
bad = got == "" and ref == "real"
print("REPRODUCED dotenv-bare-name-masks-env" if bad else "NOT REPRODUCED dotenv-bare-name-masks-env")
