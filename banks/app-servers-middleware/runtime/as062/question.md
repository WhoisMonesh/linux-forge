# [On-Call Handoff] Traefik Dynamic Router: downloads (traefik)

Previous on-call escalated **Traefik Dynamic Router: downloads (traefik)** (`AS062`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/traefik/dynamic/downloads.yml`
- **Goal:** Ensure **`8562`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/traefik/dynamic/downloads.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
