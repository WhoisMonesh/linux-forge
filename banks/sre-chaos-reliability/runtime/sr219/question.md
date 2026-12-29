# [Compliance Audit Finding] On-Call Incident Runbook: evt (runbook)

Internal security & reliability review raised finding **AUD-3431** for **On-Call Incident Runbook: evt (runbook)**.

- **Evidence path:** `/opt/sre/runbooks/evt.md`
- **Control requirement:** Configuration must explicitly enforce **`Runbook: evt`**.

**Acceptance Criteria:**
- Audit `/opt/sre/runbooks/evt.md`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
