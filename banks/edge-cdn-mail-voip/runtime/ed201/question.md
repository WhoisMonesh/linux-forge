# [On-Call Handoff] Cloudflare Tunnel Ingress: cache (cf)

Previous on-call escalated **Cloudflare Tunnel Ingress: cache (cf)** (`ED201`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/cloudflared/conf.d/cache.yml`
- **Goal:** Ensure **`cache.edge.example.com`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/cloudflared/conf.d/cache.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
