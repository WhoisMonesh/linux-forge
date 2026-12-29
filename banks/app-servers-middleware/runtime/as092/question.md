# [SEV-2 Alert] Caddy Reverse Proxy: catalog (caddy)

Automated health checks flagged **Caddy Reverse Proxy: catalog (caddy)** (`AS092`) after a routine config audit.

- **Affected file:** `/etc/caddy/sites/catalog.caddy`
- **Symptom:** Service compliance verification failed because the expected setting **`8592`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/caddy/sites/catalog.caddy` and remediate the faulty directive so **`8592`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
