# [On-Call Handoff] Caddy Reverse Proxy: geo (caddy)

Previous on-call escalated **Caddy Reverse Proxy: geo (caddy)** (`AS115`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/caddy/sites/geo.caddy`
- **Goal:** Ensure **`8615`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/caddy/sites/geo.caddy` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
