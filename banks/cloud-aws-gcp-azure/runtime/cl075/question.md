# [Compliance Audit Finding] AWS S3 Lifecycle Policy for cipher-logs

Internal security & reliability review raised finding **AUD-9929** for **AWS S3 Lifecycle Policy for cipher-logs**.

- **Evidence path:** `/opt/cloud/aws/s3/cipher-lifecycle.json`
- **Control requirement:** Configuration must explicitly enforce **`expire-cipher`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/aws/s3/cipher-lifecycle.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
