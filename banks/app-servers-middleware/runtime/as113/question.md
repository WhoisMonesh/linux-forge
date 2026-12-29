# [On-Call Handoff] Caddy Reverse Proxy: fraud (caddy)

Previous on-call escalated **Caddy Reverse Proxy: fraud (caddy)** (`AS113`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/caddy/sites/fraud.caddy`
- **Goal:** Ensure **`8613`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/caddy/sites/fraud.caddy` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
