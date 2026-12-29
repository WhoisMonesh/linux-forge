# [On-Call Handoff] Squid ACL Policy: chat (squid)

Previous on-call escalated **Squid ACL Policy: chat (squid)** (`ED144`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/squid/conf.d/chat.conf`
- **Goal:** Ensure **`allow_chat`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/squid/conf.d/chat.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
