# Implementation Guide — Project 3

## Objective
Operate a homelab security control plane that separates **monitoring** from **approved remediation**.

## Steps
1. Configure targets in `config/control-plane.yaml`
2. Set approval token in `config/approval.token`
3. Run all checks via `scripts/checks/run-all.sh`
4. Review executive and technical outputs
5. If approved, run remediation script with valid token

## Outputs
- Technical JSON findings for engineering analysis
- Executive markdown summary for non-technical stakeholders

## Why this matters
This model prevents over-trusted automation by enforcing explicit authorization for mutating operations.
