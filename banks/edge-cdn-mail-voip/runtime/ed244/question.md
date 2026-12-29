# [On-Call Handoff] Cloudflare Tunnel Ingress: log (cf)

Previous on-call escalated **Cloudflare Tunnel Ingress: log (cf)** (`ED244`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/cloudflared/conf.d/log.yml`
- **Goal:** Ensure **`log.edge.example.com`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/cloudflared/conf.d/log.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
