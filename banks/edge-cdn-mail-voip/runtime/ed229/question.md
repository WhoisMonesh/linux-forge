# [SEV-2 Alert] Cloudflare Tunnel Ingress: git (cf)

Automated health checks flagged **Cloudflare Tunnel Ingress: git (cf)** (`ED229`) after a routine config audit.

- **Affected file:** `/etc/cloudflared/conf.d/git.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`git.edge.example.com`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/cloudflared/conf.d/git.yml` and remediate the faulty directive so **`git.edge.example.com`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
