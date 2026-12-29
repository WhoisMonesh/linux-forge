# [SEV-2 Alert] OIDC Client Spec: inv (oidc)

Automated health checks flagged **OIDC Client Spec: inv (oidc)** (`IA240`) after a routine config audit.

- **Affected file:** `/etc/keycloak/clients/inv.json`
- **Symptom:** Service compliance verification failed because the expected setting **`inv-app`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/keycloak/clients/inv.json` and remediate the faulty directive so **`inv-app`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
