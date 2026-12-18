#!/bin/sh
# Smoke check for labforge: run the full test suite in an isolated config dir.
set -eu

cd /home/ubuntu/Portfolio/labforge || exit 1

TMP_CFG=$(mktemp -d)
trap 'rm -rf "$TMP_CFG"' EXIT INT TERM

if XDG_CONFIG_HOME="$TMP_CFG" /home/ubuntu/Portfolio/labforge/.venv/bin/python -B \
    -m unittest discover -s tests >/tmp/labforge-check.log 2>&1; then
    echo "labforge check passed"
    exit 0
fi

echo "labforge check failed:" >&2
grep -E '^(FAIL|ERROR):' /tmp/labforge-check.log >&2 || true
tail -20 /tmp/labforge-check.log >&2
exit 1
