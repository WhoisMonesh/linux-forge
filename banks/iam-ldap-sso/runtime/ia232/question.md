# [SEV-2 Alert] OIDC Client Spec: gw (oidc)

Automated health checks flagged **OIDC Client Spec: gw (oidc)** (`IA232`) after a routine config audit.

- **Affected file:** `/etc/keycloak/clients/gw.json`
- **Symptom:** Service compliance verification failed because the expected setting **`gw-app`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/keycloak/clients/gw.json` and remediate the faulty directive so **`gw-app`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
