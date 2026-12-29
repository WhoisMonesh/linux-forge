# [Compliance Audit Finding] tmpfiles.d Cleanup Spec: fin (tmpfiles)

Internal security & reliability review raised finding **AUD-6639** for **tmpfiles.d Cleanup Spec: fin (tmpfiles)**.

- **Evidence path:** `/etc/tmpfiles.d/fin.conf`
- **Control requirement:** Configuration must explicitly enforce **`/run/fin`**.

**Acceptance Criteria:**
- Audit `/etc/tmpfiles.d/fin.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
