# [SEV-2 Alert] AWS S3 Lifecycle Policy for atlas-logs

Automated health checks flagged **AWS S3 Lifecycle Policy for atlas-logs** (`CL070`) after a routine config audit.

- **Affected file:** `/opt/cloud/aws/s3/atlas-lifecycle.json`
- **Symptom:** Service compliance verification failed because the expected setting **`expire-atlas`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/aws/s3/atlas-lifecycle.json` and remediate the faulty directive so **`expire-atlas`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
