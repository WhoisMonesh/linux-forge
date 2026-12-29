# [On-Call Handoff] Traefik Dynamic Router: erp (traefik)

Previous on-call escalated **Traefik Dynamic Router: erp (traefik)** (`AS064`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/traefik/dynamic/erp.yml`
- **Goal:** Ensure **`8564`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/traefik/dynamic/erp.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
