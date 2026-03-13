#!/usr/bin/env bash
set -euo pipefail
OUT="${1:-./dashboards/technical/k3s-inventory.json}"
mkdir -p "$(dirname "$OUT")"
# Placeholder adapter: replace with kubectl queries in your env
cat > "$OUT" <<JSON
{
  "source": "k3s",
  "timestamp": "$(date -Iseconds)",
  "nodes": [{"name":"k3s-node-1","ready":true}],
  "workloads": [{"namespace":"default","name":"sample-api","replicas":2}]
}
JSON
echo "Collected k3s inventory -> $OUT"
