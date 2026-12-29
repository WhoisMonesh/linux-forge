# [Compliance Audit Finding] On-Call Incident Runbook: ing (runbook)

Internal security & reliability review raised finding **AUD-2098** for **On-Call Incident Runbook: ing (runbook)**.

- **Evidence path:** `/opt/sre/runbooks/ing.md`
- **Control requirement:** Configuration must explicitly enforce **`Runbook: ing`**.

**Acceptance Criteria:**
- Audit `/opt/sre/runbooks/ing.md`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
