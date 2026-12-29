# [On-Call Handoff] Cloudflare Tunnel Ingress: cms (cf)

Previous on-call escalated **Cloudflare Tunnel Ingress: cms (cf)** (`ED209`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/cloudflared/conf.d/cms.yml`
- **Goal:** Ensure **`cms.edge.example.com`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/cloudflared/conf.d/cms.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
