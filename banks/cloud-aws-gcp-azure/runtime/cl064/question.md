# [Compliance Audit Finding] AWS S3 Lifecycle Policy for delta-logs

Internal security & reliability review raised finding **AUD-3170** for **AWS S3 Lifecycle Policy for delta-logs**.

- **Evidence path:** `/opt/cloud/aws/s3/delta-lifecycle.json`
- **Control requirement:** Configuration must explicitly enforce **`expire-delta`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/aws/s3/delta-lifecycle.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
