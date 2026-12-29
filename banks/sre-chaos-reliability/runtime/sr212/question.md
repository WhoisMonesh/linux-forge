# [Compliance Audit Finding] On-Call Incident Runbook: cron (runbook)

Internal security & reliability review raised finding **AUD-3003** for **On-Call Incident Runbook: cron (runbook)**.

- **Evidence path:** `/opt/sre/runbooks/cron.md`
- **Control requirement:** Configuration must explicitly enforce **`Runbook: cron`**.

**Acceptance Criteria:**
- Audit `/opt/sre/runbooks/cron.md`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
