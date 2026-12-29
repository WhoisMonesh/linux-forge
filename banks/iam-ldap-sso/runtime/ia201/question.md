# [SEV-2 Alert] OIDC Client Spec: cache (oidc)

Automated health checks flagged **OIDC Client Spec: cache (oidc)** (`IA201`) after a routine config audit.

- **Affected file:** `/etc/keycloak/clients/cache.json`
- **Symptom:** Service compliance verification failed because the expected setting **`cache-app`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/keycloak/clients/cache.json` and remediate the faulty directive so **`cache-app`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
