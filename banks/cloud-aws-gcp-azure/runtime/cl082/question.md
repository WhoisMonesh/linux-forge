# [Change Request] AWS S3 Lifecycle Policy for echo-logs

Production change ticket **CR-9477** requires bringing **`AWS S3 Lifecycle Policy for echo-logs`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/s3/echo-lifecycle.json`
- **Required state:** Must enforce **`expire-echo`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/s3/echo-lifecycle.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
