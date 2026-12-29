# [SEV-2 Alert] OIDC Client Spec: git (oidc)

Automated health checks flagged **OIDC Client Spec: git (oidc)** (`IA229`) after a routine config audit.

- **Affected file:** `/etc/keycloak/clients/git.json`
- **Symptom:** Service compliance verification failed because the expected setting **`git-app`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/keycloak/clients/git.json` and remediate the faulty directive so **`git-app`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
