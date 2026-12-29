# [Compliance Audit Finding] tmpfiles.d Cleanup Spec: arch (tmpfiles)

Internal security & reliability review raised finding **AUD-7907** for **tmpfiles.d Cleanup Spec: arch (tmpfiles)**.

- **Evidence path:** `/etc/tmpfiles.d/arch.conf`
- **Control requirement:** Configuration must explicitly enforce **`/run/arch`**.

**Acceptance Criteria:**
- Audit `/etc/tmpfiles.d/arch.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
