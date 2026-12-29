# [On-Call Handoff] Cloudflare Tunnel Ingress: kiosk (cf)

Previous on-call escalated **Cloudflare Tunnel Ingress: kiosk (cf)** (`ED243`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/cloudflared/conf.d/kiosk.yml`
- **Goal:** Ensure **`kiosk.edge.example.com`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/cloudflared/conf.d/kiosk.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
