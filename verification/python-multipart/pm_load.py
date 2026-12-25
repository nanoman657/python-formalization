"""Load the original and the patched python-multipart side by side."""

import importlib.util
import logging
import sys
from pathlib import Path

logging.disable(logging.CRITICAL)
ROOT = Path(__file__).resolve().parent / ".upstream"


def load(which):
    name = f"pm_{which}"
    if name not in sys.modules:
        pkg = ROOT / which / "python_multipart"
        spec = importlib.util.spec_from_file_location(
            name, pkg / "__init__.py", submodule_search_locations=[str(pkg)])
        mod = importlib.util.module_from_spec(spec)
        sys.modules[name] = mod
        spec.loader.exec_module(mod)
    importlib.import_module(name + ".multipart")
    importlib.import_module(name + ".decoders")
    importlib.import_module(name + ".exceptions")
    return sys.modules[name]
