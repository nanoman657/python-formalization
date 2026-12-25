"""Not proven in Lean: on an existing well-formed file the patched set_key does not refuse.

For random files without parse errors, plain keys and values without ${...}: set_key
succeeds, the value reads back, and every other key keeps its value.
Usage: python set_key_liveness.py [--cases N] [--seed S]
"""

import argparse
import io
import logging
import random
import sys
import tempfile
from pathlib import Path

import dotenv
from dotenv.parser import parse_stream

sys.path.insert(0, str(Path(__file__).parent))
from dotenv_diff import doc, text  # noqa: E402

logging.disable(logging.CRITICAL)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--cases", type=int, default=20000)
    ap.add_argument("--seed", type=int, default=1)
    args = ap.parse_args()
    rng = random.Random(args.seed)
    path = Path(tempfile.mkdtemp()) / ".env"
    done = 0
    while done < args.cases:
        raw = doc(rng)
        if any(b.error for b in parse_stream(io.StringIO(raw, newline=None))):
            continue
        key = rng.choice(["a", "b", "A", "k", "new", "a.b", "export", "é"])
        value = rng.choice([text(rng, 8), "", "a\rb", "x\r\ny", "a'b\\c", "$x"])
        if "${" in value:
            continue
        path.write_bytes(raw.encode())
        before = dict(dotenv.dotenv_values(path, interpolate=False))
        dotenv.set_key(path, key, value)
        after = dict(dotenv.dotenv_values(path, interpolate=False))
        assert after.pop(key) == value, (raw, key, value)
        before.pop(key, None)
        assert after == before, (raw, key, value, before, after)
        done += 1
    print(f"seed {args.seed}: {done}/{done} succeeded and read back")
    return 0


if __name__ == "__main__":
    sys.exit(main())
