# [SEV-2 Alert] AWS S3 Lifecycle Policy for alpha-logs

Automated health checks flagged **AWS S3 Lifecycle Policy for alpha-logs** (`CL061`) after a routine config audit.

- **Affected file:** `/opt/cloud/aws/s3/alpha-lifecycle.json`
- **Symptom:** Service compliance verification failed because the expected setting **`expire-alpha`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/aws/s3/alpha-lifecycle.json` and remediate the faulty directive so **`expire-alpha`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
