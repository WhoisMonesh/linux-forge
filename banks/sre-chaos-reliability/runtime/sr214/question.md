# [Compliance Audit Finding] On-Call Incident Runbook: db (runbook)

Internal security & reliability review raised finding **AUD-8956** for **On-Call Incident Runbook: db (runbook)**.

- **Evidence path:** `/opt/sre/runbooks/db.md`
- **Control requirement:** Configuration must explicitly enforce **`Runbook: db`**.

**Acceptance Criteria:**
- Audit `/opt/sre/runbooks/db.md`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
