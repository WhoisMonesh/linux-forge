# [SEV-2 Alert] Cloudflare Tunnel Ingress: adm (cf)

Automated health checks flagged **Cloudflare Tunnel Ingress: adm (cf)** (`ED188`) after a routine config audit.

- **Affected file:** `/etc/cloudflared/conf.d/adm.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`adm.edge.example.com`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/cloudflared/conf.d/adm.yml` and remediate the faulty directive so **`adm.edge.example.com`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
