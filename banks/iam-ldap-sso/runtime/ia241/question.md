# [SEV-2 Alert] OIDC Client Spec: job (oidc)

Automated health checks flagged **OIDC Client Spec: job (oidc)** (`IA241`) after a routine config audit.

- **Affected file:** `/etc/keycloak/clients/job.json`
- **Symptom:** Service compliance verification failed because the expected setting **`job-app`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/keycloak/clients/job.json` and remediate the faulty directive so **`job-app`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
