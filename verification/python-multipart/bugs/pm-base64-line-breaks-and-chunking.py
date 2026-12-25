"""Base64Decoder rejects MIME line breaks, and its result depends on how the input is split into write() calls.

Run with no argument against the original library (.upstream/orig), or with
"fixed" to check that the patched one (.upstream/fixed) no longer reproduces.
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import pm_load  # noqa: E402

lib = pm_load.load(sys.argv[1] if len(sys.argv) > 1 else "orig")
import io


def decode(cls, chunks):
    out = io.BytesIO()
    dec = cls(out)
    try:
        for chunk in chunks:
            dec.write(chunk)
        dec.finalize()
    except lib.exceptions.DecodeError as e:
        return "DecodeError: %s" % e
    return out.getvalue()

B = lib.decoders.Base64Decoder
mime = decode(B, [b"Zm9v\r\nYmFy"])
whole = decode(B, [b"QQ==QQ=="])
split = decode(B, [b"QQ==", b"QQ=="])
print("MIME line break :", mime)
print("padding, 1 write:", whole)
print("padding, 2 write:", split)
if mime != b"foobar" and whole != split:
    print("REPRODUCED pm-base64-line-breaks-and-chunking")
