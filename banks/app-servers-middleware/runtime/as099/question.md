# [On-Call Handoff] Caddy Reverse Proxy: dashboard (caddy)

Previous on-call escalated **Caddy Reverse Proxy: dashboard (caddy)** (`AS099`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/caddy/sites/dashboard.caddy`
- **Goal:** Ensure **`8599`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/caddy/sites/dashboard.caddy` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
