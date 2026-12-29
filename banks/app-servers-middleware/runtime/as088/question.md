# [SEV-2 Alert] Caddy Reverse Proxy: billing (caddy)

Automated health checks flagged **Caddy Reverse Proxy: billing (caddy)** (`AS088`) after a routine config audit.

- **Affected file:** `/etc/caddy/sites/billing.caddy`
- **Symptom:** Service compliance verification failed because the expected setting **`8588`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/caddy/sites/billing.caddy` and remediate the faulty directive so **`8588`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
