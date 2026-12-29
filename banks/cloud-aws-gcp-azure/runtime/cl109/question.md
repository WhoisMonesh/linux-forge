# [Compliance Audit Finding] AWS S3 Lifecycle Policy for mesh-logs

Internal security & reliability review raised finding **AUD-3556** for **AWS S3 Lifecycle Policy for mesh-logs**.

- **Evidence path:** `/opt/cloud/aws/s3/mesh-lifecycle.json`
- **Control requirement:** Configuration must explicitly enforce **`expire-mesh`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/aws/s3/mesh-lifecycle.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
