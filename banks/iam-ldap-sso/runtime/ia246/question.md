# [SEV-2 Alert] OIDC Client Spec: map (oidc)

Automated health checks flagged **OIDC Client Spec: map (oidc)** (`IA246`) after a routine config audit.

- **Affected file:** `/etc/keycloak/clients/map.json`
- **Symptom:** Service compliance verification failed because the expected setting **`map-app`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/keycloak/clients/map.json` and remediate the faulty directive so **`map-app`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
