# [Compliance Audit Finding] tmpfiles.d Cleanup Spec: inv (tmpfiles)

Internal security & reliability review raised finding **AUD-9027** for **tmpfiles.d Cleanup Spec: inv (tmpfiles)**.

- **Evidence path:** `/etc/tmpfiles.d/inv.conf`
- **Control requirement:** Configuration must explicitly enforce **`/run/inv`**.

**Acceptance Criteria:**
- Audit `/etc/tmpfiles.d/inv.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
