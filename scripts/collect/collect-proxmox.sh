#!/usr/bin/env bash
set -euo pipefail
OUT="${1:-./dashboards/technical/proxmox-inventory.json}"
mkdir -p "$(dirname "$OUT")"
# Placeholder adapter: replace with real pvesh/API calls in your env
cat > "$OUT" <<JSON
{
  "source": "proxmox",
  "timestamp": "$(date -Iseconds)",
  "node": "pve",
  "vms": [
    {"name": "openclaw-vm", "status": "running", "cpu": 2, "memory_mb": 4096}
  ]
}
JSON
echo "Collected Proxmox inventory -> $OUT"
