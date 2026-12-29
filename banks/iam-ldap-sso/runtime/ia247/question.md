# [SEV-2 Alert] OIDC Client Spec: mesh (oidc)

Automated health checks flagged **OIDC Client Spec: mesh (oidc)** (`IA247`) after a routine config audit.

- **Affected file:** `/etc/keycloak/clients/mesh.json`
- **Symptom:** Service compliance verification failed because the expected setting **`mesh-app`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/keycloak/clients/mesh.json` and remediate the faulty directive so **`mesh-app`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
