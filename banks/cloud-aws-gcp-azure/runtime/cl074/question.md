# [Change Request] AWS S3 Lifecycle Policy for cedar-logs

Production change ticket **CR-6353** requires bringing **`AWS S3 Lifecycle Policy for cedar-logs`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/s3/cedar-lifecycle.json`
- **Required state:** Must enforce **`expire-cedar`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/s3/cedar-lifecycle.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
