# [SEV-2 Alert] AWS S3 Lifecycle Policy for fusion-logs

Automated health checks flagged **AWS S3 Lifecycle Policy for fusion-logs** (`CL090`) after a routine config audit.

- **Affected file:** `/opt/cloud/aws/s3/fusion-lifecycle.json`
- **Symptom:** Service compliance verification failed because the expected setting **`expire-fusion`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/aws/s3/fusion-lifecycle.json` and remediate the faulty directive so **`expire-fusion`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
