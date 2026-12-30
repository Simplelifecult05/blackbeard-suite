#!/usr/bin/env bash
# Blackbeard threat-intel daily watch (REPORT ONLY).
# Fetches the CISA KEV (actively exploited) list and prints advisories not yet in the catalog AND
# not already reported. Writes NOTHING to the repo. Empty output = quiet tick.
# The cursor of already-reported IDs lives in $ROOM_LOOP_STATE (persists across runs).
set -u
HOMEDIR="${USERPROFILE:-$HOME}"; HOMEDIR="${HOMEDIR//\\//}"
PY="$HOMEDIR/AppData/Local/Programs/Python/Python312/python.exe"
[ -x "$PY" ] || PY="python"
REPO="$HOMEDIR/code/Hacking-Cheatsheets/suite/threat-intel"
STATE_DIR="${ROOM_LOOP_STATE:-${TEMP:-/tmp}}"
STATE="$STATE_DIR/bb-ti-kev-reported.txt"

"$PY" -I -X utf8 "$REPO/refresh.py" --check --state-file "$STATE" \
  --kev-limit 60 --nvd-limit 0 2>/dev/null
