# [Compliance Audit Finding] AWS S3 Lifecycle Policy for cobalt-logs

Internal security & reliability review raised finding **AUD-9510** for **AWS S3 Lifecycle Policy for cobalt-logs**.

- **Evidence path:** `/opt/cloud/aws/s3/cobalt-lifecycle.json`
- **Control requirement:** Configuration must explicitly enforce **`expire-cobalt`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/aws/s3/cobalt-lifecycle.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
