# [SEV-2 Alert] AWS S3 Lifecycle Policy for carbon-logs

Automated health checks flagged **AWS S3 Lifecycle Policy for carbon-logs** (`CL073`) after a routine config audit.

- **Affected file:** `/opt/cloud/aws/s3/carbon-lifecycle.json`
- **Symptom:** Service compliance verification failed because the expected setting **`expire-carbon`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/aws/s3/carbon-lifecycle.json` and remediate the faulty directive so **`expire-carbon`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
