# [Compliance Audit Finding] On-Call Incident Runbook: auto (runbook)

Internal security & reliability review raised finding **AUD-5789** for **On-Call Incident Runbook: auto (runbook)**.

- **Evidence path:** `/opt/sre/runbooks/auto.md`
- **Control requirement:** Configuration must explicitly enforce **`Runbook: auto`**.

**Acceptance Criteria:**
- Audit `/opt/sre/runbooks/auto.md`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
