# [On-Call Handoff] Caddy Reverse Proxy: export (caddy)

Previous on-call escalated **Caddy Reverse Proxy: export (caddy)** (`AS106`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/caddy/sites/export.caddy`
- **Goal:** Ensure **`8606`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/caddy/sites/export.caddy` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
