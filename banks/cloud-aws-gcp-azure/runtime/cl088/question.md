# [Compliance Audit Finding] AWS S3 Lifecycle Policy for forge-logs

Internal security & reliability review raised finding **AUD-5962** for **AWS S3 Lifecycle Policy for forge-logs**.

- **Evidence path:** `/opt/cloud/aws/s3/forge-lifecycle.json`
- **Control requirement:** Configuration must explicitly enforce **`expire-forge`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/aws/s3/forge-lifecycle.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
