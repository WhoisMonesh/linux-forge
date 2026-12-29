# [On-Call Handoff] Dovecot Mailbox Config: log (dovecot)

Previous on-call escalated **Dovecot Mailbox Config: log (dovecot)** (`ED120`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/dovecot/conf.d/90-log.conf`
- **Goal:** Ensure **`namespace log`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/dovecot/conf.d/90-log.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
