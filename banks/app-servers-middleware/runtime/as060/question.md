# [SEV-2 Alert] Traefik Dynamic Router: data (traefik)

Automated health checks flagged **Traefik Dynamic Router: data (traefik)** (`AS060`) after a routine config audit.

- **Affected file:** `/etc/traefik/dynamic/data.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`8560`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/traefik/dynamic/data.yml` and remediate the faulty directive so **`8560`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
