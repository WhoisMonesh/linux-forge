# [SEV-2 Alert] Caddy Reverse Proxy: blog (caddy)

Automated health checks flagged **Caddy Reverse Proxy: blog (caddy)** (`AS089`) after a routine config audit.

- **Affected file:** `/etc/caddy/sites/blog.caddy`
- **Symptom:** Service compliance verification failed because the expected setting **`8589`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/caddy/sites/blog.caddy` and remediate the faulty directive so **`8589`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
