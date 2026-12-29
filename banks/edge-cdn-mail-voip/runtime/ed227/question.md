# [On-Call Handoff] Cloudflare Tunnel Ingress: fw (cf)

Previous on-call escalated **Cloudflare Tunnel Ingress: fw (cf)** (`ED227`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/cloudflared/conf.d/fw.yml`
- **Goal:** Ensure **`fw.edge.example.com`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/cloudflared/conf.d/fw.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
