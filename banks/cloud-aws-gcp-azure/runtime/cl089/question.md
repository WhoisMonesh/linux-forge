# [Change Request] AWS S3 Lifecycle Policy for frost-logs

Production change ticket **CR-8488** requires bringing **`AWS S3 Lifecycle Policy for frost-logs`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/s3/frost-lifecycle.json`
- **Required state:** Must enforce **`expire-frost`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/s3/frost-lifecycle.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
