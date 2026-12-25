#!/usr/bin/env python3
"""Reproducer for multipart-max-size-after-error. Runs against .upstream/orig (or .upstream/$1)."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import pm_load

pm = pm_load.load(sys.argv[1] if len(sys.argv) > 1 else "orig")


class Boom(Exception):
    pass


def run(make, writes):
    seen = []

    def on_data(data, start, end):
        seen.append(end - start)
        raise Boom()

    p = make(on_data)
    for w in writes:
        try:
            p.write(w)
        except Boom:
            pass
    return sum(seen)


qs = run(lambda cb: pm.multipart.QuerystringParser({"on_field_name": cb}, max_size=4), [b"aaaa", b"aaaa"])
mp = run(lambda cb: pm.multipart.MultipartParser(b"b", {"on_part_data": cb}, max_size=12),
         [b"--b\r\n\r\n", b"xxxxx", b"xxxxx"])
print("querystring, max_size=4:", qs, "bytes delivered")
print("multipart, max_size=12:", mp, "body bytes delivered")
if qs > 4 and mp > 5:  # max_size=12 leaves 5 bytes for the body
    print("REPRODUCED multipart-max-size-after-error")
