# Homelab Security Operations Control Plane

A production-conscious security operations project for homelab environments (Proxmox + K3s + Linux hosts), with **read-first monitoring**, **approval-based remediation**, and **auditable security reporting**.

## Executive Summary (Recruiter-Friendly)

This project implements a centralized security operations layer for self-hosted infrastructure.

It provides:
1. Continuous posture checks (permissions, auth, config drift)
2. Infrastructure health and security telemetry
3. Controlled remediation workflows (human-approved, auditable)
4. Executive and technical reporting outputs

**Business value:** safer operations, reduced misconfiguration risk, and consistent change control.

---

## Core Principles

- **Least privilege**: no broad automation permissions by default
- **Read-only by default**: monitoring first
- **Explicit approvals for mutating actions**
- **Auditability**: every action and finding can be traced

---

## Architecture (Logical)

1. Collectors (Proxmox/K3s/Host)
2. Security checks (posture/integrity/exposure)
3. Risk scoring + findings normalization
4. Reports (executive + technical)
5. Optional remediation queue requiring approval

---

## Included Modules

- `scripts/collect`: inventory and telemetry collection
- `scripts/checks`: security posture checks
- `scripts/remediation`: approved remediations only
- `integrations/proxmox`: Proxmox API/CLI collection adapters
- `integrations/k3s`: cluster health and workload posture checks
- `runbooks`: incident and hardening procedures
- `dashboards`: report templates for different audiences
- `.github/workflows`: CI validation for scripts/config

---

## Demonstration Outcomes

- Detect missing gateway auth and weak permissions
- Detect drift in critical security files
- Produce concise non-technical and technical reports
- Execute controlled remediation with explicit approval token

---

## Quick Start

1. Configure `config/control-plane.yaml`
2. Run collectors: `scripts/collect/*.sh`
3. Run checks: `scripts/checks/run-all.sh`
4. Generate reports: `scripts/checks/generate-report.sh`
5. Run approved remediation: `scripts/remediation/approved-hardening.sh --approve-token <TOKEN>`

See `docs/IMPLEMENTATION_GUIDE.md` for full details.
