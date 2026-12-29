# [SEV-2 Alert] Cloudflare Tunnel Ingress: fed (cf)

Automated health checks flagged **Cloudflare Tunnel Ingress: fed (cf)** (`ED221`) after a routine config audit.

- **Affected file:** `/etc/cloudflared/conf.d/fed.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`fed.edge.example.com`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/cloudflared/conf.d/fed.yml` and remediate the faulty directive so **`fed.edge.example.com`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
