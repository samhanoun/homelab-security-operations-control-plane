#!/usr/bin/env bash
set -euo pipefail
OUT="${1:-./dashboards/technical/findings-gateway-auth.json}"
mkdir -p "$(dirname "$OUT")"
cfg="/home/test/.openclaw/openclaw.json"
sev="INFO"
msg="Gateway auth token appears configured"
if [[ -f "$cfg" ]]; then
  if ! grep -q '"authToken"' "$cfg"; then
    sev="CRITICAL"
    msg="Gateway authentication token missing"
  fi
else
  sev="HIGH"
  msg="OpenClaw config not found"
fi
cat > "$OUT" <<JSON
{"source":"gateway-auth","timestamp":"$(date -Iseconds)","findings":[{"severity":"$sev","control":"gateway_auth","message":"$msg"}]}
JSON
echo "$msg"
