# [Compliance Audit Finding] On-Call Incident Runbook: map (runbook)

Internal security & reliability review raised finding **AUD-9164** for **On-Call Incident Runbook: map (runbook)**.

- **Evidence path:** `/opt/sre/runbooks/map.md`
- **Control requirement:** Configuration must explicitly enforce **`Runbook: map`**.

**Acceptance Criteria:**
- Audit `/opt/sre/runbooks/map.md`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
