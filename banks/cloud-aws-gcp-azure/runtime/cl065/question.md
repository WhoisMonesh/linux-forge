# [Change Request] AWS S3 Lifecycle Policy for epsilon-logs

Production change ticket **CR-7863** requires bringing **`AWS S3 Lifecycle Policy for epsilon-logs`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/s3/epsilon-lifecycle.json`
- **Required state:** Must enforce **`expire-epsilon`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/s3/epsilon-lifecycle.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
