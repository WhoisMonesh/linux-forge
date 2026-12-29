# [On-Call Handoff] Caddy Reverse Proxy: grpc (caddy)

Previous on-call escalated **Caddy Reverse Proxy: grpc (caddy)** (`AS117`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/caddy/sites/grpc.caddy`
- **Goal:** Ensure **`8617`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/caddy/sites/grpc.caddy` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
