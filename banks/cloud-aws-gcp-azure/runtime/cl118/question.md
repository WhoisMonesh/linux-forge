# [Change Request] AWS S3 Lifecycle Policy for origin-logs

Production change ticket **CR-3895** requires bringing **`AWS S3 Lifecycle Policy for origin-logs`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/s3/origin-lifecycle.json`
- **Required state:** Must enforce **`expire-origin`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/s3/origin-lifecycle.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
