# SecOps Operations Runbook

## Daily cycle
1. Run `scripts/checks/run-all.sh`
2. Review `dashboards/executive/latest-summary.md`
3. If critical/high findings exist, inspect `dashboards/technical/latest-findings.json`
4. Approve remediation only after validation and backup

## Remediation policy
- Read-only collection and checks are always allowed
- Mutating actions require explicit approval token
- Log all remediation actions in ticket/change log
