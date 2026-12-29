# [On-Call Handoff] Cloudflare Tunnel Ingress: img (cf)

Previous on-call escalated **Cloudflare Tunnel Ingress: img (cf)** (`ED238`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/cloudflared/conf.d/img.yml`
- **Goal:** Ensure **`img.edge.example.com`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/cloudflared/conf.d/img.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
