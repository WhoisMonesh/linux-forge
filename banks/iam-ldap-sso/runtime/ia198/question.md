# [SEV-2 Alert] OIDC Client Spec: blob (oidc)

Automated health checks flagged **OIDC Client Spec: blob (oidc)** (`IA198`) after a routine config audit.

- **Affected file:** `/etc/keycloak/clients/blob.json`
- **Symptom:** Service compliance verification failed because the expected setting **`blob-app`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/keycloak/clients/blob.json` and remediate the faulty directive so **`blob-app`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
