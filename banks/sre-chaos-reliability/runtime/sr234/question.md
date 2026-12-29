# [Compliance Audit Finding] On-Call Incident Runbook: hook (runbook)

Internal security & reliability review raised finding **AUD-6924** for **On-Call Incident Runbook: hook (runbook)**.

- **Evidence path:** `/opt/sre/runbooks/hook.md`
- **Control requirement:** Configuration must explicitly enforce **`Runbook: hook`**.

**Acceptance Criteria:**
- Audit `/opt/sre/runbooks/hook.md`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
