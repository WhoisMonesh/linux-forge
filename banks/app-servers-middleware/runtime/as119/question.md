# [On-Call Handoff] Caddy Reverse Proxy: hr (caddy)

Previous on-call escalated **Caddy Reverse Proxy: hr (caddy)** (`AS119`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/caddy/sites/hr.caddy`
- **Goal:** Ensure **`8619`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/caddy/sites/hr.caddy` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
