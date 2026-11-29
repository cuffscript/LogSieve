#!/usr/bin/env sh
set -eu
ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
if [ -z "${CUFFC:-}" ]; then
    if [ -x "$ROOT/cuffc" ]; then
        CUFFC="$ROOT/cuffc"
    else
        CUFFC=cuffc
    fi
fi
cd "$ROOT"
"$CUFFC" --root "$ROOT" tests/core_tests.cuff
