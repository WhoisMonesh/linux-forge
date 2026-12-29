# [On-Call Handoff] Squid ACL Policy: core (squid)

Previous on-call escalated **Squid ACL Policy: core (squid)** (`ED148`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/squid/conf.d/core.conf`
- **Goal:** Ensure **`allow_core`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/squid/conf.d/core.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
