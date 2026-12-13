#!/bin/sh
set -eu

URL="${1:-http://localhost:8080}"

STATUS=$(curl -s -o /dev/null -w '%{http_code}' "$URL" || printf "000")

if [ "$STATUS" = "200" ]; then
    printf "OK: %s returned HTTP %s\n" "$URL" "$STATUS"
    exit 0
else
    printf "FAIL: %s returned HTTP %s (expected 200)\n" "$URL" "$STATUS" >&2
    exit 1
fi
