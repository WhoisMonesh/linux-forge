# [SEV-2 Alert] OIDC Client Spec: docs (oidc)

Automated health checks flagged **OIDC Client Spec: docs (oidc)** (`IA216`) after a routine config audit.

- **Affected file:** `/etc/keycloak/clients/docs.json`
- **Symptom:** Service compliance verification failed because the expected setting **`docs-app`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/keycloak/clients/docs.json` and remediate the faulty directive so **`docs-app`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
