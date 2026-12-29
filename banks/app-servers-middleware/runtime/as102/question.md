# [On-Call Handoff] Caddy Reverse Proxy: downloads (caddy)

Previous on-call escalated **Caddy Reverse Proxy: downloads (caddy)** (`AS102`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/caddy/sites/downloads.caddy`
- **Goal:** Ensure **`8602`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/caddy/sites/downloads.caddy` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
