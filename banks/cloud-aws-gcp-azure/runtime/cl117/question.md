# [Change Request] AWS S3 Lifecycle Policy for orbit-logs

Production change ticket **CR-9536** requires bringing **`AWS S3 Lifecycle Policy for orbit-logs`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/s3/orbit-lifecycle.json`
- **Required state:** Must enforce **`expire-orbit`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/s3/orbit-lifecycle.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
