# [Change Request] AWS S3 Lifecycle Policy for comet-logs

Production change ticket **CR-9194** requires bringing **`AWS S3 Lifecycle Policy for comet-logs`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/s3/comet-lifecycle.json`
- **Required state:** Must enforce **`expire-comet`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/s3/comet-lifecycle.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
