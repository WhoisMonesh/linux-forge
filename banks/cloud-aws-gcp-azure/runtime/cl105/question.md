# [Change Request] AWS S3 Lifecycle Policy for lunar-logs

Production change ticket **CR-7446** requires bringing **`AWS S3 Lifecycle Policy for lunar-logs`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/s3/lunar-lifecycle.json`
- **Required state:** Must enforce **`expire-lunar`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/s3/lunar-lifecycle.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
