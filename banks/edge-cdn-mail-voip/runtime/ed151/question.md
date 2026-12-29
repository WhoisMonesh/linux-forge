# [On-Call Handoff] Squid ACL Policy: data (squid)

Previous on-call escalated **Squid ACL Policy: data (squid)** (`ED151`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/squid/conf.d/data.conf`
- **Goal:** Ensure **`allow_data`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/squid/conf.d/data.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
