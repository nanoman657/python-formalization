"""strict_parsing accepts a last field that has no '='.

Run with no argument against the original library (.upstream/orig), or with
"fixed" to check that the patched one (.upstream/fixed) no longer reproduces.
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import pm_load  # noqa: E402

lib = pm_load.load(sys.argv[1] if len(sys.argv) > 1 else "orig")


def fields(body, strict=False):
    got = []
    parser = lib.multipart.FormParser(
        "application/x-www-form-urlencoded", lambda f: got.append((f.field_name, f.value)), None)
    parser.parser.strict_parsing = strict
    try:
        parser.write(body)
        parser.finalize()
    except lib.exceptions.FormParserError as e:
        return "error: %s" % e
    return got

got = fields(b"a=1&b", strict=True)
middle = fields(b"a&b=1", strict=True)
print("no '=' in last field :", got)
print("no '=' in first field:", middle)
if got == [(b"a", b"1"), (b"b", None)] and str(middle).startswith("error"):
    print("REPRODUCED pm-qs-strict-accepts-no-equals")
