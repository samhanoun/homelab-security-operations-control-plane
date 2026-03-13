#!/usr/bin/env bash
set -euo pipefail
OUT="${1:-./dashboards/technical/findings-permissions.json}"
mkdir -p "$(dirname "$OUT")"

findings=()
check() {
  local path="$1"
  local max="$2"
  if [[ -e "$path" ]]; then
    perm=$(stat -c "%a" "$path")
    if (( 10#$perm > 10#$max )); then
      findings+=("{\"severity\":\"HIGH\",\"control\":\"file_permission\",\"path\":\"$path\",\"permission\":\"$perm\",\"expected_max\":\"$max\"}")
    fi
  fi
}

check "/home/test/.openclaw" 750
check "/home/test/.openclaw/openclaw.json" 600
check "/home/test/.openclaw/workspace/.env" 600

printf '{"source":"permissions","timestamp":"%s","findings":[%s]}' "$(date -Iseconds)" "$(IFS=,; echo "${findings[*]:-}")" > "$OUT"
[ ${#findings[@]} -eq 0 ] && echo "Permissions check OK" || echo "Permissions findings: ${#findings[@]}"
