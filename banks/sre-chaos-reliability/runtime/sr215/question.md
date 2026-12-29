# [Compliance Audit Finding] On-Call Incident Runbook: dns (runbook)

Internal security & reliability review raised finding **AUD-6198** for **On-Call Incident Runbook: dns (runbook)**.

- **Evidence path:** `/opt/sre/runbooks/dns.md`
- **Control requirement:** Configuration must explicitly enforce **`Runbook: dns`**.

**Acceptance Criteria:**
- Audit `/opt/sre/runbooks/dns.md`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
