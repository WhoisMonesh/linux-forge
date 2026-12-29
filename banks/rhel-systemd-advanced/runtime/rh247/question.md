# [Compliance Audit Finding] tmpfiles.d Cleanup Spec: mesh (tmpfiles)

Internal security & reliability review raised finding **AUD-1653** for **tmpfiles.d Cleanup Spec: mesh (tmpfiles)**.

- **Evidence path:** `/etc/tmpfiles.d/mesh.conf`
- **Control requirement:** Configuration must explicitly enforce **`/run/mesh`**.

**Acceptance Criteria:**
- Audit `/etc/tmpfiles.d/mesh.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
