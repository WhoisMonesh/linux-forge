# [SEV-2 Alert] Crossplane Resource Claim: ci (xplane)

Automated health checks flagged **Crossplane Resource Claim: ci (xplane)** (`FI083`) after a routine config audit.

- **Affected file:** `/opt/idp/crossplane/ci.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: ci-db`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/crossplane/ci.yaml` and remediate the faulty directive so **`name: ci-db`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
