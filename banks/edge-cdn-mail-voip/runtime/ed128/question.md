# [On-Call Handoff] Squid ACL Policy: api (squid)

Previous on-call escalated **Squid ACL Policy: api (squid)** (`ED128`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/squid/conf.d/api.conf`
- **Goal:** Ensure **`allow_api`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/squid/conf.d/api.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
