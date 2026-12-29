# [SEV-2 Alert] Crossplane Resource Claim: auth (xplane)

Automated health checks flagged **Crossplane Resource Claim: auth (xplane)** (`FI069`) after a routine config audit.

- **Affected file:** `/opt/idp/crossplane/auth.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: auth-db`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/crossplane/auth.yaml` and remediate the faulty directive so **`name: auth-db`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
