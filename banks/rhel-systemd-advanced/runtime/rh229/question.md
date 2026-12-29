# [Compliance Audit Finding] tmpfiles.d Cleanup Spec: git (tmpfiles)

Internal security & reliability review raised finding **AUD-7520** for **tmpfiles.d Cleanup Spec: git (tmpfiles)**.

- **Evidence path:** `/etc/tmpfiles.d/git.conf`
- **Control requirement:** Configuration must explicitly enforce **`/run/git`**.

**Acceptance Criteria:**
- Audit `/etc/tmpfiles.d/git.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
