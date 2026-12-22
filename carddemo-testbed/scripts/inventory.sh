#!/usr/bin/env bash
# Write a plain inventory of the CardDemo source to baseline/inventory.txt.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
APP="$ROOT/vendor/carddemo/app"
OUT="$ROOT/baseline/inventory.txt"

[ -d "$APP" ] || { echo "Run scripts/get-carddemo.sh first"; exit 1; }

{
  echo "CardDemo inventory, commit $(git -C "$ROOT/vendor/carddemo" rev-parse --short HEAD)"
  echo
  for d in cbl cpy bms jcl asm; do
    n=$(find "$APP/$d" -maxdepth 1 -type f | wc -l)
    lines=$(find "$APP/$d" -maxdepth 1 -type f -exec cat {} + | wc -l)
    printf "%-4s %3s files %7s lines\n" "$d" "$n" "$lines"
  done
  echo
  echo "COBOL programs (lines):"
  for f in "$APP"/cbl/*; do printf "  %-14s %6s\n" "$(basename "$f")" "$(wc -l < "$f")"; done
  echo
  echo "Reject codes set in CBTRN02C:"
  grep -n "TO WS-VALIDATION-FAIL-REASON *$\|MOVE [0-9][0-9]* *TO WS-VALIDATION-FAIL-REASON" "$APP/cbl/CBTRN02C.cbl" | sed 's/^/  /'
} > "$OUT"

echo "Wrote $OUT"
