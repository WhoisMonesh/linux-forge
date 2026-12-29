# [SEV-2 Alert] Traefik Dynamic Router: auth (traefik)

Automated health checks flagged **Traefik Dynamic Router: auth (traefik)** (`AS047`) after a routine config audit.

- **Affected file:** `/etc/traefik/dynamic/auth.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`8547`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/traefik/dynamic/auth.yml` and remediate the faulty directive so **`8547`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
