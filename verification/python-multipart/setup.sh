#!/bin/sh
# Fetch the verified python-multipart commit into .upstream/{orig,fixed}.
set -eu
cd "$(dirname "$0")"
COMMIT=ccae070
for d in orig fixed; do
  [ -d ".upstream/$d" ] || git clone -q https://github.com/Kludex/python-multipart ".upstream/$d"
  git -C ".upstream/$d" checkout -q -f "$COMMIT"
  # hatch-vcs writes this file on build; the source tree is enough for us.
  [ -f ".upstream/$d/python_multipart/_version.py" ] || echo '__version__ = "0.0.0+verify"' > ".upstream/$d/python_multipart/_version.py"
done
# The patch adds this file, so a second run must remove the earlier copy.
rm -f .upstream/fixed/tests/test_verified_regressions.py
git -C .upstream/fixed apply ../../fixes.patch
