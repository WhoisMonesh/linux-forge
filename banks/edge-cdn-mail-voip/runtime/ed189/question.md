# [On-Call Handoff] Cloudflare Tunnel Ingress: alert (cf)

Previous on-call escalated **Cloudflare Tunnel Ingress: alert (cf)** (`ED189`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/cloudflared/conf.d/alert.yml`
- **Goal:** Ensure **`alert.edge.example.com`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/cloudflared/conf.d/alert.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
