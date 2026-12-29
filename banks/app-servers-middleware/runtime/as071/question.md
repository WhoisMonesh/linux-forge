# [SEV-2 Alert] Traefik Dynamic Router: forms (traefik)

Automated health checks flagged **Traefik Dynamic Router: forms (traefik)** (`AS071`) after a routine config audit.

- **Affected file:** `/etc/traefik/dynamic/forms.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`8571`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/traefik/dynamic/forms.yml` and remediate the faulty directive so **`8571`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
