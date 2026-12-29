# [Change Request] AWS S3 Lifecycle Policy for oasis-logs

Production change ticket **CR-6169** requires bringing **`AWS S3 Lifecycle Policy for oasis-logs`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/s3/oasis-lifecycle.json`
- **Required state:** Must enforce **`expire-oasis`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/s3/oasis-lifecycle.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
