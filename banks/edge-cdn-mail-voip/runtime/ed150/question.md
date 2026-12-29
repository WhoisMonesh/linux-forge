# [On-Call Handoff] Squid ACL Policy: cron (squid)

Previous on-call escalated **Squid ACL Policy: cron (squid)** (`ED150`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/squid/conf.d/cron.conf`
- **Goal:** Ensure **`allow_cron`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/squid/conf.d/cron.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
