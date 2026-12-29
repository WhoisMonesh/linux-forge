# [SEV-2 Alert] AWS S3 Lifecycle Policy for lens-logs

Automated health checks flagged **AWS S3 Lifecycle Policy for lens-logs** (`CL104`) after a routine config audit.

- **Affected file:** `/opt/cloud/aws/s3/lens-lifecycle.json`
- **Symptom:** Service compliance verification failed because the expected setting **`expire-lens`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/aws/s3/lens-lifecycle.json` and remediate the faulty directive so **`expire-lens`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
