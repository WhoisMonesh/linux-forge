# [SEV-2 Alert] OIDC Client Spec: file (oidc)

Automated health checks flagged **OIDC Client Spec: file (oidc)** (`IA222`) after a routine config audit.

- **Affected file:** `/etc/keycloak/clients/file.json`
- **Symptom:** Service compliance verification failed because the expected setting **`file-app`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/keycloak/clients/file.json` and remediate the faulty directive so **`file-app`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
