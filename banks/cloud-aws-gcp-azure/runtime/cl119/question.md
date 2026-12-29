# [SEV-2 Alert] AWS S3 Lifecycle Policy for oxide-logs

Automated health checks flagged **AWS S3 Lifecycle Policy for oxide-logs** (`CL119`) after a routine config audit.

- **Affected file:** `/opt/cloud/aws/s3/oxide-lifecycle.json`
- **Symptom:** Service compliance verification failed because the expected setting **`expire-oxide`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/aws/s3/oxide-lifecycle.json` and remediate the faulty directive so **`expire-oxide`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
