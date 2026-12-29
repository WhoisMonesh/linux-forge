# [On-Call Handoff] Squid ACL Policy: cache (squid)

Previous on-call escalated **Squid ACL Policy: cache (squid)** (`ED139`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/squid/conf.d/cache.conf`
- **Goal:** Ensure **`allow_cache`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/squid/conf.d/cache.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
