# [On-Call Handoff] Traefik Dynamic Router: finance (traefik)

Previous on-call escalated **Traefik Dynamic Router: finance (traefik)** (`AS069`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/traefik/dynamic/finance.yml`
- **Goal:** Ensure **`8569`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/traefik/dynamic/finance.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
