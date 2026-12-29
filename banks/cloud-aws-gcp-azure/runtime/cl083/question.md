# [Change Request] AWS S3 Lifecycle Policy for edge-logs

Production change ticket **CR-5017** requires bringing **`AWS S3 Lifecycle Policy for edge-logs`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/s3/edge-lifecycle.json`
- **Required state:** Must enforce **`expire-edge`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/s3/edge-lifecycle.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
