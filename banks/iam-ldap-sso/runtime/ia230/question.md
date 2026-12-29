# [SEV-2 Alert] OIDC Client Spec: gql (oidc)

Automated health checks flagged **OIDC Client Spec: gql (oidc)** (`IA230`) after a routine config audit.

- **Affected file:** `/etc/keycloak/clients/gql.json`
- **Symptom:** Service compliance verification failed because the expected setting **`gql-app`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/keycloak/clients/gql.json` and remediate the faulty directive so **`gql-app`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
