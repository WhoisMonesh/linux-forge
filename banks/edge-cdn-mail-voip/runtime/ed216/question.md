# [On-Call Handoff] Cloudflare Tunnel Ingress: docs (cf)

Previous on-call escalated **Cloudflare Tunnel Ingress: docs (cf)** (`ED216`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/cloudflared/conf.d/docs.yml`
- **Goal:** Ensure **`docs.edge.example.com`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/cloudflared/conf.d/docs.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
