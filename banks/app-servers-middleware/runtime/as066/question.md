# [On-Call Handoff] Traefik Dynamic Router: export (traefik)

Previous on-call escalated **Traefik Dynamic Router: export (traefik)** (`AS066`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/traefik/dynamic/export.yml`
- **Goal:** Ensure **`8566`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/traefik/dynamic/export.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
