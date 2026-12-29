# [SEV-2 Alert] Traefik Dynamic Router: gateway (traefik)

Automated health checks flagged **Traefik Dynamic Router: gateway (traefik)** (`AS074`) after a routine config audit.

- **Affected file:** `/etc/traefik/dynamic/gateway.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`8574`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/traefik/dynamic/gateway.yml` and remediate the faulty directive so **`8574`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
