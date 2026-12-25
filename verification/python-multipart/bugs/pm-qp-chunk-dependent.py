"""QuotedPrintableDecoder output depends on how the input is split into write() calls.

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

Q = lib.decoders.QuotedPrintableDecoder
whole = decode(Q, [b"x==41"])
split = decode(Q, [b"x==4", b"1"])
print("one write :", whole)
print("two writes:", split)
soft = (decode(Q, [b"=\rab\n"]), decode(Q, [b"=\ra", b"b\n"]))
print("soft break, whole vs split:", soft)
if whole != split:
    print("REPRODUCED pm-qp-chunk-dependent")
