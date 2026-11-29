#!/usr/bin/env sh
set -eu
ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
CUFFC="${CUFFC:-cuffc}"
cd "$ROOT"
"$CUFFC" --root "$ROOT" tests/core_tests.cuff
