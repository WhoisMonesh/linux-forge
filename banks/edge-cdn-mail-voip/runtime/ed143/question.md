# [On-Call Handoff] Squid ACL Policy: cert (squid)

Previous on-call escalated **Squid ACL Policy: cert (squid)** (`ED143`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/squid/conf.d/cert.conf`
- **Goal:** Ensure **`allow_cert`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/squid/conf.d/cert.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
