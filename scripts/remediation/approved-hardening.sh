#!/usr/bin/env bash
set -euo pipefail
TOKEN_FILE="./config/approval.token"
REQ="${1:-}"
if [[ "$REQ" != "--approve-token" ]]; then
  echo "Usage: $0 --approve-token <TOKEN>"
  exit 2
fi
TOKEN="${2:-}"
if [[ ! -f "$TOKEN_FILE" ]]; then
  echo "Approval token file missing: $TOKEN_FILE"
  exit 3
fi
EXPECTED=$(cat "$TOKEN_FILE")
if [[ "$TOKEN" != "$EXPECTED" ]]; then
  echo "Invalid approval token"
  exit 4
fi

echo "Applying controlled hardening..."
chmod 700 /home/test/.openclaw || true
chmod 600 /home/test/.openclaw/openclaw.json || true
[ -f /home/test/.openclaw/workspace/.env ] && chmod 600 /home/test/.openclaw/workspace/.env || true

echo "Controlled hardening complete"
