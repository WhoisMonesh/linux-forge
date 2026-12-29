# [SEV-2 Alert] AWS S3 Lifecycle Policy for ember-logs

Automated health checks flagged **AWS S3 Lifecycle Policy for ember-logs** (`CL084`) after a routine config audit.

- **Affected file:** `/opt/cloud/aws/s3/ember-lifecycle.json`
- **Symptom:** Service compliance verification failed because the expected setting **`expire-ember`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/aws/s3/ember-lifecycle.json` and remediate the faulty directive so **`expire-ember`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
