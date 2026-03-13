#!/usr/bin/env bash
set -euo pipefail
./scripts/collect/collect-proxmox.sh
./scripts/collect/collect-k3s.sh
./scripts/checks/check-permissions.sh
./scripts/checks/check-gateway-auth.sh
./scripts/checks/check-integrity.sh
./scripts/checks/generate-report.sh
