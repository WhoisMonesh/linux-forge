# [Compliance Audit Finding] AWS S3 Lifecycle Policy for crown-logs

Internal security & reliability review raised finding **AUD-7439** for **AWS S3 Lifecycle Policy for crown-logs**.

- **Evidence path:** `/opt/cloud/aws/s3/crown-lifecycle.json`
- **Control requirement:** Configuration must explicitly enforce **`expire-crown`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/aws/s3/crown-lifecycle.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
