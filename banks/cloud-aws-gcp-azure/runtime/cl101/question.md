# [Compliance Audit Finding] AWS S3 Lifecycle Policy for lantern-logs

Internal security & reliability review raised finding **AUD-2494** for **AWS S3 Lifecycle Policy for lantern-logs**.

- **Evidence path:** `/opt/cloud/aws/s3/lantern-lifecycle.json`
- **Control requirement:** Configuration must explicitly enforce **`expire-lantern`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/aws/s3/lantern-lifecycle.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
