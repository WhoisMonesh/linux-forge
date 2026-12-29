# [SEV-2 Alert] OIDC Client Spec: img (oidc)

Automated health checks flagged **OIDC Client Spec: img (oidc)** (`IA238`) after a routine config audit.

- **Affected file:** `/etc/keycloak/clients/img.json`
- **Symptom:** Service compliance verification failed because the expected setting **`img-app`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/keycloak/clients/img.json` and remediate the faulty directive so **`img-app`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
