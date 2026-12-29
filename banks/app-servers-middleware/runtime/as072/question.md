# [SEV-2 Alert] Traefik Dynamic Router: forum (traefik)

Automated health checks flagged **Traefik Dynamic Router: forum (traefik)** (`AS072`) after a routine config audit.

- **Affected file:** `/etc/traefik/dynamic/forum.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`8572`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/traefik/dynamic/forum.yml` and remediate the faulty directive so **`8572`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
