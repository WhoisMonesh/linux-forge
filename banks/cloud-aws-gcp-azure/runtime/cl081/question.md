# [Change Request] AWS S3 Lifecycle Policy for drift-logs

Production change ticket **CR-8233** requires bringing **`AWS S3 Lifecycle Policy for drift-logs`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/s3/drift-lifecycle.json`
- **Required state:** Must enforce **`expire-drift`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/s3/drift-lifecycle.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
