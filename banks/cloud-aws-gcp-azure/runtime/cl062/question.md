# [SEV-2 Alert] AWS S3 Lifecycle Policy for beta-logs

Automated health checks flagged **AWS S3 Lifecycle Policy for beta-logs** (`CL062`) after a routine config audit.

- **Affected file:** `/opt/cloud/aws/s3/beta-lifecycle.json`
- **Symptom:** Service compliance verification failed because the expected setting **`expire-beta`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/aws/s3/beta-lifecycle.json` and remediate the faulty directive so **`expire-beta`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
