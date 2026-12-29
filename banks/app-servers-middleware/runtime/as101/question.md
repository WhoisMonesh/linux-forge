# [On-Call Handoff] Caddy Reverse Proxy: docs (caddy)

Previous on-call escalated **Caddy Reverse Proxy: docs (caddy)** (`AS101`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/caddy/sites/docs.caddy`
- **Goal:** Ensure **`8601`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/caddy/sites/docs.caddy` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
