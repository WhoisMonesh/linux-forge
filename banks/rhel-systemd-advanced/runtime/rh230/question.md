# [Compliance Audit Finding] tmpfiles.d Cleanup Spec: gql (tmpfiles)

Internal security & reliability review raised finding **AUD-3620** for **tmpfiles.d Cleanup Spec: gql (tmpfiles)**.

- **Evidence path:** `/etc/tmpfiles.d/gql.conf`
- **Control requirement:** Configuration must explicitly enforce **`/run/gql`**.

**Acceptance Criteria:**
- Audit `/etc/tmpfiles.d/gql.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
