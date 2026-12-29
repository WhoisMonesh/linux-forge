# [Compliance Audit Finding] On-Call Incident Runbook: mail (runbook)

Internal security & reliability review raised finding **AUD-8445** for **On-Call Incident Runbook: mail (runbook)**.

- **Evidence path:** `/opt/sre/runbooks/mail.md`
- **Control requirement:** Configuration must explicitly enforce **`Runbook: mail`**.

**Acceptance Criteria:**
- Audit `/opt/sre/runbooks/mail.md`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
