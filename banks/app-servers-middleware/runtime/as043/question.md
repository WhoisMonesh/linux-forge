# [On-Call Handoff] Traefik Dynamic Router: analytics (traefik)

Previous on-call escalated **Traefik Dynamic Router: analytics (traefik)** (`AS043`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/traefik/dynamic/analytics.yml`
- **Goal:** Ensure **`8543`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/traefik/dynamic/analytics.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
