# [Compliance Audit Finding] On-Call Incident Runbook: ha (runbook)

Internal security & reliability review raised finding **AUD-8536** for **On-Call Incident Runbook: ha (runbook)**.

- **Evidence path:** `/opt/sre/runbooks/ha.md`
- **Control requirement:** Configuration must explicitly enforce **`Runbook: ha`**.

**Acceptance Criteria:**
- Audit `/opt/sre/runbooks/ha.md`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
