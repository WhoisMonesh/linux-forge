# [SEV-2 Alert] AWS S3 Lifecycle Policy for meadow-logs

Automated health checks flagged **AWS S3 Lifecycle Policy for meadow-logs** (`CL107`) after a routine config audit.

- **Affected file:** `/opt/cloud/aws/s3/meadow-lifecycle.json`
- **Symptom:** Service compliance verification failed because the expected setting **`expire-meadow`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/aws/s3/meadow-lifecycle.json` and remediate the faulty directive so **`expire-meadow`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
