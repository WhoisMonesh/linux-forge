# [SEV-2 Alert] AWS S3 Lifecycle Policy for zeta-logs

Automated health checks flagged **AWS S3 Lifecycle Policy for zeta-logs** (`CL066`) after a routine config audit.

- **Affected file:** `/opt/cloud/aws/s3/zeta-lifecycle.json`
- **Symptom:** Service compliance verification failed because the expected setting **`expire-zeta`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/aws/s3/zeta-lifecycle.json` and remediate the faulty directive so **`expire-zeta`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
