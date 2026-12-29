# [Change Request] AWS S3 Lifecycle Policy for apex-logs

Production change ticket **CR-7117** requires bringing **`AWS S3 Lifecycle Policy for apex-logs`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/s3/apex-lifecycle.json`
- **Required state:** Must enforce **`expire-apex`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/s3/apex-lifecycle.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
