# [On-Call Handoff] Traefik Dynamic Router: helpdesk (traefik)

Previous on-call escalated **Traefik Dynamic Router: helpdesk (traefik)** (`AS078`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/traefik/dynamic/helpdesk.yml`
- **Goal:** Ensure **`8578`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/traefik/dynamic/helpdesk.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
