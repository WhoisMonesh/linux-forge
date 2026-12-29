# [On-Call Handoff] Traefik Dynamic Router: cart (traefik)

Previous on-call escalated **Traefik Dynamic Router: cart (traefik)** (`AS051`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/traefik/dynamic/cart.yml`
- **Goal:** Ensure **`8551`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/traefik/dynamic/cart.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
