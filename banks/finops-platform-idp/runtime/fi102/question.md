# [SEV-2 Alert] Crossplane Resource Claim: form (xplane)

Automated health checks flagged **Crossplane Resource Claim: form (xplane)** (`FI102`) after a routine config audit.

- **Affected file:** `/opt/idp/crossplane/form.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: form-db`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/crossplane/form.yaml` and remediate the faulty directive so **`name: form-db`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
