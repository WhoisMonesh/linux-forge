# [SEV-2 Alert] Crossplane Resource Claim: batch (xplane)

Automated health checks flagged **Crossplane Resource Claim: batch (xplane)** (`FI072`) after a routine config audit.

- **Affected file:** `/opt/idp/crossplane/batch.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: batch-db`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/crossplane/batch.yaml` and remediate the faulty directive so **`name: batch-db`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
