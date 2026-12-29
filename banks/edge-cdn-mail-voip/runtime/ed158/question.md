# [On-Call Handoff] Squid ACL Policy: exp (squid)

Previous on-call escalated **Squid ACL Policy: exp (squid)** (`ED158`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/squid/conf.d/exp.conf`
- **Goal:** Ensure **`allow_exp`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/squid/conf.d/exp.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
