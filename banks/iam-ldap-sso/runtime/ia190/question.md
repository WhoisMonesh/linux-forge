# [SEV-2 Alert] OIDC Client Spec: api (oidc)

Automated health checks flagged **OIDC Client Spec: api (oidc)** (`IA190`) after a routine config audit.

- **Affected file:** `/etc/keycloak/clients/api.json`
- **Symptom:** Service compliance verification failed because the expected setting **`api-app`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/keycloak/clients/api.json` and remediate the faulty directive so **`api-app`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
