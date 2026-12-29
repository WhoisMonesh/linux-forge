# [SEV-2 Alert] Cloudflare Tunnel Ingress: ing (cf)

Automated health checks flagged **Cloudflare Tunnel Ingress: ing (cf)** (`ED239`) after a routine config audit.

- **Affected file:** `/etc/cloudflared/conf.d/ing.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`ing.edge.example.com`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/cloudflared/conf.d/ing.yml` and remediate the faulty directive so **`ing.edge.example.com`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
