# [On-Call Handoff] Squid ACL Policy: inv (squid)

Previous on-call escalated **Squid ACL Policy: inv (squid)** (`ED178`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/squid/conf.d/inv.conf`
- **Goal:** Ensure **`allow_inv`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/squid/conf.d/inv.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
