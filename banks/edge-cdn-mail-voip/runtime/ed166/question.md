# [On-Call Handoff] Squid ACL Policy: geo (squid)

Previous on-call escalated **Squid ACL Policy: geo (squid)** (`ED166`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/squid/conf.d/geo.conf`
- **Goal:** Ensure **`allow_geo`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/squid/conf.d/geo.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
