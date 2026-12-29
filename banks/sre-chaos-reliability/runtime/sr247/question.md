# [Compliance Audit Finding] On-Call Incident Runbook: mesh (runbook)

Internal security & reliability review raised finding **AUD-3670** for **On-Call Incident Runbook: mesh (runbook)**.

- **Evidence path:** `/opt/sre/runbooks/mesh.md`
- **Control requirement:** Configuration must explicitly enforce **`Runbook: mesh`**.

**Acceptance Criteria:**
- Audit `/opt/sre/runbooks/mesh.md`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
