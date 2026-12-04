#!/bin/sh
# Regression check: the lists the addon in this checkout builds, against another git revision's (main by default).
#
# usage: tools/tests/check.sh [revision]     (from anywhere in the repo)
#
# Needs a Lua: lua, lua5.1, luajit or texlua (TeX Live's). Writes tools/build/sim-<rev>.txt and sim-work.txt and
# prints rdiff.py's summary; run rdiff.py by hand for --full or --grep.
set -e
REV=${1:-main}
OPTS=${2:-}
ROOT=$(git rev-parse --show-toplevel)
OUT=$ROOT/tools/build
mkdir -p "$OUT"
LUA=
for l in lua5.1 luajit lua texlua; do
	if command -v $l >/dev/null 2>&1; then LUA=$l; break; fi
done
[ -n "$LUA" ] || { echo "no Lua found (lua5.1, luajit, lua or texlua)"; exit 1; }
SIM=$ROOT/tools/tests/sim.lua
# the other revision's addon files, in a scratch folder
OLD=$(mktemp -d)
git -C "$ROOT" archive "$REV" JournalGearGuide | tar -x -C "$OLD"
$LUA "$SIM" "$OLD/JournalGearGuide" $OPTS > "$OUT/sim-$REV.txt"
$LUA "$SIM" "$ROOT/JournalGearGuide" $OPTS > "$OUT/sim-work.txt"
rm -rf "$OLD"
python3 "$ROOT/tools/tests/rdiff.py" "$OUT/sim-$REV.txt" "$OUT/sim-work.txt"
# a local used above its declaration (the harness doesn't load Gear.lua)
python3 "$ROOT/tools/tests/locals.py" "$ROOT/JournalGearGuide"
