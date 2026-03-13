#!/usr/bin/env bash
set -euo pipefail
BASE="./dashboards/technical/integrity-baseline.sha256"
NOW="./dashboards/technical/integrity-now.sha256"
OUT="./dashboards/technical/findings-integrity.json"
mkdir -p ./dashboards/technical

files=(
  "/home/test/.openclaw/openclaw.json"
  "/home/test/.openclaw/workspace/SOUL.md"
  "/home/test/.openclaw/workspace/AGENTS.md"
)
: > "$NOW"
for f in "${files[@]}"; do
  if [[ -f "$f" ]]; then sha256sum "$f" >> "$NOW"; else echo "MISSING $f" >> "$NOW"; fi
done

if [[ ! -f "$BASE" ]]; then
  cp "$NOW" "$BASE"
  cat > "$OUT" <<JSON
{"source":"integrity","timestamp":"$(date -Iseconds)","findings":[]}
JSON
  echo "Integrity baseline created"
  exit 0
fi

if cmp -s "$BASE" "$NOW"; then
  cat > "$OUT" <<JSON
{"source":"integrity","timestamp":"$(date -Iseconds)","findings":[]}
JSON
  echo "Integrity OK"
else
  diffout=$(diff -u "$BASE" "$NOW" | sed 's/"/\\"/g' | tr '\n' ' ')
  cat > "$OUT" <<JSON
{"source":"integrity","timestamp":"$(date -Iseconds)","findings":[{"severity":"HIGH","control":"integrity_drift","message":"Critical file drift detected","diff":"$diffout"}]}
JSON
  echo "Integrity drift detected"
fi
